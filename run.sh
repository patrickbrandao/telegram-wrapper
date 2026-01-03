#!/bin/sh

# Nome de DNS
    NAME="tw-app";
    FQDN="tw-app.$(hostname -f)";
    LOCAL="$NAME.intranet.br";
    TZ="America/Sao_Paulo";
    DATADIR="/storage/$NAME";

    # Imagem construida localmente
    IMAGE="telegram-wrapper";

# Variaveis de ambiente
    # Controle de acesso ao Wrapper
    API_KEY="ak_telegram777";

    # Telegram API Credentials
    API_ID="your_api_id_here";
    API_HASH="your_api_hash_here";
    PHONE_NUMBER="your_phone_number_here";

    # Puxar de arquivo local, se presente
    [ -f /etc/telegram-api-key      ] && API_KEY=$(head -1 /etc/telegram-api-key);
    [ -f /etc/telegram-app-id       ] && API_ID=$(head -1 /etc/telegram-app-id);
    [ -f /etc/telegram-app-hash     ] && API_HASH=$(head -1 /etc/telegram-app-hash);
    [ -f /etc/telegram-phone-number ] && PHONE_NUMBER=$(head -1 /etc/telegram-phone-number);

# Pasta do volume
    mkdir -p "$DATADIR";

# Renovar/rodar:
    docker rm -f $NAME 2>/dev/null;
    docker run \
        -d --restart=always \
        --name $NAME -h $LOCAL \
        --network network_public \
        \
        --tmpfs /run:rw,noexec,nosuid,size=1m \
        --cpus="1.0" --memory=512m --memory-swap=512m \
        \
        -e TZ=$TZ \
        \
        -e "API_KEY=$API_KEY" \
        -e "API_ID=$API_ID" \
        -e "API_HASH=$API_HASH" \
        -e "PHONE_NUMBER=$PHONE_NUMBER" \
        \
        -v $DATADIR:/data \
        \
        -p 32080:80 \
        \
        --label "traefik.enable=true" \
        --label "traefik.enable=true" \
        --label "traefik.http.routers.$NAME.rule=Host(\`$FQDN\`)" \
        --label "traefik.http.routers.$NAME.entrypoints=web,websecure" \
        --label "traefik.http.routers.$NAME.tls=true" \
        --label "traefik.http.routers.$NAME.tls.certresolver=letsencrypt" \
        --label "traefik.http.services.$NAME.loadbalancer.server.port=5000" \
        \
        $IMAGE;


exit 0;





