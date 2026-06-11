# Utiliza a imagem oficial do Nginx baseada em Alpine (super leve, cerca de 23MB)
FROM nginx:alpine

# Remove os arquivos padrão do Nginx para evitar conflitos
RUN rm -rf /usr/share/nginx/html/*

# Copia o seu arquivo HTML para o diretório que o Nginx usa para servir a página
# (Mude "index.html" caso o seu arquivo tenha outro nome)
COPY index.html /usr/share/nginx/html/index.html

# Expõe a porta 80 para o tráfego web
EXPOSE 80

# Inicializa o Nginx em primeiro plano para o Docker monitorar o processo corretamente
CMD ["nginx", "-g", "daemon off;"]