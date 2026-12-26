# Desafio Técnico - Academia Playwright + Cucumber

Desafio de Automação de testes da seção Banco QA na plataforma [Testa aí QA](https://projeto-front-automacao.vercel.app/), utilizando Playwright-bdd (Cucumber/Gherkin em português) e Page Object Model.

# Cenários automatizados (@desafio)

- Depósito pela tela (features/banco-qa.feature): Realiza login com o usuário do .env, acessa o módulo Banco QA via Page Object(pages/BancoQaPage.js), deposita 100 e valida a mensagem "Saldo adicionado com sucesso.".

- Depósito pela API (features/banco-qa-api.feature): Realiza login pela API (api/UsuariosApi.js), guarda o accesToken, realiza o depósito de 100 em POST /api/banking/deposits (api/ContaApi.js) com cabeçalho `Authorization: Bearer <token>` e valida o status 201 e a mensagem "saldo adicionado com sucesso".

## Configurar o .env

- Antes de iniciar as operações de teste, copie o .env.example para o arquivo .env usando um login já criado manualmente no site.
```env
USUARIO_EMAIL=seu.email@teste.com
USUARIO_SENHA=sua_senha
```

## Como rodar

- Precisará do NOde.js 20.12+;
    - npm install;
    - npx playwright install chromium
    - npm test -- --grep "@desafio" (opcional: npm run test:headed -- --grep "@desafio")
    - npm run report
- Atenção no limite de 8 logins seguidos permitido pelo site (aguardar 1 minuto se atingir)

