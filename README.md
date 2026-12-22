# Advertisement Release Management System

A Django-based web application for managing advertisement offerings and customer orders.

## Technology

- Python 3.11 or 3.12 recommended
- Django 5.0.2
- MySQL
- `mysqlclient` (Django's MySQL database driver)
- HTML, CSS and JavaScript templates/static assets

## Project structure

The Django project is in `arms1/`.

- `myadmin/` — administration area
- `ad_agency/` — advertisement agency and advertisement-type management
- `customer/` — customer-facing pages and order workflows
- `media/` — uploaded and supporting media files
- `manage.py` — Django management entry point
- `requirements.txt` — Python dependencies
- `.env.example` — environment-variable template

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
2. Create and activate a virtual environment.
3. Install the dependencies from `requirements.txt`.
4. Create a MySQL database named `arms1`.
5. Configure the environment variables listed below.
6. From the `arms1/` directory, run migrations and start the development server.

```bash
python -m venv .venv
# Windows PowerShell:
.venv\\Scripts\\Activate.ps1
# macOS/Linux:
source .venv/bin/activate

pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

On Windows, `mysqlclient` may require a compatible build environment or prebuilt wheel. Use a supported Python version and follow the mysqlclient installation guidance if pip cannot build it.

## Environment configuration

Copy `.env.example` to a local file named `.env` and set the values for your machine. The project currently reads environment variables directly through `os.environ`; it does **not** automatically load a `.env` file. Export the variables in your terminal or configure them in your IDE before running Django.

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

- Use a unique, randomly generated secret key outside development.
- Keep `DJANGO_DEBUG=False` in production.
- Restrict `DJANGO_ALLOWED_HOSTS` to the domains used by the deployment.
- Never commit real credentials or local environment files.
- Rotate credentials that were previously committed to version control.
- Review database contents and uploaded media before publishing or deploying this project.

## Known limitations and next steps

- The current agency login implementation compares a stored password directly; agency password hashing and a secure authentication flow are required before production use.
- Review customer and agency authorization checks, object ownership checks, and POST-only state-changing actions.
- Configure HTTPS, secure cookies, email delivery, and production static/media storage before deployment.
- Run Django's system checks and add automated tests before treating the application as production-ready.
