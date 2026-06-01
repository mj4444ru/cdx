# cdx

Interactive TUI directory picker for the terminal. Type a query, navigate the list, press Enter — your shell changes to the selected directory.

## Installation

```bash
git clone https://github.com/mj4444ru/cdx-cli ~/path/to/cdx
cd ~/path/to/cdx
bash install.sh
source ~/.bashrc
```

## First run

On the first launch, specify the root directory to search:

```bash
cdx ~/Projects
```

The path is saved to `~/.config/cdx/cdx.ini` and reused automatically on subsequent runs.

## Usage

```
cdx [root-path]
cdx --help
```

| Invocation | Effect |
|---|---|
| `cdx` | Open picker using the saved root path |
| `cdx ~/Projects` | Save new root path and open picker |
| `cdx --help` | Show help |

## Controls

| Key | Action |
|---|---|
| Type | Filter by directory name |
| `↑` / `↓` | Move through the list |
| `→` / `Tab` | Browse into directory |
| `←` / `Backspace` | Go back |
| `Enter` | Change to selected directory |
| `Esc` | Quit without changing directory |

## Configuration

Settings are stored in `~/.config/cdx/cdx.ini`:

```ini
[cdx]
root-path = /home/user/Projects
```

## Localization

Messages are loaded from `lang/{language-code}.json`. If no file exists for the system language, `lang/en.json` is used as fallback. Currently bundled: `en`, `ru`.

To add a language, create `lang/xx.json` following the structure of an existing file.

## Uninstall

```bash
bash uninstall.sh
source ~/.bashrc
```
