# language: pt

@desafio
Funcionalidade: Depósito no Banco QA
    Como usuário da plataforma
    Desejo realizar um depósito
    Para adicionar saldo à minha conta

   Cenário: Depósito com sucesso pela tela
        Dado que acesso a plataforma
        E faço login com o meu usuário do arquivo .env
        Quando abro a página do banco QA
        E deposito 100 
        Então vejo a mensagem "Saldo adicionado com sucesso."