# Zensical runs at the versions uv.lock pins. requirements.txt is exported from uv.lock for Netlify,
# which installs it with pip; make upgrade-site keeps the two in step.
ZENSICAL := env -u VIRTUAL_ENV uv run --locked zensical

# Hand upgrades of the site's lock wait out a 7-day cooldown: uv considers no file uploaded less than
# SITE_COOLDOWN ago. A cutoff given to uv lock is recorded in uv.lock, and a later `uv run --locked`
# without one rejects that lock; so a second, plain uv lock drops it, keeping the versions the first
# chose, since uv prefers the locked ones. uv lists every change.
SITE_COOLDOWN := 7 days

default: website

website:
	$(ZENSICAL) build --clean

serve:
	$(ZENSICAL) serve

check-site:
	env -u VIRTUAL_ENV uv lock --upgrade --exclude-newer "$(SITE_COOLDOWN)" --dry-run

upgrade-site:
	env -u VIRTUAL_ENV uv lock --upgrade --exclude-newer "$(SITE_COOLDOWN)" \
		&& env -u VIRTUAL_ENV uv lock \
		&& env -u VIRTUAL_ENV uv export --frozen --no-emit-project --quiet --output-file requirements.txt

clean:
	rm -rf site .cache
