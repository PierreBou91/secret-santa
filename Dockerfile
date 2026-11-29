# Static site served by nginx. Only the files the page loads are copied:
# credentials.txt, config.yaml and the generator script stay out of the image.
FROM nginx:1.27-alpine
COPY index.html app.js styles.css /usr/share/nginx/html/
COPY res/ /usr/share/nginx/html/res/
COPY data/assignments.json /usr/share/nginx/html/data/assignments.json
EXPOSE 80
