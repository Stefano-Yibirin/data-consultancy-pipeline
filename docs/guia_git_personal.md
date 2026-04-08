# Guía Personal — Git y Terminal

## Contexto
Esta guía explica los comandos que usé para configurar este repositorio
desde cero, para poder repetirlo en futuros proyectos.

---

## Paso 1 — Navegar a la carpeta del proyecto
cd "/Users/stefano/Desktop/Proyecto E2E Data pipeline"

Qué hace: "cd" significa "change directory". Te mueve a esa carpeta
en la terminal. Las comillas son necesarias cuando el path tiene espacios.

---

## Paso 2 — Inicializar Git
git init

Qué hace: Convierte la carpeta en un repositorio Git. Crea una carpeta
oculta .git que trackea todos los cambios de tus archivos desde ese momento.
Solo se hace una vez por proyecto.

---

## Paso 3 — Conectar con GitHub
git remote add origin https://github.com/Stefano-Yibirin/data-consultancy-pipeline.git

Qué hace: Le dice a Git que el repositorio remoto (en la nube) está en
esa URL de GitHub. "origin" es simplemente el nombre que le damos
a ese remote — es el estándar, siempre se llama así.

---

## Paso 4 — Crear .gitignore
echo "*.json
*.csv
.DS_Store
__pycache__/
.ipynb_checkpoints/" > .gitignore

Qué hace: Crea un archivo .gitignore que le dice a Git qué archivos
NUNCA subir a GitHub. En este caso:
- *.json → las credenciales de GCP (seguridad crítica)
- *.csv → los archivos de datos (muy pesados)
- .DS_Store → archivo oculto que Mac crea automáticamente
- __pycache__/ → archivos temporales de Python
- .ipynb_checkpoints/ → archivos temporales de Jupyter

---

## Paso 5 — Crear estructura de carpetas
mkdir -p ingestion modeling analytics orchestration docs

Qué hace: "mkdir" crea carpetas. El flag "-p" permite crear varias
a la vez. Así organizamos el código por capa del pipeline.

---

## Paso 6 — Mover el notebook a ingestion
mv *.ipynb ingestion/

Qué hace: "mv" mueve archivos. El asterisco * es un wildcard que
significa "cualquier archivo que termine en .ipynb". Lo mueve
a la carpeta ingestion/.

---

## Flujo normal para futuros proyectos
Cuando quieras guardar cambios y subirlos a GitHub:

1. En GitHub Desktop: ver qué archivos cambiaron
2. Escribir un mensaje describiendo el cambio (ej: "Agrego vista de rentabilidad")
3. Clic en Commit
4. Clic en Push

O desde la terminal:
git add .
git commit -m "descripción del cambio"
git push origin main

---

## Comandos útiles de terminal para el día a día
ls          → listar archivos en la carpeta actual
cd ..       → subir un nivel (ir a la carpeta padre)
pwd         → mostrar en qué carpeta estás
Ctrl + C    → cancelar un comando que está corriendo
clear       → limpiar la pantalla de la terminal