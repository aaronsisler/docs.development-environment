# PostgreSQL

| Versioner         | .zshrc Needed   | Version Source            | Alias Needed | Install & Build Tool |
| ----------------- | --------------- | ------------------------- | ------------ | -------------------- |
| Podman containers | Only for `psql` | The project's test config | No           | N/A                  |

## Running Postgres for a project

Projects start their own Postgres in a container, so there is nothing to install or keep running.

- Spring Boot projects: run `TestApplication` instead of `Application`. It starts the same Postgres
  container the tests use (for example `postgres:17-alpine`), runs the Flyway migrations, and stops
  the container when the app stops.
- The Podman machine must be running first

```bash
pmup
```

- See running database containers, and their mapped ports

```bash
podman ps
```

- Connect to a running container's database from the terminal

```bash
podman exec -it <container> psql -U test -d test
```

## psql without a local server

`libpq` is Postgres's client library and tools (`psql`, `pg_dump`, `pg_isready`) without the
server. Use it to connect to containers, or to remote databases.

```bash
brew install libpq
```

- It's keg-only, so add it to the `PATH` in `~/.zshrc`

```bash
export PATH="$(brew --prefix libpq)/bin:$PATH"
```

## Homebrew server (only when a long-running local server is needed)

- Show the installed version, where it keeps its data, and setup hints (under "Caveats")

```bash
brew info postgresql@17
```

- List the Postgres versions Homebrew offers

```bash
brew search postgresql
```

- Install a version

```bash
brew install postgresql@17
```

- Start, stop and check the server (`start` also starts it at login)

```bash
brew services start postgresql@17
brew services stop postgresql@17
brew services list
```

- Versioned formulas are keg-only: their commands aren't on the `PATH` by default. Either add one
  version to the `PATH` in `~/.zshrc`

```bash
export PATH="$(brew --prefix postgresql@17)/bin:$PATH"
```

- or link one version, unlinking the previous one first

```bash
brew unlink postgresql@17
brew link --force postgresql@18
```

- Create a user and database for a project. The Homebrew superuser is your macOS user, with no
  password

```bash
psql postgres -c "CREATE ROLE whoami WITH LOGIN PASSWORD 'whoami';"
psql postgres -c "CREATE DATABASE whoami OWNER whoami;"
```

- Remove a version. Data stays in `$(brew --prefix)/var/postgresql@17` until you delete it

```bash
brew services stop postgresql@17
brew uninstall postgresql@17
```

## Things to know

- Match the local version to the project's container image (for example 17), so local runs behave
  like the tests.
- Only one server can listen on port 5432. If a container or app can't connect, check what's
  already using it

```bash
lsof -i :5432
```
