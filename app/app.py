from flask import Flask, request, jsonify, send_file
from pyrogram import Client
from pyrogram.errors import FloodWait
from functools import wraps
import time
import os

app = Flask(__name__)

# Variáveis de ambiente
API_ID = int(os.getenv('API_ID'))
API_HASH = os.getenv('API_HASH')
PHONE_NUMBER = os.getenv('PHONE_NUMBER')
API_KEY = os.getenv('API_KEY')

def require_api_key(f):
    """Decorator para validar o Bearer Token"""
    @wraps(f)
    def decorated_function(*args, **kwargs):
        # Obter o header Authorization
        auth_header = request.headers.get('Authorization')
        
        # Verificar se o header existe
        if not auth_header:
            return jsonify({
                'success': False,
                'error': 'Authorization header is missing'
            }), 401
        
        # Verificar se está no formato Bearer
        parts = auth_header.split()
        if len(parts) != 2 or parts[0].lower() != 'bearer':
            return jsonify({
                'success': False,
                'error': 'Invalid Authorization header format. Use: Bearer <token>'
            }), 401
        
        token = parts[1]
        
        # Verificar se o token confere com a API_KEY
        if token != API_KEY:
            return jsonify({
                'success': False,
                'error': 'Invalid API key'
            }), 401
        
        return f(*args, **kwargs)
    
    return decorated_function

def send_message(to_username, message, retries=0):
    try:
        with Client("my_account", API_ID, API_HASH, phone_number=PHONE_NUMBER, workdir="/data") as client:
            client.send_message(to_username, message)
            return True
    except FloodWait as e:
        if retries < 3:
            time.sleep(e.value)
            return send_message(to_username, message, retries + 1)
        return False
    except Exception as e:
        print(f"Error: {str(e)}")
        return False

@app.route('/', methods=['GET'])
def index():
    """Serve a página inicial HTML"""
    try:
        return send_file('/app/index.html')
    except Exception as e:
        return jsonify({'error': f'Arquivo não encontrado: {str(e)}'}), 404

@app.route('/telegram.png', methods=['GET'])
def telegram_image():
    """Serve a imagem do Telegram"""
    try:
        return send_file('/app/telegram.png', mimetype='image/png')
    except Exception as e:
        return jsonify({'error': f'Imagem não encontrada: {str(e)}'}), 404

@app.route('/send', methods=['POST'])
@require_api_key  # Proteção com Bearer Token
def send():
    data = request.json
    
    # Validar se 'to' foi fornecido
    if not data or 'to' not in data:
        return jsonify({
            'success': False,
            'error': 'Field "to" missed'
        }), 400

    # Validar se 'message' foi fornecido
    if not data or 'message' not in data:
        return jsonify({
            'success': False,
            'error': 'Field "message" missed'
        }), 400
    
    to = data.get('to')
    message = data.get('message')

    # Validar se to não está vazio
    # - destinatario
    if not to or not to.strip():
        return jsonify({
            'success': False,
            'error': 'Field "to" empty'
        }), 400
    # - mensagem
    if not message or not message.strip():
        return jsonify({
            'success': False,
            'error': 'Field "message" empty'
        }), 400
    
    # Destinarario com "@" no primeiro caracter
    if not to.startswith('@'):
        to = f'@{to}'
    
    # Acionar envio
    success = send_message(to, message)
    
    # Retorno da API
    return jsonify({
        'success': success,
        'to': to,
        'message': 'sent' if success else 'failed'
    }), 200 if success else 500


@app.route('/health', methods=['GET'])
def health():
    """Health check - sem autenticação para facilitar monitoramento"""
    return jsonify({'status': 'ok'}), 200


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)

