#!/bin/bash

# ===== build.sh - скрипт сборки десктопного приложения =====

# Выход при ошибках
set -e

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_header() {
    echo -e "\n${YELLOW}=======================================${NC}"
    echo -e "${YELLOW}$1${NC}"
    echo -e "${YELLOW}=======================================${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Определение OS
get_os_name() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "macOS"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "Linux"
    elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
        echo "Windows"
    else
        echo "unknown"
    fi
}

# Проверка наличия зависимостей
check_dependencies() {
    print_header "Проверка зависимостей"
    
    # Check npm
    if ! command -v npm &> /dev/null; then
        print_error "npm не установлен"
        exit 1
    fi
    print_success "npm доступен (версия: $(npm --version))"
    
    # Check node
    if ! command -v node &> /dev/null; then
        print_error "Node.js не установлен"
        exit 1
    fi
    print_success "Node.js доступен (версия: $(node --version))"
    
    # Check git
    if ! command -v git &> /dev/null; then
        print_error "Git не установлен"
        exit 1
    fi
    print_success "Git доступен"
}

# Установка зависимостей
install_dependencies() {
    print_header "Установка зависимостей"
    echo "Выполняется: npm install"
    npm install --ci
    print_success "Зависимости установлены"
}

# Типичная проверка и сборка
run_type_check() {
    print_header "Проверка типов (TypeScript)"
    npm run typecheck
    print_success "Проверка типов пройдена"
}

# Основная функция сборки
build_for_os() {
    local os_name=$1
    
    case $os_name in
        "macOS")
            print_header "Сборка для macOS"
            echo "Выполняется: npm run build:mac"
            npm run build:mac
            print_success "Сборка для macOS завершена"
            # Поиск готового дистрибутива
            find . -maxdepth 2 -name "*.dmg" -o -name "*.zip" | while read -r file; do
                print_success "Готовый файл: $file"
            done
            ;;
        "Linux")
            print_header "Сборка для Linux"
            echo "Выполняется: npm run build:linux"
            npm run build:linux
            print_success "Сборка для Linux завершена"
            # Поиск готовых файлов сборки
            find . -maxdepth 2 \( -name "*.AppImage" -o -name "*.deb" -o -name "*.snap" -o -name "*.flatpak" \) | while read -r file; do
                print_success "Готовый файл: $file"
            done
            ;;
        "Windows")
            print_header "Сборка для Windows"
            echo "Выполняется: npm run build:win"
            npm run build:win
            print_success "Сборка для Windows завершена"
            # Поиск готовых файлов сборки
            find . -maxdepth 2 -name "*.exe" -o -name "*.msi" | while read -r file; do
                print_success "Готовый файл: $file"
            done
            ;;
        *)
            print_error "Неизвестная операционная система: $os_name"
            exit 1
            ;;
    esac
}

# Основная логика
main() {
    clear
    
    print_header "Скрипт сборки десктопного приложения - Open WebUI-Desktop"
    
    # Определяем ОС
    os_name=$(get_os_name)
    print_success "Определена операционная система: $os_name"
    
    # Проверяем зависимости
    check_dependencies
    
    # Опционально: установка зависимостей (можно пропустить, если уже установлены)
    read -p "Уже установлены зависимости? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        :
    else
        install_dependencies
    fi
    
    # Запускаем типичную проверку
    read -p "Запустить проверку типов? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        run_type_check
    fi
    
    # Сборка для текущей ОС
    build_for_os "$os_name"
    
    print_header "✅ Сборка завершена успешно!"
    echo
    echo "Готовые файлы сборки расположены в папке dist/"
    ls -lh dist/
}

# Запуск
main "$@"
