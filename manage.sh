#!/bin/bash

# Dừng script ngay lập tức nếu có lỗi
set -e

# --- Tiện ích & Màu sắc ---
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; BLUE='\033[0;34m'; NC='\033[0m'
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
export DAGSTER_HOME="${SCRIPT_DIR}/dagster_home"

# --- Hàm Tiện ích (Functions) ---

print_header() { echo -e "\n${BLUE}--- $1 ---${NC}"; }
hyperlink() { echo -e "\033]8;;${1}\007${2}\033]8;;\007"; }

load_env() {
    if [ -f .env ]; then
        set -a; source .env; set +a
    else
        echo -e "${RED}Error: .env file not found. Please create one.${NC}"; exit 1
    fi
    if [[ -z "$POSTGRES_USER" ]]; then
        echo -e "${RED}Error: POSTGRES_USER is not set in your .env file.${NC}"; exit 1
    fi
}

load_env

wait_for_postgres() {
    print_header "Waiting for PostgreSQL to be ready (max 30s)"
    counter=0
    until docker-compose exec -T \
      -e PGUSER="$POSTGRES_USER" \
      -e PGPASSWORD="$POSTGRES_PASSWORD" \
      -e PGDATABASE="$POSTGRES_DB" \
      postgres_db pg_isready -q; do
        printf "."
        sleep 2; counter=$((counter+1))
        if [[ $counter -gt 15 ]]; then
            echo -e "\n${RED}Error: PostgreSQL failed to start. Check logs: './manage.sh logs postgres_db'${NC}"; exit 1
        fi
    done
    echo -e "\n${GREEN}✅ PostgreSQL is ready!${NC}"
}

prepare_dbt() {
    print_header "Preparing dbt project"
    ( set -e; cd dbt_yelp; echo "   - Installing dbt packages..."; poetry run dbt deps --quiet; echo "   - Compiling dbt project..."; poetry run dbt compile; )
    if [[ $? -ne 0 ]]; then echo -e "\n${RED}Error: dbt compile failed.${NC}"; exit 1; fi
    echo -e "${GREEN}✅ dbt project is ready!${NC}"
}

cleanup() {
    print_header "⏹️  Signal received, stopping all services"
    # Dừng các tiến trình local đang chạy
    pkill -f "dagster dev" 2>/dev/null || true
    pkill -f "atoti_app/main.py" 2>/dev/null || true
    # Dừng Docker
    docker-compose down
    echo -e "${GREEN}✅ All services have been stopped.${NC}"
    exit 0
}

# Bẫy tín hiệu Ctrl+C để chạy hàm cleanup cho toàn bộ script
trap cleanup SIGINT

# --- Lệnh Chính (Main Logic) ---
COMMAND=$1
shift

