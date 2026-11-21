# Python

We use Homebrew's Python for global Python tasks, meaning anywhere on the Mac outside a
project/repo. For project/repo-specific installs and builds, see [Conda](#conda).

| Language Versioner | .zshrc Needed | Language Version | Alias Needed | Install & Build Tool |
| ------------------ | ------------- | ---------------- | ------------ | -------------------- |
| Brew               | Yes (PATH)    | Brew             | No           | N/A                  |

## Globally Available Python

Homebrew installs Python as `python3` and `python3.XX`, but not as plain `python`. To get `python`
and `pip`, `~/.zshrc` puts Homebrew's unversioned commands on the `PATH`:

```bash
export PATH="$(brew --prefix python)/libexec/bin:$PATH"
```

`brew --prefix python` resolves to whichever version Homebrew currently treats as its default
Python, so `python` follows it automatically after `brew upgrade`. Because this is a `PATH` entry
rather than an alias, scripts and other tools find `python` too, and an activated Conda environment
still takes precedence, since activation puts the environment's own Python first.

### Show the Python in use

```bash
python --version
which python
```

`which python` shows where it comes from: Homebrew's folder normally, or `./venv` inside an
activated Conda environment.

### Show which version Homebrew treats as its default Python

```bash
brew info python
```

### List the versions of Python available to install

The trailing dot narrows the search to Python versions.

```bash
brew search python@3.
```

### Update to the latest patch release

```bash
brew upgrade python
```

When Homebrew moves its default to a new minor version (for example 3.15 to 3.16), `brew upgrade`
installs it and `python` follows.

### Install another version alongside the default

It's available as `python3.XX`, while `python` stays the default.

```bash
brew install python@3.XX
```

### Packages

Homebrew's Python is externally managed: `pip install` into it is refused with an
"externally-managed-environment" error. That's intentional, because packages installed there break
on the next `brew upgrade`. Install packages into a project environment instead.

## Conda

| Language Versioner | .zshrc Needed      | Language Version | Alias Needed | Install & Build Tool |
| ------------------ | ------------------ | ---------------- | ------------ | -------------------- |
| Conda              | No, see note below | Conda commands   | Yes          | conda, pip           |

**_NOTE:_** `.zshrc` is modified during the initial Conda installation/init process. It is not
adjusted afterwards.

Conda doesn't activate its `base` environment in new terminals, so it only affects a terminal once a
project environment is activated. If that ever changes:

```bash
conda config --set auto_activate_base false
```

### Update Conda to the latest version

```bash
conda --version
conda update conda
conda --version
```

### List the versions of Python available

```bash
conda search python
```

### Environments

Each project keeps its environment in a `venv` folder in its root, with its own Python version and
packages.

### Create, activate and deactivate an environment

Using aliases

```bash
condac
condaa
condad
```

Using the commands behind the aliases

```bash
conda create --prefix venv/ python=3.13
conda activate ./venv
conda deactivate
```

### Install the packages from a requirements file

**_NOTE:_** Activate the environment first.

```bash
pipir
```

Which runs

```bash
pip install -r requirements.txt
```

### Creating a replicable environment

Saving the dependencies of an activated environment

```bash
conda env export --prefix ./venv > environment.yml
```

Instantiating an environment from an environment file

```bash
conda env create --prefix ./venv -f environment.yml
```

### Remove an environment

```bash
conda env remove --prefix ./venv
```

### Update Python to the latest patch release within an active environment

**_NOTE:_** Activate the environment first.

Stays on the same minor version, e.g. from 3.13.0 to the latest 3.13.X.

```bash
conda update python
```

### Upgrade Python to a different minor version within an active environment

**_NOTE:_** Activate the environment first.

Moves to the stated version, e.g. from 3.10 to 3.13. Packages are re-resolved for the new version.

```bash
conda install python=3.13
```

## Later

For projects that don't need Conda's scientific packages, uv is a lighter alternative: it manages
Python versions and per-project environments, and installs packages much faster.
