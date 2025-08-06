# backupManager

`backupManager` es una herramienta de línea de comandos desarrollada en **Bash**, diseñada para gestionar copias de seguridad locales de archivos y directorios de manera eficiente. Permite generar archivos comprimidos en formato `.tar.gz`, listarlos y eliminarlos desde una terminal, facilitando así la organización y conservación de datos en sistemas Unix.

---

## Características principales

- Generación de copias de seguridad comprimidas de archivos o carpetas.
- Listado de copias de seguridad existentes en una ruta especificada.
- Eliminación segura de copias de seguridad válidas.
- Opción para definir un destino personalizado donde guardar los respaldos.
- Interfaz en terminal con mensajes organizados y resaltados con colores ANSI.
- Validaciones básicas para asegurar rutas válidas y extensiones correctas.

---

## Requisitos

- Bash 4.0 o superior
- Utilidades `tar` y `gzip` instaladas

---

## Instalación

Clona el repositorio y da permisos de ejecución:

```bash
git clone https://github.com/Gabriel-GR14/backupmanager.git
chmod +x backupmanager.sh
./backupmanager.sh
```

---

## Uso

```bash
./backupmanager.sh [opción]
```

### Opciones disponibles:

| Opción | Descripción                                 |
| ------ | ------------------------------------------- |
| `-a`   | Crear una nueva copia de seguridad          |
| `-l`   | Listar copias de seguridad de un directorio |
| `-r`   | Eliminar una copia de seguridad existente   |
| `-h`   | Mostrar panel de ayuda                      |

---

## Ejemplos de uso

### Crear una copia de seguridad

```bash
./backupmanager.sh -a
```

1. Solicita la ruta del archivo o carpeta a respaldar.
2. Genera un archivo `.tar.gz` con nombre `backup_FECHA.tar.gz`.
3. Permite especificar una ruta de destino personalizada para guardar la copia de seguridad (creando el directorio si no existe) o, en su defecto, almacenarla en el directorio actual.


![Agregar copia de seguridad](img/agregarcopia.png)


### Listar copias de seguridad

```bash
./backupmanager.sh -l
```

1. Solicita la ruta del directorio donde se encuentran los respaldos.
2. Muestra los archivos `.tar.gz` disponibles en dicha ubicación.


![Listar copias de seguridad](img/listarcopias.png)


### Eliminar una copia de seguridad

```bash
./backupmanager.sh -r
```

1. Solicita la ruta del archivo `.tar.gz` a eliminar.
2. Requiere confirmación del usuario.
3. Elimina el archivo si cumple con los criterios esperados.


![Eliminar copia de seguridad](img/eliminarcopia.png)


## Formato de los backups

Las copias de seguridad se almacenan como archivos `.tar.gz`, cuyo nombre incluye la fecha y hora del respaldo:

```
backup_YYYY-MM-DD_HH-MM-SS.tar.gz
```

Esta convención permite mantener los respaldos organizados cronológicamente.

---

## Nota Final

Esta herramienta busca facilitar la gestión básica de copias de seguridad locales de forma práctica y accesible desde la terminal.
