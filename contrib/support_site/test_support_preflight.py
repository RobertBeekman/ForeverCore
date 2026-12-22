import io
import json
import os
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout
from unittest.mock import patch

import support_preflight


def config():
    return {
        'cert': 'tls/cert.pem', 'key': 'tls/key.pem', 'news_http_port': 0,
        'db': {'host': 'local', 'port': '3307', 'user': 'private-admin', 'password': 'private-test-value',
               'auth': 'auth', 'world': 'world'},
        'realms': {'70': {'characters': 'characters'}, '71': {'characters': 'characters_pvp', 'ra_port': 3444}},
    }


class MySQLError(Exception):
    pass


class MockMySQL:
    def __init__(self, missing=None, unavailable=None):
        self.MySQLError = MySQLError
        self.missing = missing
        self.unavailable = unavailable
        self.databases = []
        self.queries = []

    def connect(self, **kwargs):
        database = kwargs['database']
        self.databases.append(database)
        if database == self.unavailable:
            raise self.MySQLError(1045, 'private-admin private-test-value')
        return MockConnection(self, database)


class MockConnection:
    def __init__(self, mysql, database):
        self.mysql = mysql
        self.database = database

    def __enter__(self):
        return self

    def __exit__(self, *_):
        pass

    def cursor(self):
        return self

    def execute(self, query):
        self.mysql.queries.append(query)
        if (self.database, query.split('`')[1]) == self.mysql.missing:
            raise self.mysql.MySQLError(1146, 'private-test-value')


class PreflightTests(unittest.TestCase):
    def check(self, contents, mysql, tls_error=None):
        stdout, stderr = io.StringIO(), io.StringIO()
        with tempfile.TemporaryDirectory() as directory:
            path = os.path.join(directory, 'config.json')
            with open(path, 'w', encoding='utf-8') as config_file:
                config_file.write(contents)
            with patch.object(support_preflight.ssl, 'SSLContext') as context, redirect_stdout(stdout), redirect_stderr(stderr):
                load_cert_chain = context.return_value.load_cert_chain
                load_cert_chain.side_effect = tls_error
                result = support_preflight.check_config(path, mysql)
                if load_cert_chain.called:
                    load_cert_chain.assert_called_once_with(os.path.join(directory, 'tls/cert.pem'),
                                                           os.path.join(directory, 'tls/key.pem'), password='')
        return result, stdout.getvalue(), stderr.getvalue()

    def test_check_connects_to_every_schema_and_uses_only_read_queries(self):
        mysql = MockMySQL(missing=('world', 'armory_name'))
        settings = config()
        del settings['db']['world']  # Match the runtime's default for existing configurations.
        result, output, errors = self.check(json.dumps(settings), mysql)
        self.assertEqual(result, 0)
        self.assertEqual(errors, '')
        self.assertEqual(mysql.databases, ['auth', 'world', 'characters', 'characters_pvp'])
        self.assertTrue(all(query.startswith('SELECT 1 FROM ') and query.endswith(' LIMIT 0') for query in mysql.queries))
        self.assertIn('Armory tables missing or unreadable: armory_name', output)
        self.assertIn('Breaking News HTTP listener is disabled', output)

    def test_bad_json_and_ports_fail_without_connecting(self):
        mysql = MockMySQL()
        result, _, errors = self.check('{"private-test-value":', mysql)
        self.assertEqual(result, 1)
        self.assertNotIn('private-test-value', errors)
        bad = config()
        bad['port'] = False
        bad['realms']['71']['ra_port'] = 65536
        result, _, errors = self.check(json.dumps(bad), mysql)
        self.assertEqual(result, 1)
        self.assertIn('port must be an integer', errors)
        self.assertIn('realm 71 ra_port', errors)
        self.assertEqual(mysql.databases, [])

    def test_required_failures_are_reported_without_echoing_credentials(self):
        mysql = MockMySQL(missing=('auth', 'support_tickets'), unavailable='characters_pvp')
        result, output, errors = self.check(json.dumps(config()), mysql, OSError('private-test-value'))
        self.assertEqual(result, 1)
        self.assertIn('TLS certificate or private key', errors)
        self.assertIn('Auth: support_tickets is missing or unreadable', errors)
        self.assertIn('Realm 71 characters database connection or read failed', errors)
        self.assertNotIn('private-test-value', output + errors)
        self.assertNotIn('private-admin', output + errors)


if __name__ == '__main__':
    unittest.main()
