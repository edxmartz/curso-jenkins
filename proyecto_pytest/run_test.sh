#!/bin/bash
set -e   # si un comando falla, el script se detiene y Jenkins marca el build como fallido

echo "Ingresando al directorio del proyecto"
cd "$(dirname "$0")"

echo "Creando entorno virtual"

if [ ! -d "venv" ]; then
    python3 -m venv venv
fi
echo "Activando entorno virtual"
source venv/bin/activate

echo "Instalando dependencias"
pip install --upgrade pip
pip install -r requirements.txt
echo "ejecutando pruebas con pytest"
pytest test/ --junitxml=reports/test-results.xml --html=reports/test-results.html --self-contained-html || true
echo "pruebas finalizadas resultados en reports/test-results.xml y reports/test-results.html"