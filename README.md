[![Site](https://github.com/athenian-robotics/athenian-robotics-mkdocs/actions/workflows/site.yml/badge.svg)](https://github.com/athenian-robotics/athenian-robotics-mkdocs/actions/workflows/site.yml)

## Setup
1. Clone the [athenian-robotics-mkdocs](https://github.com/athenian-robotics/athenian-robotics-mkdocs) repo.
2. Install [uv](https://docs.astral.sh/uv/).

The site is built with [Zensical](https://zensical.org) and configured in `zensical.toml`.
The Makefile targets run Zensical with uv, at the versions `uv.lock` pins,
so there is nothing else to install.
The Site workflow publishes the site to GitHub Pages at [www.athenian-robotics.org](https://www.athenian-robotics.org)
whenever a change to it reaches master.

## Custom Domain
The site is served at `www.athenian-robotics.org`, which matches `site_url` in `zensical.toml`.
GitHub Pages is configured under Settings > Pages:

- **Source:** GitHub Actions
- **Custom domain:** `www.athenian-robotics.org`.
  With an Actions deployment, the domain is set only here; GitHub ignores a `CNAME` file in the site.
- **Enforce HTTPS:** on

The domain's DNS provider has these records
(`dig NS athenian-robotics.org` shows which provider serves them):

| Name  | Type  | Value                                                                    |
|:------|:------|:-------------------------------------------------------------------------|
| `www` | CNAME | `athenian-robotics.github.io`                                            |
| `@`   | A     | `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153` |

GitHub redirects `athenian-robotics.org` and `athenian-robotics.github.io/athenian-robotics-mkdocs/`
to `https://www.athenian-robotics.org/`, and issues and renews the HTTPS certificate for both names.

- **Use `@` for the bare domain's A records, not `*`.**
  A `*` record doesn't cover the bare domain, and it points every subdomain at GitHub Pages,
  which lets anyone publish a Pages site at one of them.
- **After a DNS change, Settings > Pages can show "DNS check unsuccessful" for a while.**
  GitHub may still have the old record cached for up to its TTL (an hour for `www`).
  Click **Check again** after that; GitHub requests the certificate once the check passes.

## GitHub Actions and Dependabot
| Workflow     | What it does                                                                                    |
|:-------------|:------------------------------------------------------------------------------------------------|
| `site.yml`   | Builds the site with `make website` and publishes it to GitHub Pages from master |
| `zizmor.yml` | Audits the workflows and `dependabot.yml` for security problems                                  |

Dependabot (`.github/dependabot.yml`) opens a weekly PR for the workflow actions and one for the site's
Python dependencies, each waiting 7 days after a release.

## Makefile Targets
| Command               | Description                                   |
|:----------------------|:----------------------------------------------|
| `make website`        | Build the website in site/, failing on any warning |
| `make clean`          | Delete site/ and Zensical's .cache/           |
| `make serve`          | Start the live-reloading docs server          |
| `make check-site`     | List what upgrade-site would change (changes nothing) |
| `make upgrade-site`   | Upgrade Zensical and its dependencies to versions at least 7 days old |

## Additional Athenian GitHub Organizations  
* [Athenian Programming](https://github.com/athenian-programming)
* [Athenian FLL](http://athenian-fll.org)