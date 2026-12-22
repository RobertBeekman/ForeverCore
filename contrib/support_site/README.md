# Support site deployment checks

Install the site's dependencies with `python -m pip install pymysql segno`, then run this from `contrib/support_site` before starting or updating the service.

```text
python support_server.py --check-config support_site.json
```

The command validates the configuration, loads the TLS certificate and key together, and checks database connections and selected tables in Auth, World, and every configured realm. A required check failing exits with status `1`. Missing optional Armory, Shop and Gold Market tables print a note. The check opens no listeners, issues no Remote Access commands, and makes no database changes. It checks read access to selected tables, so it leaves port availability, certificate trust and expiry, runtime write grants and Remote Access connectivity to normal deployment validation.

The TLS check runs without prompts and requires a private key that can be loaded without a passphrase.

Before replacing the site files, back up your local `support_site.json`, `breaking_news.html` and `breaking_news.txt` if present, plus any configured certificate, private key or launcher credentials file that the deployment changes. Keep configuration and key backups outside the served files with the same access restrictions as the originals. Restore the matching local files alongside the previous site version when rolling back.
