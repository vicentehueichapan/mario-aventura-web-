# PASO 2.1: Usar una imagen base ligera con nginx (servidor web)
FROM nginx:alpine
# PASO 2.2: Copiar nuestra configuración personalizada de nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf
# PASO 2.3: Copiar los archivos del juego al directorio que sirve nginx
COPY src/ /usr/share/nginx/html/
# PASO 2.4: Exponer el puerto 80 (puerto estándar HTTP)
EXPOSE 80
# PASO 2.5: Iniciar nginx cuando el contenedor arranque
CMD ["nginx", "-g", "daemon off;"]