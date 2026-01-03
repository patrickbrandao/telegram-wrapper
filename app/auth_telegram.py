#!/usr/bin/env python3
import sys
import os
import asyncio
from pyrogram import Client

async def authenticate_with_code(phone_code):
    try:
        client = Client(
            'my_account',
            int(os.getenv('API_ID')),
            os.getenv('API_HASH'),
            phone_number=os.getenv('PHONE_NUMBER'),
            workdir='/data'
        )
        await client.start()
        print('✅ Autenticação realizada com sucesso!')
        await client.stop()
        return True
    except Exception as e:
        print(f'❌ Erro na autenticação: {str(e)}')
        return False

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Uso: python auth_telegram.py <code_here>")
        sys.exit(1)
    
    code = sys.argv[1]
    # Definir o código de verificação como variável de ambiente
    os.environ['PHONE_CODE'] = code
    
    # Executar a autenticação
    asyncio.run(authenticate_with_code(code))
