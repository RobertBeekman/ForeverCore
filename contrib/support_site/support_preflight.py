"""Read-only deployment checks for the Forever support site."""

import json
import os
import ssl
import sys


AUTH_TABLES = (
    'account', 'account_access', 'battlenet_accounts', 'battlenet_sso_tokens',
    'realmlist', 'support_tickets', 'support_ticket_replies', 'support_unstuck_log',
)
ARMORY_WORLD_TABLES = ('armory_item', 'armory_name', 'armory_icon')
ARMORY_CHARACTER_TABLES = (
    'guild_member', 'guild', 'character_inventory', 'item_instance',
    'character_stats', 'character_skills', 'character_achievement',
)
SHOP_AUTH_TABLES = ('account_shop_points', 'shop_config', 'shop_purchase_log', 'character_transfer')
SHOP_WORLD_TABLES = ('shop_group', 'shop_product', 'shop_product_action')


def nonempty_string(value):
    return isinstance(value, str) and bool(value.strip())


def integer_in_range(value, minimum, maximum):
    if type(value) is int:
        return minimum <= value <= maximum
    if not isinstance(value, str) or not value.isascii() or not value.isdecimal() or len(value) > 10:
        return False
    return minimum <= int(value) <= maximum


def validate_config(config):
    if not isinstance(config, dict):
        return ['the configuration must be a JSON object']

    errors = []
    for key in ('cert', 'key'):
        if not nonempty_string(config.get(key)):
            errors.append(f'{key} must name a file')
    if 'listen' in config and not nonempty_string(config['listen']):
        errors.append('listen must be a non-empty string')

    for key, default, minimum in (('port', 443, 1), ('news_http_port', 80, 0)):
        if not integer_in_range(config.get(key, default), minimum, 65535):
            errors.append(f'{key} must be an integer from {minimum} to 65535')
    port, news_port = config.get('port', 443), config.get('news_http_port', 80)
    if integer_in_range(port, 1, 65535) and integer_in_range(news_port, 0, 65535) and int(port) == int(news_port):
        errors.append('port and news_http_port must differ')

    db = config.get('db')
    if not isinstance(db, dict):
        errors.append('db must be an object')
    else:
        for key in ('host', 'user', 'auth'):
            if not nonempty_string(db.get(key)):
                errors.append(f'db.{key} must be a non-empty string')
        if not nonempty_string(db.get('world', 'world')):
            errors.append('db.world must be a non-empty string')
        if not isinstance(db.get('password'), str):
            errors.append('db.password must be a string')
        if not integer_in_range(db.get('port'), 1, 65535):
            errors.append('db.port must be an integer from 1 to 65535')

    realms = config.get('realms')
    if not isinstance(realms, dict) or not realms:
        errors.append('realms must contain at least one configured realm')
    else:
        for realm_id, realm in realms.items():
            if not integer_in_range(realm_id, 1, 4294967295) or str(int(realm_id)) != realm_id:
                errors.append('realm IDs must be positive decimal integers without leading zeros')
                continue
            if not isinstance(realm, dict) or not nonempty_string(realm.get('characters')):
                errors.append(f'realm {realm_id} must have a characters database name')
            elif not integer_in_range(realm.get('ra_port', 0), 0, 65535):
                errors.append(f'realm {realm_id} ra_port must be an integer from 0 to 65535')

    ra = config.get('ra', {})
    if not isinstance(ra, dict):
        errors.append('ra must be an object')
    else:
        for key in ('host', 'user', 'password', 'localservers'):
            if key in ra and not isinstance(ra[key], str):
                errors.append(f'ra.{key} must be a string')
    return errors


def check_config(path, mysql):
    """Return 0 for successful checks, or 1 for invalid config or required dependencies."""
    try:
        with open(path, encoding='utf-8') as config_file:
            config = json.load(config_file)
    except (ValueError, RecursionError):
        print('ERROR: configuration is not valid UTF-8 JSON', file=sys.stderr)
        return 1
    except OSError:
        print('ERROR: configuration file could not be opened', file=sys.stderr)
        return 1

    errors = validate_config(config)
    if errors:
        for error in errors:
            print(f'ERROR: {error}', file=sys.stderr)
        return 1

    ok = True
    base = os.path.dirname(os.path.abspath(path))
    try:
        context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        context.load_cert_chain(os.path.join(base, config['cert']), os.path.join(base, config['key']), password='')
        print('OK: TLS certificate and private key load')
    except (OSError, ValueError):
        print('ERROR: TLS certificate or private key cannot be loaded together', file=sys.stderr)
        ok = False

    db = config['db']
    databases = [
        ('Auth', db['auth'], AUTH_TABLES, {'Shop': SHOP_AUTH_TABLES}),
        ('World', db.get('world', 'world'), (), {'Armory': ARMORY_WORLD_TABLES, 'Shop': SHOP_WORLD_TABLES}),
    ]
    for realm_id, realm in config['realms'].items():
        databases.append((f'Realm {realm_id} characters', realm['characters'], ('characters',), {
            'Armory': ARMORY_CHARACTER_TABLES, 'Gold Market': ('shop_gold_listing',),
        }))

    for label, database, required, optional in databases:
        try:
            with mysql.connect(host=db['host'], port=int(db['port']), user=db['user'], password=db['password'],
                               database=database, charset='utf8mb4', autocommit=None,
                               connect_timeout=5, read_timeout=5, write_timeout=5) as conn:
                with conn.cursor() as cursor:
                    for table in required:
                        if not table_readable(mysql, cursor, table):
                            print(f'ERROR: {label}: {table} is missing or unreadable', file=sys.stderr)
                            ok = False
                    for feature, tables in optional.items():
                        missing = [table for table in tables if not table_readable(mysql, cursor, table)]
                        if missing:
                            print(f'NOTE: {label}: {feature} tables missing or unreadable: {", ".join(missing)}')
            print(f'OK: {label} database connection')
        except (mysql.MySQLError, OSError, ValueError):
            print(f'ERROR: {label} database connection or read failed', file=sys.stderr)
            ok = False

    ra = config.get('ra', {})
    if ra.get('user') or ra.get('localservers'):
        print('NOTE: optional Remote Access settings are present; connectivity and credentials were not tested')
    else:
        print('NOTE: optional Remote Access is unconfigured; unstuck and other console actions require it')
    if int(config.get('news_http_port', 80)) == 0:
        print('NOTE: optional Breaking News HTTP listener is disabled')
    return 0 if ok else 1


def table_readable(mysql, cursor, table):
    # All identifiers here come from static lists, never the config.
    try:
        cursor.execute(f'SELECT 1 FROM `{table}` LIMIT 0')
    except mysql.MySQLError as exc:
        if not exc.args or exc.args[0] not in (1142, 1146, 1356):
            raise
        return False
    return True
