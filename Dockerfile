# Image de production servie par Nethercore : le contenu de docs/ derrière nginx officiel.
# Une fusion sur main est déployée automatiquement par la VPS (nethercore-autodeploy) ;
# Dependabot propose chaque semaine la nouvelle image nginx, déployée de la même façon.
FROM nginx:1.31.11-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8
RUN apk upgrade --no-cache
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY docs/ /usr/share/nginx/html/
