# new-project (static demo wrapped in Django)

This workspace contains a static HTML demo and a minimal Django wrapper so you can serve the pages via Django's development server.

## Quick start (Windows PowerShell):

1. Create and activate a virtual environment (PowerShell):

   python -m venv .venv
   .\.venv\Scripts\Activate.ps1

2. Install dependencies:

   pip install -r requirements.txt

3. Run migrations and start the dev server:

   python manage.py migrate
   python manage.py runserver

4. Open http://127.0.0.1:8000/ in your browser.

## Quick local run

From the project root (where `manage.py` is), you can start the site with the included helper scripts.

- Double-click `runserver.bat` (Windows) OR run the PowerShell helper:
  powershell -ExecutionPolicy Bypass -File .\start_server.ps1

These will attempt to install requirements, apply migrations, and run the Django dev server on http://127.0.0.1:8000/.

If anything errors, copy the full terminal output and paste it here and I will fix it.

Notes:
- Static files are served from the `assets/` folder at `/assets/`.
- Templates in `templates/` include the original static HTML pages.

## Deploying to GitHub and Render

If you want to push this project to GitHub and host on Render, follow these steps:

1. Create a new repository on GitHub and push your project:

   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin <your-git-repo-url>
   git push -u origin main

2. Ensure `.gitignore` is present (a recommended `.gitignore` is included). It ignores virtualenvs, bytecode, local DB files, and IDE configs. Keep `assets/` and `templates/` committed so your static assets and templates are deployed.

3. Prepare for Render:
   - Add a `Procfile` (included) with: `web: gunicorn mysite.wsgi --log-file -`
   - Install `gunicorn` (add to `requirements.txt`) if you plan to use Gunicorn in production.
   - Consider using `whitenoise` to serve static files in production, and configure `STATIC_ROOT`/`collectstatic` (not included automatically here).

4. On Render.com:
   - Create a new Web Service and connect it to your GitHub repo.
   - Set the Build Command to: `pip install -r requirements.txt` (or `pip3 install -r requirements.txt`).
   - Set the Start Command to the Procfile or `gunicorn mysite.wsgi --log-file -`.
   - Add environment variables: `SECRET_KEY` (a secure value), `DEBUG=false`, and any DB connection (e.g., `DATABASE_URL`) if you want PostgreSQL.
   - Run migrations on deploy via Render's dashboard or by adding a deploy hook to run `python manage.py migrate` after the build.

Notes & next steps for production
- For a production-ready site, set `DEBUG=False` and configure `ALLOWED_HOSTS` in `mysite/settings.py`.
- Add `whitenoise` to `requirements.txt` and add `Whitenoise` middleware if you want Render to serve static files without extra setup:

  pip install whitenoise

  Then add to `mysite/settings.py`:

  MIDDLEWARE = [
    'django.middleware.security.SecurityMiddleware',
    'whitenoise.middleware.WhiteNoiseMiddleware',
    # ... existing middleware ...
  ]

  STATIC_ROOT = BASE_DIR / 'static_root'

  and run:
  python manage.py collectstatic --noinput

- If you use Postgres on Render, remove or replace `db.sqlite3` locally and set your `DATABASE_URL` environment variable accordingly.

If you want, I can:
- Add `gunicorn` and `whitenoise` to `requirements.txt` and patch `mysite/settings.py` to include `WhiteNoise` and `STATIC_ROOT` (I can do this now if you want me to prepare the repo for Render).
- Or I can leave production changes to you and provide a one-click deploy checklist.
