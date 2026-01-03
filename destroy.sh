#!/bin/sh

# Remover containers
    docker ps -a | egrep telegram-wrapper | sort -R | awk '{print $1}' | \
	    while read did; do docker stop $did  2>/dev/null; docker rm $did  2>/dev/null; done

# Remover imagens
    docker rmi telegram-wrapper 2>/dev/null;
    docker rmi -f telegram-wrapper 2>/dev/null;

# Limpar geral
#   docker system prune -f


exit 0;

