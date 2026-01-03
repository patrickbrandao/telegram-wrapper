
# Guia de desenvolvimento


## Rodar container Alpine para teste de construcao do container

```bash
    docker rm -f telegram-dev;
    docker run \
        -d --restart=always \
        --name telegram-dev -h telegram-dev.intranet.br \
        \
        -e TERM=xterm \
        -e SHELL=/bin/bash \
        -e TZ=America/Sao_Paulo \
        -e PS1='\u@\h:\w\$ ' \
        -e LANG=en_US.UTF-8 \
        -e LANGUAGE=en_US.UTF-8 \
        \
        -p 33080:80 \
        \
        --label "traefik.enable=true" \
        --label "traefik.enable=true" \
        --label "traefik.http.routers.telegram-dev.rule=Host(\`tw-app.$(hostname -f)\`)" \
        --label "traefik.http.routers.telegram-dev.entrypoints=web,websecure" \
        --label "traefik.http.routers.telegram-dev.tls=true" \
        --label "traefik.http.routers.telegram-dev.tls.certresolver=letsencrypt" \
        --label "traefik.http.services.telegram-dev.loadbalancer.server.port=80" \
        \
        python:3.11-slim tail -f /dev/null;

    # Entrar no container
    docker exec -it --user root telegram-dev bash;

    # gunicorn --bind 0.0.0.0:5000 --workers 1 --timeout 120 app:app


```

