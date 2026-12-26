# language: pt
@desafio
Funcionalidade: Depósito no Banco QA pela API
    Como QA
    Quero testar o depósito no Banco QA pela API
    Para validar o saldo sem abrir o navegador

    Cenário: Depósito efetuado com sucesso pela API
        Dado que faço o login pela API com o usuário do env
        Quando deposito 100 pela API
        Então a API responde com o status 201
        E a resposta traz a mensagem "Saldo adicionado com sucesso."
