# Image de production servie par Nethercore : le contenu de docs/ derrière nginx officiel.
# Une fusion sur main est déployée automatiquement par la VPS (nethercore-autodeploy) ;
# Dependabot propose chaque semaine la nouvelle image nginx, déployée de la même façon.
FROM nginx:1.31.10-alpine@sha256:7fc0fb4af7bf006aeb31aea88069976060f8f0a0a86b667126742cc17f4e31ae
RUN apk upgrade --no-cache
COPY deploy/nginx.conf /etc/nginx/conf.d/default.conf
COPY docs/ /usr/share/nginx/html/
