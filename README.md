# Trabajo Práctico 1: Índices y Optimización - BDA

Este repositorio contiene la infraestructura y scripts necesarios para el desarrollo del TP1 de la materia **Base de Datos Avanzadas**. El objetivo es analizar el comportamiento de una base de datos PostgreSQL y la optimización mediante índices.

## 🚀 Tecnologías Utilizadas

- **Motor de DB:** PostgreSQL 17 (Alpine)
- **Contenerización:** Docker & Docker Compose
- **Lenguaje:** SQL (PostgreSQL Dialect)

## 📁 Estructura del Proyecto

- `scripts/`: Contiene los archivos SQL de inicialización.
  - `01_tablas.sql`: Definición de la estructura de tablas (DDL).
  - `02_generador_datos.sql`: Lógica para la inserción masiva de datos (DML).
- `data/`: Directorio local donde se persiste la información de la base de datos (ignorado por Git).
- `docker-compose.yml`: Orquestación del contenedor de la base de datos.

## 🛠️ Despliegue del Entorno

Para levantar el proyecto por primera vez, debes de tener instalado **Docker** y **Docker Compose**.

1. **Levantar el contenedor:**
   ```bash
   docker compose up -d
   ```

2. **Verificar el estado:**
   ```bash
   docker compose ps
   ```

3. **Conexión a la base de datos:**
   - **Host:** `localhost`
   - **Puerto:** `5435`
   - **Usuario:** `admin`
   - **Password:** `admin1234`
   - **Database:** `tp_index`

## 📝 Notas de Inicialización

Al ejecutar `docker compose up`, los archivos dentro de la carpeta `./scripts` se ejecutan automáticamente en orden alfabético. 

### ⏳ Carga de Datos Masivos
Debido a que el script `02_generador_datos.sql` genera **1.000.000 de productos** y **5.000.000 de registros de stock**, la primera inicialización puede tardar varios minutos dependiendo de tu hardware.

Puedes monitorear el progreso de la inserción en tiempo real con:
```bash
docker compose logs -f
```
No se debe interrumpir el proceso hasta que se muestre  el mensaje: `database system is ready to accept connections`.

### 🖥️ Acceso por Terminal (CLI)
Si prefieres interactuar con la base de datos directamente desde la terminal sin instalar clientes locales, usa el siguiente comando:
```bash
docker exec -it postgres_db_tp psql -U admin -d tp_index
```

### 🧹 Reinicio Limpio
Si se realizan cambios en los scripts de inicialización y se tienen ejecutar desde cero:
```bash
docker compose down -v
sudo rm -rf data/
docker compose up -d
```


---
*UTN-FRSR- BDA*
