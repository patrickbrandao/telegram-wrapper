#!/bin/sh

# Variaveis
    # URL do wrapper e senha da API
    WRAPPER_URL="tw-app.$(hostname -f)";
    API_KEY=$(head -1 /etc/telegram-api-key);
    
    # Destinatario e mensagem
    TO="@mr_meeseeks01_bot";
    MESSAGE="Ola Mr.Meeseeks01, vamos dominar o mundo?";


# Testar remotamente:
    curl \
        -X POST https://$WRAPPER_URL/send \
        -H "Authorization: Bearer $API_KEY" \
        -H "Content-Type: application/json" \
        -d "{\"to\": \"$TO\", \"message\": \"$MESSAGE\"}";

