# 🔐 Authentication API

Uma API REST para autenticação de usuários feita com **Ruby on Rails** e **JWT**. Este é meu primeiro projeto completo de backend! 

## 📋 Sobre o Projeto

Criei essa aplicação para aprender como funciona autenticação, autorização e segurança em APIs. Durante o desenvolvimento, estudei sobre senhas hasheadas, tokens JWT e validação de dados.

### ✨ O que a API faz

- 📝 **Registrar Usuários** - Com validação de email e senha
- 🔑 **Login** - Retorna um token JWT para autenticação
- 👥 **Listar Usuários** - Endpoint protegido (precisa do token)
- 🔒 **Senhas Seguras** - Usando bcrypt
- 🛡️ **Autorização** - Middleware para proteger rotas

---

## 🚀 Como Usar

### Requisitos

- Ruby 3.1.7+
- Rails 8.1.2+
- Git

### Instalação

```bash
git clone https://github.com/Er1kAndrade/authentication_api
cd authentication_api

bundle install
rails db:create
rails db:migrate

rails server
```

Pronto! A API estará em `http://localhost:3000`

---

## 📚 Documentação da API

### Endpoints Disponíveis

#### 1️⃣ Registrar Novo Usuário
```http
POST /register
Content-Type: application/json

{
  "user": {
    "name": "João Silva",
    "email": "joao@example.com",
    "password": "senha@segura123"
  }
}
```

**Resposta (201 Created):**
```json
{
  "message": "User registered successfully"
}
```

**Erros:**
- `422` - Email já existe ou dados inválidos
- `400` - Senha deve ter mínimo 6 caracteres

---

#### 2️⃣ Login de Usuário
```http
POST /login
Content-Type: application/json

{
  "email": "joao@example.com",
  "password": "senha@segura123"
}
```

**Resposta (200 OK):**
```json
{
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoxLCJleHAiOjE3MTU5MDU2MzF9.6_QBxZ..."
}
```

**Erros:**
- `401` - Email ou senha inválidos

---

#### 3️⃣ Listar Todos os Usuários (Protegido)
```http
GET /getallusers
Authorization: Bearer <seu-token-jwt>
```

**Resposta (200 OK):**
```json
[
  {
    "id": 1,
    "name": "João Silva",
    "email": "joao@example.com",
    "created_at": "2026-03-16T10:30:00Z"
  }
]
```

**Erros:**
- `401` - Token ausente ou inválido
- `403` - Acesso não autorizado

---

## 🏗️ Como Funciona

A API tem 3 arquivos principais:

**app/models/user.rb** - Model do usuário
- Validação de email (único) e senha (mínimo 6 caracteres)
- Usa `has_secure_password` com bcrypt

**app/controllers/auth_controller.rb** - Controlador de autenticação
- `POST /register` - Cria novo usuário
- `POST /login` - Faz login e retorna token
- Usa `skip_before_action` para deixar essas rotas públicas

**app/services/json_web_token.rb** - Serviço de tokens
- Codifica dados do usuário em token JWT
- Tokens expiram em 24 horas
- Decodifica e valida tokens nas requisições protegidas

---

## 🔒 Segurança

O que implementei:

✅ Senhas hasheadas com bcrypt  
✅ Tokens JWT com expiração  
✅ Email único por usuário  
✅ Validação de dados no model  
✅ Middleware para proteger rotas  

O que quero adicionar no futuro:

- [ ] Rate limiting (evitar brute force)
- [ ] Refresh tokens 
- [ ] Testes automatizados
- [ ] Two-factor authentication

---

## 🧪 Testando

### Com cURL

```bash
# Registrar
curl -X POST http://localhost:3000/register \
  -H "Content-Type: application/json" \
  -d '{"user":{"name":"João","email":"joao@test.com","password":"123456"}}'

# Login
curl -X POST http://localhost:3000/login \
  -H "Content-Type: application/json" \
  -d '{"email":"joao@test.com","password":"123456"}'

# Listar usuários (com token)
curl -X GET http://localhost:3000/getallusers \
  -H "Authorization: Bearer SEU_TOKEN_AQUI"
```

Ou use o Postman para testar mais fácil!

---

## 📦 Dependências

As principais gems que usei:

- `rails` - Framework web
- `bcrypt` - Segurança de senhas
- `jwt` - Tokens JWT
- `sqlite3` - Banco de dados

Para ver todas, veja o [Gemfile](Gemfile)

---

## 🌐 CORS (Cross-Origin)

A API está configurada para aceitar requisições de origens autorizadas. Para modificar, edite:

```ruby
# config/initializers/cors.rb
```

---

## 🗄️ Banco de Dados

Tabela de usuários:

```
id               → Chave primária
name             → Nome do usuário
email            → Email (único)
password_digest  → Senha hasheada (bcrypt)
created_at       → Data de criação
updated_at       → Última atualização
```

---

## 🎓 O que Aprendi

Desenvolvendo esse projeto, aprendi sobre:

- Como funciona JWT e autenticação
- Boas práticas com senhas (bcrypt)
- Middleware no Rails
- Validação de dados nos models
- HTTP status codes corretos
- Active Record e bancos de dados
- Estrutura MVC do Rails

---

## 📝 Licença

MIT

---

**Feito com ☕ e muita leitura de documentação! 🚀**
