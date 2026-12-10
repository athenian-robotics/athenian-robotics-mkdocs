# Zensical runs at the versions uv.lock pins. requirements.txt is exported from uv.lock for Netlify,
# which installs it with pip; make upgrade-site keeps the two in step, CI checks that they match, and
# the Dependabot workflow re-exports it on Dependabot's uv.lock updates.
ZENSICAL := env -u VIRTUAL_ENV uv run --locked zensical

# Hand upgrades of the site's lock wait out a 7-day cooldown, as Dependabot's do: uv considers no file
# uploaded less than SITE_COOLDOWN ago. A cutoff given to uv lock is recorded in uv.lock, and a later
# `uv run --locked` without one rejects that lock; so a second, plain uv lock drops it, keeping the
# versions the first chose, since uv prefers the locked ones. uv lists every change.
SITE_COOLDOWN := 7 days

default: website

# --strict fails the build on any warning, such as a link to a page that does not exist
website:
	$(ZENSICAL) build --clean --strict

serve:
	$(ZENSICAL) serve

check-site:
	env -u VIRTUAL_ENV uv lock --upgrade --exclude-newer "$(SITE_COOLDOWN)" --dry-run

upgrade-site:
	env -u VIRTUAL_ENV uv lock --upgrade --exclude-newer "$(SITE_COOLDOWN)" \
		&& env -u VIRTUAL_ENV uv lock \
		&& $(MAKE) requirements

# Writes requirements.txt, the versions uv.lock pins with their hashes, for Netlify's pip install
requirements:
	env -u VIRTUAL_ENV uv export --frozen --no-emit-project --quiet --output-file requirements.txt

clean:
	rm -rf site .cache

.PHONY: default website serve check-site upgrade-site requirements clean
