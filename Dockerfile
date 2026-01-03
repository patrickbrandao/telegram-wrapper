#========================================================================
#
# Container para Integracao com APP Telegram (bot e conta oficial)
# - Alpine
# - Python (Gunicorn e Flask) 
#
#========================================================================

FROM python:3.11-slim

# Variaveis de ambiente padrao
ENV \
    MAINTAINER="Patrick Brandao <patrickbrandao@gmail.com>" \
    TERM=xterm \
    SHELL=/bin/ash \
    TZ=America/Sao_Paulo \
    PS1='\u@\h:\w\$ ' \
    LANG=en_US.UTF-8 \
    LANGUAGE=en_US.UTF-8 \
    TMPDIR=/run/tmp

# Identifica bibliotecas necessárias
RUN ( \
    \
    apt-get -y update  || exit 11; \
    apt-get -y upgrade || exit 12; \
    apt-get -y dist-upgrade || exit 13; \
    \
    apt-get -y install \
        bash grep sed mawk ca-certificates \
        curl wget jq procps sqlite3 \
        lighttpd || exit 21; \
    \
    mkdir /app; \
    \
    pip install --upgrade pip; \
	python -m pip install --break-system-packages flask==3.0.0      || exit 41; \
	python -m pip install --break-system-packages pyrogram==2.0.106 || exit 42; \
	python -m pip install --break-system-packages tgcrypto==1.2.5   || exit 43; \
	python -m pip install --break-system-packages gunicorn==21.2.0  || exit 44; \
	\
)

# Copiar arquivos e scripts do minisite
COPY    app/    /app/

# Ajustes finais
RUN (\
    chmod +x /app/*.sh /app/*.py; \
)

VOLUME  /data
WORKDIR /app

EXPOSE 5000

ENTRYPOINT ["/app/entrypoint.sh"]
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "--workers", "1", "--timeout", "120", "app:app"]

