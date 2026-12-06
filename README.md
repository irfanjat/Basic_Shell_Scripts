# Basic Shell Scripts

A small collection of Bash practice scripts created while learning shell scripting basics. Each script is standalone and focuses on a simple concept such as loops, conditionals, user input, or calling external commands.

## Repository Contents

| Script | Purpose | Notes |
| --- | --- | --- |
| `eldering.sh` | Small number-guessing game with an Elden Ring theme. | Prompts for `0` or `1`. |
| `for.sh` | Simple `for` loop example. | Prints a fixed coffee-count message. |
| `for_internet_down.sh` | Checks whether a host responds to ping. | Prompts for a host/domain and runs until it is reachable. |
| `for_weather.sh` | Fetches weather summaries from `wttr.in`. | Reads city names from `cities.txt` (one per line) in the current directory. |
| `getrichquick.sh` | Interactive " millionaire age" demo using random numbers. | Prompts for name and age. |
| `hiirfan.sh` | Basic script that prints a short sequence of messages. | No input required. |
| `pushups.sh` | Loop example that counts from 1 to 100. | Prints a pushup counter message. |

## Prerequisites

- Bash (`bash`)
- `ping` (for `for_internet_down.sh`)
- `curl` and internet access (for `for_weather.sh`)
- A `cities.txt` file when using `for_weather.sh`, for example:

```text
karachi
lahore
islamabad
```

## Usage

Make scripts executable (optional) and run them from this directory:

```bash
chmod +x *.sh

./hiirfan.sh
./pushups.sh
./getrichquick.sh
./eldering.sh
./for_internet_down.sh
./for_weather.sh
```

Notes:
- `for_internet_down.sh` keeps checking every 2 seconds until the target responds.
- `for_weather.sh` expects `cities.txt` in the same directory.

## Script Flow (example: `for_internet_down.sh`)

```mermaid
flowchart TD
    A[Start] --> B[Prompt for target host]
    B --> C{Ping target}
    C -->|Reachable| D[Print success and exit]
    C -->|Not reachable| E[Print status message]
    E --> F[Wait 2 seconds]
    F --> C
```

## Structure

```text
Basic_Shell_Scripts/
├── README.md
├── eldering.sh
├── for.sh
├── for_internet_down.sh
├── for_weather.sh
├── getrichquick.sh
├── hiirfan.sh
└── pushups.sh
```
