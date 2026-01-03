#!/bin/sh

VERSION="20260103-v1";

# Tag com versão específica
docker tag telegram-wrapper:latest tmsoftbrasil/telegram-wrapper:$VERSION;

# Tag como latest (sempre aponta para a versão mais recente)
docker tag telegram-wrapper:latest tmsoftbrasil/telegram-wrapper:latest;

# Enviar versão específica
docker push tmsoftbrasil/telegram-wrapper:$VERSION;

# Enviar latest
docker push tmsoftbrasil/telegram-wrapper:latest;


exit 0;

