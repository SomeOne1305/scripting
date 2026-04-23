#!/bin/bash
# ============================================================
# Todo Dashboard – Insane, colourful, real‑time system info + todo list
# Requires: curl (for weather)
# ============================================================

# ------------------------------
# Colour & Style Definitions
# ------------------------------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
BOLD='\033[1m'
NC='\033[0m' # No Colour

# ------------------------------
# Global settings
# ------------------------------
TODO_FILE="$HOME/.todo_list.txt"
TEMP_WEATHER="/tmp/weather_cache_dashboard"
CACHE_TIME=600  # 10 minutes

# Create todo file if not exists
touch "$TODO_FILE"

# ------------------------------
# Helper functions
# ------------------------------
get_weather() {
    if [[ -f "$TEMP_WEATHER" ]] && [[ $(($(date +%s) - $(stat -c %Y "$TEMP_WEATHER"))) -lt $CACHE_TIME ]]; then
        WEATHER=$(cat "$TEMP_WEATHER")
    else
        WEATHER=$(curl -s "wttr.in?format=%c+%t" 2>/dev/null)
        if [[ -z "$WEATHER" ]]; then
            WEATHER="🌡️ N/A"
        fi
        echo "$WEATHER" > "$TEMP_WEATHER"
    fi
    echo "$WEATHER"
}

get_mem_usage() {
    # Returns used memory percentage and used/total in human format
    local mem_total mem_used mem_percent
    mem_total=$(free -m | awk '/^Mem:/ {print $2}')
    mem_used=$(free -m | awk '/^Mem:/ {print $3}')
    mem_percent=$((mem_used * 100 / mem_total))
    echo "${mem_percent}% (${mem_used}/${mem_total} MB)"
}

display_header() {
    clear
    # Date
    CURRENT_DATE=$(date "+%A, %d %B %Y - %H:%M:%S")

    # Weather
    WEATHER=$(get_weather)
    WEATHER_EMOJI=$(echo "$WEATHER" | awk '{print $1}')
    WEATHER_TEMP=$(echo "$WEATHER" | awk '{print $2}')

    # Memory usage
    MEM_USAGE=$(get_mem_usage)

    # Header box
    echo -e "${CYAN}${BOLD}╔══════════════════════════════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}${BOLD}║                          📅 $CURRENT_DATE                                                ║${NC}"
    echo -e "${CYAN}${BOLD}╠══════════════════════════════════════════════════════════════════════════════════════════╣${NC}"
    echo -e "${CYAN}${BOLD}║${NC}  🌡️ Weather: $WEATHER_EMOJI $WEATHER_TEMP                                 🧠 Memory: ${MEM_USAGE}${NC}"
    echo -e "${CYAN}${BOLD}╚══════════════════════════════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

list_todos() {
    if [[ ! -s "$TODO_FILE" ]]; then
        echo -e "${YELLOW}📭 No tasks yet. Add one with option [1].${NC}"
    else
        echo -e "${GREEN}${BOLD}📋 Your Todo List:${NC}"
        nl -w2 -s'. ' "$TODO_FILE"
    fi
    echo ""
}

add_todo() {
    echo -e "${CYAN}Enter new task:${NC}"
    read -r task
    if [[ -n "$task" ]]; then
        echo "$task" >> "$TODO_FILE"
        echo -e "${GREEN}✅ Task added.${NC}"
    else
        echo -e "${RED}❌ Empty task ignored.${NC}"
    fi
    sleep 1
}

delete_todo() {
    list_todos
    if [[ ! -s "$TODO_FILE" ]]; then
        sleep 1
        return
    fi
    echo -e "${CYAN}Enter task number to delete:${NC}"
    read -r num
    if [[ "$num" =~ ^[0-9]+$ ]]; then
        # Delete line number $num
        sed -i "${num}d" "$TODO_FILE" 2>/dev/null
        echo -e "${GREEN}🗑️ Task deleted.${NC}"
    else
        echo -e "${RED}Invalid number.${NC}"
    fi
    sleep 1
}

# ------------------------------
# Main Menu
# ------------------------------
while true; do
    display_header
    list_todos
    echo -e "${BLUE}${BOLD}┌─────────────────────────────────────────────────┐${NC}"
    echo -e "${BLUE}${BOLD}│${NC}  ${GREEN}[1]${NC} ➕ Add todo task                          │"
    echo -e "${BLUE}${BOLD}│${NC}  ${GREEN}[2]${NC} ❌ Delete todo task                       │"
    echo -e "${BLUE}${BOLD}│${NC}  ${GREEN}[0]${NC} 🚪 Exit                                   │"
    echo -e "${BLUE}${BOLD}└─────────────────────────────────────────────────┘${NC}"
    echo ""
    read -p "👉 Choose an option: " choice
    case $choice in
        1) add_todo ;;
        2) delete_todo ;;
        0) echo -e "${GREEN}👋 Goodbye!${NC}"; exit 0 ;;
        *) echo -e "${RED}Invalid option.${NC}"; sleep 1 ;;
    esac
done