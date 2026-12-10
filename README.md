[![Netlify Status](https://api.netlify.com/api/v1/badges/8c3e891f-cbec-4599-9e06-53f6046d3dd1/deploy-status)](https://app.netlify.com/sites/athenian-robotics/deploys)

## Setup
1. Clone the [athenian-robotics-mkdocs](https://github.com/athenian-robotics/athenian-robotics-mkdocs) repo.
2. Install [uv](https://docs.astral.sh/uv/).

The site is built with [Zensical](https://zensical.org) and configured in `zensical.toml`.
The Makefile targets run Zensical with uv, at the versions `uv.lock` pins,
so there is nothing else to install.
Netlify builds the site with the settings in `netlify.toml`, installing `requirements.txt`,
which `make upgrade-site` exports from `uv.lock`.

## Makefile Targets
| Command               | Description                                   |
|:----------------------|:----------------------------------------------|
| `make website`        | Build the website in site/                    |
| `make clean`          | Delete site/ and Zensical's .cache/           |
| `make serve`          | Start the live-reloading docs server          |
| `make check-site`     | List what upgrade-site would change (changes nothing) |
| `make upgrade-site`   | Upgrade Zensical and its dependencies to versions at least 7 days old, and re-export requirements.txt |

## Additional Athenian GitHub Organizations  
* [Athenian Programming](https://github.com/athenian-programming)
* [Athenian FLL](http://athenian-fll.org)