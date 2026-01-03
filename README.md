
# Container de Wrapper para conta no Telegram API

APP (container) para envio de mensagens via Telegram usando Pyrogram em conta oficial (não é para BOT).

O container atua como Wrapper para manter a conta do Telegram ativo junto ao servidor do Telegram e rodando dentro de um container para que você possa automatizar as conversas e interações do Telegram via API como se estiver no smartphone ou web.telegram.


## Funcionalidades

- Envio de mensagens para bots e contatos do Telegram;
- Autenticação automática com sessão persistente;
- API REST simples;
- Containerizado com Docker;
- Pronto para deploy em produção.


## Ativação da sessão

Voce precisará:
1. Obter as credenciais da sua conta no site do Telegram entrando no site do Telegram e obter API_ID e API_HASH (nesessarios para rodar o container);
2. Rodar o container;
3. Receber o codigo para validar o acesso do container;
4. Inseriro o codigo dentro do container e aguardar o segundo codigo para confirmar a conta.


### Obtendo API_ID e API_HASH

Obter as credenciais necessarias para rodar o container:
1. Acesse https://my.telegram.org
2. Faça login com seu número de telefone (confirme o codigo)
3. No menu inicial, vá em "API development tools"
4. Crie uma nova aplicação
5. Copie o API ID e API Hash

As variaveis de ambiente API_ID e API_HASH devem ser declaradas com os valores obtidos no painel do Telegram.


### Rodando o container

Rode o container com as definicoes de API_ID e API_HASH como variaveis de ambiente.

Defina a variavel API_KEY para controlar o acesso à API do Wrapper (senao vao vandalizar seu wrapper).

Exemplo no arquivo ***run.sh***

Assim que o container rodar, o telegram vai enviar no APP (do seu Smartphone ou Telegram Web) o codigo inicial.

Esse codigo deve ser inserido na linha de comando dentro do container.
```bash
docker exec -it tw-app bash -c "python3 /app/auth_telegram.py CODIGO_INICIAL_AQUI"
```

O comando acima vai esperar o segundo codigo na linha de comando, o codigo será enviado no seu Smartphone/Telegram Web.

Ele tambem vai pedir codigo no seu email ou a senha da conta.

Apos confirmar tudo seu container será um wrapper da sua conta no telegram.


## Testar a API

Usando CURL:
```bash

curl -X POST http://localhost:5000/send \
  -H "Content-Type: application/json" \
  -d '{"to": "@SEUBOTAQUI_bot", "message": "Teste"}'

```

### Health Check

```bash
GET http://localhost:5000/health
```

### Enviar Mensagem

```bash
POST http://localhost:5000/send
Content-Type: application/json

{
  "to": "@SEUBOTAQUI_bot",
  "message": "Sua mensagem aqui"
}
```


