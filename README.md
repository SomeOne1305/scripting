# 📋 Todo Dashboard – Colourful Terminal Dashboard with Todo List

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)

A **beautiful, real‑time terminal dashboard** that shows live date, weather, memory usage, and a persistent todo list – all in a colourful, boxed UI. Perfect for daily use, scripting practice, or as a base for your own custom dashboards.

![Dashboard Preview](https://via.placeholder.com/800x400?text=Dashboard+Screenshot) _(Add your own screenshot here)_

---

## ✨ Features

| Feature               | Description                                                                            |
| --------------------- | -------------------------------------------------------------------------------------- |
| 🕒 **Live Header**    | Current date & time, weather (emoji + temperature), and memory usage (percentage + MB) |
| 🌦️ **Weather**        | Fetch from `wttr.in` – cached for 10 minutes to avoid rate limits                      |
| 🧠 **Memory Monitor** | Shows used memory percentage and used/total in MB (updates every refresh)              |
| ✅ **Todo List**      | Persistent tasks stored in `~/.todo_list.txt`                                          |
| ➕ **Add Task**       | Append a new task to your list                                                         |
| ❌ **Delete Task**    | Remove a task by its line number                                                       |
| 🎨 **Colourful UI**   | Clean, boxed interface with ANSI colours (works on any modern terminal)                |
| 🔁 **Auto‑refresh**   | Header updates every time you return to the main menu                                  |

---

## 📦 Requirements

- **Bash** 4.0+
- **curl** – for weather API (install with `sudo apt install curl` on Debian/Ubuntu)
- A terminal that supports ANSI escape codes (all modern terminals do)

No root privileges needed – runs as a normal user.

---
