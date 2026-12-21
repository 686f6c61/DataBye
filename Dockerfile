# DataBye landing: static site + wizard demo (nginx unprivileged alpine)
# Coolify: build_pack=dockerfile, git_branch=landing, base_directory=/
FROM nginxinc/nginx-unprivileged:alpine
COPY --chown=nginx:nginx index.html styles.css favicon.svg favicon.png wizard.html llms.txt /usr/share/nginx/html/
COPY --chown=nginx:nginx nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1:8080/ || exit 1
CMD ["nginx", "-g", "daemon off;"]
