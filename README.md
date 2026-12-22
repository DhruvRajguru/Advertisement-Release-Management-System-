# Advertisement Release Management System

A Django-based web application for managing advertisement offerings and customer orders.

## Technology

- Python
- Django 5.0.2 (as referenced in the project settings)
- MySQL
- HTML, CSS and JavaScript templates/static assets

## Project structure

The Django project is in `arms1/`.

- `myadmin/` — administration area
- `ad_agency/` — advertisement agency and advertisement-type management
- `customer/` — customer-facing pages and order workflows
- `media/` — uploaded and supporting media files
- `manage.py` — Django management entry point

## Implemented areas visible in the source

- Advertisement type and size management
- Agency dashboard and sign-in routes
- Customer registration, login and profile routes
- Advertisement browsing and selection
- Cart, booking, order and invoice-related workflows
- Payment-related pages and order status pages

The exact behavior of each workflow depends on the current implementation and its database configuration.

## Local setup

1. Install Python and MySQL.
2. Create a virtual environment and install Django 5.0.2 plus the MySQL database driver required by your Python environment.
3. Create a MySQL database named `arms1`.
4. Set the environment variables below before starting the application.
5. From the `arms1` directory, run the migrations and start Django.

```bash
python -m venv .venv
# Windows:
.venv\\Scripts\\activate
# macOS/Linux:
source .venv/bin/activate

pip install "Django==5.0.2"
python manage.py migrate
python manage.py runserver
```

Install the MySQL driver used by your environment if it is not already available. The repository does not currently include a dependency lock or requirements file, so the complete dependency list should be verified before deployment.

## Environment configuration

The Django settings read database and email credentials from environment variables. Do not commit real credentials or a `.env` file.

| Variable | Purpose |
| --- | --- |
| `DJANGO_SECRET_KEY` | Django secret key |
| `DJANGO_DEBUG` | Set to `True` only for local development |
| `DJANGO_ALLOWED_HOSTS` | Comma-separated allowed host names |
| `DB_PASSWORD` | MySQL password for the configured database user |
| `EMAIL_HOST_USER` | SMTP account used for outgoing email |
| `EMAIL_HOST_PASSWORD` | SMTP app password or credential |

The database name, host, port and database username are configured in `arms1/arms1/settings.py`.

## Security notes

- Use a unique secret key outside development.
- Keep `DJANGO_DEBUG=False` in production.
- Restrict `DJANGO_ALLOWED_HOSTS` to the domains used by the deployment.
- Rotate any credentials that were previously committed to version control.
- Review database contents and uploaded media before publishing or deploying this project.

## Current limitations

This repository does not yet provide a verified dependency manifest or a complete deployment guide. Validate the application locally, review its configuration, and add tests before using it in production.
