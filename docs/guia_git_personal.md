# Guía Personal — Git y Terminal

## Contexto
Esta guía explica los comandos y pasos que usé para configurar este
repositorio desde cero, para poder repetirlo en futuros proyectos.

---

## IMPORTANTE — Guardar archivos antes de commitear
Git solo reconoce los cambios que están guardados en disco.
Si tienes un archivo abierto en VS Code con cambios sin guardar
(verás un punto • en la pestaña del archivo), Git NO lo va a ver.

Siempre antes de hacer commit:
- Cmd + S para guardar el archivo activo
- Cmd + Option + S para guardar todos los archivos abiertos a la vez
- O activar auto-save: File → Auto Save

---

## Paso 1 — Navegar a la carpeta del proyecto
cd "/Users/stefano/Desktop/Proyecto E2E Data pipeline"

Qué hace: "cd" significa "change directory". Te mueve a esa carpeta
en la terminal. Las comillas son necesarias cuando el path tiene espacios.

---

## Paso 2 — Inicializar Git
git init

Qué hace: Convierte la carpeta en un repositorio Git. Crea una carpeta
oculta .git que trackea todos los cambios desde ese momento.
Solo se hace una vez por proyecto.

---

## Paso 3 — Conectar con GitHub
git remote add origin https://github.com/Stefano-Yibirin/data-consultancy-pipeline.git

Qué hace: Le dice a Git que el repositorio remoto está en esa URL.
"origin" es el nombre estándar que se le da al remote. Solo se hace una vez.

---

## Paso 4 — Crear .gitignore
echo "*.json
*.csv
.DS_Store
__pycache__/
.ipynb_checkpoints/" > .gitignore

Qué hace: Crea un archivo que le dice a Git qué archivos NUNCA subir:
- *.json → credenciales de GCP (seguridad crítica)
- *.csv → archivos de datos (muy pesados)
- .DS_Store → archivo oculto que Mac crea automáticamente
- __pycache__/ → archivos temporales de Python
- .ipynb_checkpoints/ → archivos temporales de Jupyter

---

## Paso 5 — Crear estructura de carpetas
mkdir -p ingestion modeling analytics orchestration docs

Qué hace: "mkdir" crea carpetas. El flag "-p" permite crear varias
a la vez. Organiza el código por capa del pipeline.

---

## Paso 6 — Mover el notebook a ingestion
mv *.ipynb ingestion/

Qué hace: "mv" mueve archivos. El asterisco * es un wildcard que
significa "cualquier archivo que termine en .ipynb".

---

## Paso 7 — Agregar repo existente a GitHub Desktop
Si ya tienes una carpeta con git init y quieres verla en GitHub Desktop:

1. Abre GitHub Desktop
2. File → Add Local Repository
3. Selecciona la carpeta del proyecto
4. Clic en Add Repository
5. Verás todos los archivos pendientes en el panel izquierdo

Nota: si la carpeta no tiene git init hecho, GitHub Desktop te
preguntará si quieres inicializarlo — puedes decir que sí.

---

## Flujo normal para guardar y subir cambios
Cada vez que termines de trabajar y quieras guardar en GitHub:

Desde GitHub Desktop:
1. Guarda todos los archivos en VS Code (Cmd + Option + S)
2. Abre GitHub Desktop — verás los archivos modificados en el panel izquierdo
3. Escribe un mensaje en el campo Summary describiendo el cambio
   Ejemplo: "Agrego vista de rentabilidad clientes"
4. Clic en Commit to main
5. Clic en Push origin arriba a la derecha

Desde la terminal:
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