FROM docker.io/library/nginx:alpine

# Copia o site para a pasta pública do Nginx
COPY index.html /usr/share/nginx/html/index.html

# O Nginx atende na porta 80 dentro do container
EXPOSE 80
