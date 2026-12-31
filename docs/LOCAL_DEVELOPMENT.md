# Local development

Hugo runs in a container, so the host only needs **Docker** (with Compose), `make` and `git`.

## Commands

| Command      | What it does                                          |
| ------------ | ----------------------------------------------------- |
| `make dev`   | Serves the site on <http://localhost:1313>, live reload |
| `make down`  | Removes the dev container                             |
| `make build` | Production build into `public/`                       |
| `make clean` | Deletes `public/`, `resources/` and the Hugo lock     |

- Another port: `PORT=8080 make dev`
- The first run downloads the theme submodule and the Hugo image (about 600 MB).
- "failed to connect to the docker API": the selected Docker context is not running. Start Docker Desktop, or use the system daemon with `DOCKER_CONTEXT=default make dev`.

## Layout

| Path                             | Content                                        |
| -------------------------------- | ---------------------------------------------- |
| `hugo.yaml`                      | Site settings, home page, menu, social links   |
| `content/about.md`               | About page: experience, projects, education    |
| `assets/css/extended/custom.css` | Style overrides, loaded by PaperMod            |
| `static/`                        | Files served as they are (favicon, documents, photos) |
| `themes/PaperMod`                | Theme (git submodule, don't edit)              |
| `compose.yaml`                   | Hugo version and dev server options            |

## Editing

- A role or date line under a heading gets the muted style with `{.meta}` on the next line.
- **Photos:** files in `static/` are published byte for byte, including EXIF data such as GPS position. Strip it first, for example with ImageMagick: `convert in.jpg -auto-orient -resize 1600x1600 -strip out.jpg`.
- `posts/` is listed in `.gitignore`: remove that line before starting a blog, or new posts won't be committed.

## Updating

- **Hugo:** change the image tag in `compose.yaml` (used locally and in CI).
- **Theme:** `git submodule update --remote themes/PaperMod`, check the site, then commit.
