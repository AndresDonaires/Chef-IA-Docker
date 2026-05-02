# Documentación Técnica: Proyecto Chef IA

1. Descripción General

Chef IA es una aplicación web basada en Flask que utiliza modelos de Machine Learning para generar recomendaciones gastronómicas personalizadas. El sistema ha sido diseñado bajo una arquitectura de contenedores utilizando Docker, garantizando que el entorno sea portable, escalable y libre de dependencias externas.

2. Arquitectura del Sistema

El proyecto se basa en un ecosistema de micro-servicio único que contiene:

Backend: Flask (Python 3.9).
ML Engine: Scikit-learn (Modelos persistidos en formato .pkl).
Data Source: Base de datos local en formato Excel (.xlsx).
Frontend: Plantillas dinámicas con Jinja2, CSS3 y JavaScript.

3. Guía de Ejecución (Paso a Paso)

Requisitos Previos:
Tener instalado Docker Desktop.
Tener el archivo comprimido del proyecto.

Pasos para el Despliegue
Descompresión: Extraer el contenido del archivo ZIP en una carpeta local.

Terminal: Abrir una terminal o consola de comandos (CMD, PowerShell o Terminal de VSCode) dentro de la carpeta raíz del proyecto.

Construcción e Inicio: Ejecutar el siguiente comando para construir la imagen y levantar el contenedor:

docker compose up --build

Acceso: Una vez que la terminal indique que el servidor está corriendo, abrir el navegador y dirigirse a:
http://localhost:5000

4. Documentación de Endpoints (API)

- - - - -
GET    /          Carga la interfaz de usuario principal del sistema.
POST   /predict   Recibe los parámetros del usuario, procesa los archivos .pkl y devuelve la recomendación de la IA.
- - - - -

5. Especificaciones de Docker (Cumplimiento de Lineamientos)

Optimización de Tamaño
Se utilizó la imagen base python:3.9-slim (o 3.9 según estabilidad) junto con estrategias de limpieza de caché en la instalación de dependencias (--no-cache-dir) para asegurar un tamaño mínimo de imagen.

Autonomía (Sin dependencias externas)
El contenedor incluye internamente:

modelo_chef.pkl: Modelo de entrenamiento.
scaler_chef.pkl: Escalador de datos.
features_chef.pkl: Lista de características del modelo.
Database_ChefIA.xlsx: Dataset completo.

El sistema funciona al 100% sin necesidad de conexión a internet o APIs de terceros.