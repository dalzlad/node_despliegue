# 1. Imagen base: ya trae Node.js instalado
FROM node:20-alpine

# 2. Carpeta de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiar primero package.json (mejora la velocidad de build)
COPY package*.json ./

# 4. Instalar las dependencias dentro del contenedor
RUN npm install

# 5. Copiar el resto del código del proyecto
COPY . .

# 6. Puerto en el que la app escucha dentro del contenedor
EXPOSE 3000

# 7. Comando que se ejecuta al iniciar el contenedor
CMD ["npm", "start"]