# Node.js

| Installed By    | .zshrc Needed | Version Manager | Alias Needed | Install & Build Tool |
| --------------- | ------------- | --------------- | ------------ | -------------------- |
| Brew and .zshrc | Yes           | fnm             | No           | pnpm                 |

## fnm (Fast Node Manager)

fnm installs and switches between Node.js versions. It reads the same `.nvmrc` files as nvm, and
switches versions automatically when you `cd` into a folder that has one.

### Setup

- Install fnm

```bash
brew install fnm
```

- Load fnm in every new shell, with automatic switching on `cd` (add to `~/.zshrc`)

```bash
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"
```

- On Windows (Git Bash), install with winget and add the same line to `~/.bashrc`, with `bash`

```bash
winget install Schniz.fnm
eval "$(fnm env --use-on-cd --shell bash)"
```

### Everyday commands

- List the versions of Node installed locally

```bash
fnm list
```

- List all versions of Node available to install

```bash
fnm list-remote
```

- Show the version of Node in use

```bash
fnm current
```

- Install the newest release of a major version, e.g. after Node releases patches for 24

```bash
fnm install 24
```

- Install the latest long-term support (LTS) release

```bash
fnm install --lts
```

- Install a different version of Node than the latest

```bash
fnm install 18
```

- Use an installed version of Node in the current shell session

```bash
fnm use 18
```

- Set the default Node version for new shell sessions

```bash
fnm default 24
```

- Remove a version you no longer need

```bash
fnm uninstall 18
```

### Per-project versions

- Pin a project's Node version by adding a `.nvmrc` file to its root folder

```bash
echo "24" > .nvmrc
```

- After that, `cd` into the project switches to its version automatically. If the version isn't
  installed yet, install exactly what the file asks for

```bash
fnm install
```

## npm

npm comes with Node, so there is nothing to install. Each Node version has its own npm.

- Install a project's dependencies, exactly as recorded in `package-lock.json`

```bash
npm ci
```

- Install dependencies and update `package-lock.json` when needed

```bash
npm install
```

- Add a dependency, or a development-only dependency

```bash
npm install <package>
npm install --save-dev <package>
```

- Run a script defined in `package.json`

```bash
npm run <script>
```

- Show dependencies with newer versions available

```bash
npm outdated
```

## pnpm

Install pnpm with Homebrew:

```bash
brew install pnpm
```

pnpm shares package files between projects while keeping project dependencies isolated. Use the
project's pinned version in `package.json` (`"packageManager": "pnpm@<version>"`) and commit
`pnpm-lock.yaml` so installs remain consistent.

pnpm may block dependency build scripts until they are explicitly reviewed and approved. Approvals
are recorded in `pnpm-workspace.yaml`; approve only packages the project requires.

- Install dependencies exactly as recorded in `pnpm-lock.yaml`

```bash
pnpm install --frozen-lockfile
```

- Add a dependency, or a development-only dependency

```bash
pnpm add <package>
pnpm add --save-dev <package>
```

- Run a script defined in `package.json`

```bash
pnpm run <script>
```

- Show dependencies with newer versions available

```bash
pnpm outdated
```

## Things to know

- Globally installed npm packages (`npm install -g ...`) belong to one Node version. After
  installing a new version, reinstall the global packages you need.
- If Starship warns that its command to run `node` timed out after `fnm use`, the Node version switch
  succeeded; Starship's prompt timed out while detecting the version. Increase `command_timeout`
  (in milliseconds) in `~/.config/starship.toml`, for example:

  ```toml
  command_timeout = 1000
  ```

- Folders without a `.nvmrc` or `.node-version` file use the default version.
- Commit the lockfile for the package manager the project uses (`package-lock.json` for npm or
  `pnpm-lock.yaml` for pnpm). It records dependency versions so every machine and pipeline installs
  the same ones.
