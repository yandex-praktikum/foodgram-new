#!/bin/bash
# Загрузка справочников из CSV (ингредиенты и теги).
# Запускайте из корня backend/, когда есть manage.py и команда load_ingredients.

case "$OSTYPE" in
    msys*)    python=python ;;
    cygwin*)  python=python ;;
    *)        python=python3 ;;
esac

PATH_TO_MANAGE_PY=$(find .. -maxdepth 3 -name "manage.py" -not -path "*/env/*" -not -path "*/venv/*" | head -n 1)
if [ -z "$PATH_TO_MANAGE_PY" ]; then
    echo "Не найден manage.py. Создайте Django-проект в backend/."
    exit 1
fi

BASE_DIR="$(dirname "${PATH_TO_MANAGE_PY}")"
cd "$BASE_DIR" || exit 1

$python manage.py load_ingredients