case "$COMMAND" in

  start-dev)
    print_header "🚀 Starting SSIS Development Mode (Dagster + dbt)"
    docker-compose up -d postgres_db
    wait_for_postgres
    prepare_dbt
    print_header "🎼 Launching Dagster UI Server"
    echo -e "${GREEN}Development environment is ready! You can now access:${NC}"
    echo -n "   - 🔗 Dagster UI (for pipelines): "; hyperlink "http://localhost:3000" "${YELLOW}http://localhost:3000${NC}"; echo ""
    echo "   - 🐘 PostgreSQL Database: ${YELLOW}localhost:5432${NC}"
    echo -e "\n${YELLOW}Running 'dagster dev'. Press Ctrl+C in this terminal to stop the environment.${NC}"
    echo "--------------------------------------------------------------------------------"
    poetry run dagster dev -m yelp_dagster.definitions &
    # Lưu PID để có thể kill sau này nếu cần, nhưng trap sẽ xử lý
    DAGSTER_PID=$!
    wait
    ;;

  start-ssas)
    print_header "🧠 Starting SSAS Analytics Mode (Atoti)"
    docker-compose up -d postgres_db
    wait_for_postgres

    print_header "Verifying Gold tables existence..."
    TABLE_COUNT=$(docker-compose exec -T \
      -e PGUSER="$POSTGRES_USER" \
      -e PGPASSWORD="$POSTGRES_PASSWORD" \
      -e PGDATABASE="$POSTGRES_DB" \
      postgres_db psql -t -c "SELECT count(*) FROM information_schema.tables WHERE table_schema = 'gold';" | xargs)

    if [[ "$TABLE_COUNT" -lt 4 ]]; then
        echo -e "${RED}Error: Gold tables not found. Run './manage.sh run-olap' first.${NC}"; exit 1
    fi
    echo -e "${GREEN}✅ Gold tables found! Launching Atoti...${NC}"

    echo "----------------------------------------------------------------"
    poetry run python atoti_app/main.py
    ;;

  run-olap)
    print_header "🔄 EXECUTING FULL OLAP RUN (Reset -> SSIS -> SSAS)"

    echo -e "\n${YELLOW}Step 1: Hard resetting the environment...${NC}"
    ./manage.sh reset --confirm

    echo -e "\n${YELLOW}Step 2: Running the SSIS data integration process...${NC}"
    docker-compose up -d postgres_db
    wait_for_postgres
    prepare_dbt

    echo "   - Materializing all assets with Dagster..."
    poetry run dagster asset materialize --select '*' -m yelp_dagster.definitions

    echo -e "${GREEN}✅ SSIS Process Completed.${NC}"

    echo -e "\n${YELLOW}Step 3: Starting the SSAS analytics server...${NC}"
    echo "----------------------------------------------------------------"
    poetry run python atoti_app/main.py
    ;;

  stop)
    print_header "⏹️  Stopping Docker services"
    docker-compose down
    echo -e "${GREEN}✅ Docker services stopped.${NC}"
    ;;

  reset)
    print_header "💣 HARD RESETTING ENVIRONMENT"
    if [[ "$1" != "--confirm" ]]; then
        echo -e "${RED}WARNING: This will permanently delete all data and configurations!${NC}"
        read -p "Type 'DELETE' to confirm: " confirmation
        if [[ "$confirmation" != "DELETE" ]]; then
            echo "Reset cancelled."; exit 1
        fi
    fi
    docker-compose down --volumes --remove-orphans
    echo "   - Deleting dagster_home directory..."
    rm -rf dagster_home/
    mkdir -p dagster_home/logs
    echo "   - Deleting atoti_content directory..."
    rm -rf atoti_content/
    echo -e "${GREEN}✅ Hard Reset complete.${NC}"
    ;;

  status)
    print_header "📊 System Status"
    echo "--- Local Python Processes ---"
    if pgrep -f "dagster dev" > /dev/null; then echo -e "  - Dagster Dev (SSIS): ${GREEN}Running${NC}"; else echo -e "  - Dagster Dev (SSIS): ${RED}Stopped${NC}"; fi
    if pgrep -f "atoti_app/main.py" > /dev/null; then echo -e "  - Atoti Server (SSAS): ${GREEN}Running${NC}"; else echo -e "  - Atoti Server (SSAS): ${RED}Stopped${NC}"; fi
    echo ""; echo "--- Docker Containers ---"; docker-compose ps; echo ""
    ;;

  logs)
    if [[ -z "$1" ]]; then echo -e "${RED}Error: Specify a container (e.g., postgres_db).${NC}"; exit 1; fi
    print_header "📋 Tailing logs for Docker service '$1'"
    docker-compose logs -f "$1"
    ;;

  exec)
    if [[ -z "$1" ]]; then echo -e "${RED}Error: Specify a container (e.g., postgres_db).${NC}"; exit 1; fi
    CONTAINER=$1; shift; COMMAND=${@:-sh}
    print_header "🛰️  Opening shell into container '$CONTAINER'"
    docker-compose exec "$CONTAINER" $COMMAND
    ;;

  run-dbt)
    if [[ -z "$1" ]]; then echo -e "${RED}Error: dbt command is required.${NC}"; exit 1; fi
    print_header "🏃 Running dbt command: 'dbt $*'"
    (cd dbt_yelp && poetry run dbt "$@")
    echo -e "${GREEN}✅ dbt command finished.${NC}"
    ;;

  cleanup)
    print_header "🧹 Cleaning up unused Docker resources"
    read -p "Are you sure you want to continue? (y/N) " -n 1 -r; echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        docker system prune -f; echo -e "${GREEN}✅ Cleanup complete!${NC}";
    else
        echo "Cleanup cancelled."
    fi
    ;;

  *)
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║ YELP DATA PLATFORM - MANAGEMENT CONSOLE                       ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo ""; echo -e "${GREEN}WORKFLOW MODES:${NC}"
    echo "  ${YELLOW}./manage.sh start-dev${NC}       - 🚀 Chế độ SSIS: Chạy Postgres & Dagster UI để phát triển pipeline."
    echo "  ${BLUE}./manage.sh start-ssas${NC}      - 🧠 Chế độ SSAS: Chạy Postgres & Atoti để phân tích dữ liệu đã có."
    echo "  ${RED}./manage.sh run-olap${NC}        - 🔄 Chạy lại toàn bộ: Reset -> SSIS -> SSAS."
    echo ""; echo -e "${GREEN}MANAGEMENT & UTILITIES:${NC}"
    echo "  ${YELLOW}./manage.sh stop${NC}            - ⏹️ Dừng các container Docker."
    echo "  ${YELLOW}./manage.sh status${NC}          - 📊 Hiển thị trạng thái các dịch vụ (local & docker)."
    echo "  ${YELLOW}./manage.sh logs <cont>${NC}      - 📋 Xem log của một container (e.g., postgres_db)."
    echo "  ${YELLOW}./manage.sh exec <cont>${NC}      - 🛰️ Mở shell vào container (e.g., 'exec postgres_db psql')."
    echo "  ${YELLOW}./manage.sh run-dbt <cmd>${NC}    - 🏃 Chạy một lệnh dbt bất kỳ (e.g., 'run-dbt test')."
    echo "  ${YELLOW}./manage.sh cleanup${NC}         - 🧹 Dọn dẹp hệ thống Docker (xóa tài nguyên không dùng)."
    echo "  ${RED}./manage.sh reset${NC}           - 💣 Xóa sạch dữ liệu, Docker volumes và cấu hình."
    echo ""; exit 1
    ;;
esac