# notebook-template

A small starting point for Python notebook projects in VS Code, with isolated dependencies, formatting, and linting.

## Tools

- **Git:** downloads and tracks your project.
- **Python:** runs your code.
- **uv:** installs Python and project packages into `.venv`.
- **Jupyter / ipykernel:** runs notebook cells using that environment.
- **VS Code + Python/Pylance:** edits code and provides completions and type checks.
- **Ruff:** formats code, sorts imports, and checks for common mistakes.

## Install

### 1. System tools

Choose your distribution:

**Fedora**

```bash
sudo dnf install -y git curl
```

**Debian / Ubuntu**

```bash
sudo apt update
sudo apt install -y git curl ca-certificates
```

**Arch Linux**

```bash
sudo pacman -Syu --needed git curl
```

### 2. Install uv (all three distributions)

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
```

### 3. Set up your project

Open [ArberTu474/notebook-template](https://github.com/ArberTu474/notebook-template) on GitHub and choose **Use this template → Create a new repository**.
Clone your new repository, replacing the URL below:

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-PROJECT.git
cd YOUR-PROJECT
uv sync --locked
code .
```

uv downloads the Python version in `.python-version`, creates `.venv`, and installs the locked packages, including ipykernel and Ruff. No system Python installation or environment activation is needed.

## Project structure

```text
notebook-template/
├── .vscode/                 # Editor settings and extension recommendations
├── datasets/
│   ├── raw/                 # Original data, kept unchanged
│   └── processed/           # Cleaned or transformed data
├── notebooks/               # Code, explanations, and saved results
│   └── hello-world.ipynb    # Starter notebook
├── outputs/
│   ├── figures/             # Exported charts and images
│   └── reports/             # Generated PDF or HTML reports
├── src/
│   └── notebook_tasks/      # Check, format, fix, and verify commands
│       └── __init__.py
├── .gitignore               # Files and folders excluded from Git
├── .python-version         # Python version used by uv
├── pyproject.toml          # Project details, dependencies, and tool settings
├── uv.lock                 # Exact dependency versions
└── README.md               # Project documentation
```

The empty data and output folders contain `.gitkeep` placeholders so Git includes them in the template. Their other contents are ignored by default; adjust `.gitignore` if you want to submit data or exported files. Graphs saved inside notebooks are still included.

Before submitting, delete the `.gitkeep` files from these folders and commit their removal:

```bash
find datasets outputs -type f -name .gitkeep -delete
```

Git does not track empty folders, so folders without any tracked files will disappear from the GitHub view. Keep only the folders your project needs, and update this structure to match.

## Use in VS Code

1. Install the recommended extensions when prompted, or use these links:
   - [Python](https://marketplace.visualstudio.com/items?itemName=ms-python.python)
   - [Pylance](https://marketplace.visualstudio.com/items?itemName=ms-python.vscode-pylance)
   - [Jupyter](https://marketplace.visualstudio.com/items?itemName=ms-toolsai.jupyter)
   - [Ruff](https://marketplace.visualstudio.com/items?itemName=charliermarsh.ruff)

   **Optional:** install them from the terminal instead:

   ```bash
   code --install-extension ms-python.python
   code --install-extension ms-python.vscode-pylance
   code --install-extension ms-toolsai.jupyter
   code --install-extension charliermarsh.ruff
   ```
2. Open the command palette (`Ctrl+Shift+P`), choose **Python: Select Interpreter**, and select `.venv/bin/python`.
3. Open `notebooks/hello-world.ipynb`. Click **Select Kernel → Python Environments** and choose the same `.venv`.
4. Press `Shift+Enter` to run a cell. Use **+ Code** or **+ Markdown** to add cells.
5. Save (`Ctrl+S`) to format code and apply available fixes/import sorting.

## Manage packages and check your code

Run these commands in **Terminal → New Terminal** in VS Code, from the project folder containing `pyproject.toml`, not inside a notebook cell.

### Add packages

If a tutorial says `pip install numpy pandas`, use this instead:

```bash
uv add numpy pandas
```

Replace `numpy pandas` with the packages your tutorial needs. `uv add` installs them into `.venv` and records them in `pyproject.toml` and `uv.lock`, so others can recreate your environment. Plain `pip install` does not update these project files.

For development tools, such as the pytest test runner, use:

```bash
uv add --dev pytest
```

These are examples, not required setup steps. If a notebook cannot find a newly added package, check that its kernel uses `.venv` and restart the kernel.

### Install recorded dependencies

After cloning the project or pulling dependency changes, run:

```bash
uv sync --locked
```

This installs the versions already recorded in `uv.lock`, including development tools.

### Check and format code

`uv run` runs a command inside the project's environment. These shortcuts check or format Python files and notebooks in the current folder and its subfolders:

```bash
uv run check   # Report lint issues (same as uv run ruff check .)
uv run format  # Rewrite formatting (same as uv run ruff format .)
uv run fix     # Apply available lint fixes and sort imports
uv run verify  # Check lint AND formatting without changing files
```

The shortcuts are defined in `pyproject.toml` and `src/notebook_tasks/`. `check`, `format`, and `fix` accept Ruff options, such as `uv run format --check` to check formatting without changing files. `verify` accepts file or folder paths, such as `uv run verify src`, and fails if either check fails.

Lint checks flag common mistakes and style issues; they do not test whether your code produces the right results.

Commit `pyproject.toml` and `uv.lock` when dependencies change. `.venv`, secrets, and generated outputs are ignored by Git.

For school submissions, keep saved notebook outputs so graphs and results appear on GitHub.

## Make this your own project

Before submitting a school project:

1. **GitHub:** give your repository a project-specific name and description.
2. **`pyproject.toml`:** change `[project]` → `name` from `notebook-template` to your project name, such as `weather-analysis`. Then run `uv sync` to update the environment and `uv.lock`; do not edit the lockfile manually.
3. **`README.md`:** replace the title and introduction with your project's purpose, course/assignment details, and a short summary of your results. Update the GitHub link and clone commands to your own repository, including the folder name after `cd`. Remove template-specific instructions, including this checklist, and keep the setup instructions your reader needs.
4. **`notebooks/`:** replace `hello-world.ipynb` with your work and remove unrelated examples or exercises. Use descriptive filenames and add Markdown explaining your approach and conclusions.
5. **Data and folders:** document where your data comes from and how to obtain it. Contents of `datasets/` and `outputs/` are ignored by Git except for `.gitkeep` placeholders, so provide download instructions or adjust `.gitignore` if those files should be included. Delete the `.gitkeep` files before submitting, as shown in **Project structure**.
6. **Final check:** run `uv run verify`, restart the notebook kernel, run all cells in order, and save. Commit your work, including `pyproject.toml` and `uv.lock`, then check that your notebooks and graphs display correctly on GitHub.

Keep `src/notebook_tasks/` and the `[project.scripts]` entries to retain the check/format commands. They do not need renaming when you change the project name. The `.vscode/` settings are also reusable.
