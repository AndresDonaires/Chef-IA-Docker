# Usamos una imagen que ya incluye herramientas de compilación
FROM python:3.9

# Evitar basura de Python
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

WORKDIR /app

# Actualizamos pip directamente 
RUN pip install --no-cache-dir --upgrade pip

# Copiamos e instalamos dependencias
# USA EL REQUIREMENTS LIMPIO
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos el resto del proyecto
COPY . .

EXPOSE 5000

CMD ["python", "app.py"]