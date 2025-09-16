*** Settings ***
Resource    ../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}        ${extrato.mensagem}
${pesquisar}       ${extrato.pesquisar}

*** Test Cases ***
CT01 - Validar todos os filtros do Período
    [Tags]    CT-001    SZERO-764    iago.ramos
    Dado que estou na home do aplicativo    ${extrato.cpf17}    ${extrato.senha}
    Quando clicar "ver extrato"
    Então filtrar por Período e validar extrato

CT02 - Validar todos lançamentos realizados
    [Tags]    CT-002    SZERO-779    iago.ramos
    Dado que estou na home do aplicativo    ${extrato.cpf16}    ${extrato.senha}
    Quando clicar "ver extrato"
    Então devo visualizar todos os lançamentos transacionais realizados    ${mensagem.lancamentos_futuros}

CT03 - Validar PESQUISA de transação no extrato
    [Tags]    CT-003    SZERO-789    iago.ramos  core
    Dado que estou na home do aplicativo    ${extrato.cpf15}    ${extrato.senha}
    Quando clicar "ver extrato"
    E fazer uma pesquisa "PIX”              ${pesquisar.pix}
    Então o resultado será exibido conforme o preenchimento do filtro

CT04 - Validar comprovante no extrato
    [Tags]    CT-004    SZERO-781    iago.ramos  core
    Dado que estou na home do aplicativo    ${extrato.cpf14}    ${extrato.senha}
    Quando clicar "ver extrato"
    E visualizo uma transação que tenha a seta " > " indicando que possui comprovante para ser exibido
    Então clico nesta transação e o comprovante será exibido

CT05 - Validar filtro por data
    [Tags]    CT-005    SZERO-798    iago.ramos
    Dado que estou na home do aplicativo    ${extrato.cpf}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Data
    Então o resultado será exibido conforme o filtro selecionado

CT06 - Validar filtro no Período de 7 dias - Tudo
    [Tags]    CT-006    SZERO-903    iago.ramos
    Dado que o usuário fez uma transação    ${extrato.cpf12}
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT07 - Validar filtro no Período de 15 dias - Tudo
    [Tags]    CT-007    SZERO-912    iago.ramos  core
    Dado que o usuário fez uma transação    ${extrato.cpf11}
    Quando clicar "ver extrato"
    E filtrar por Período de 15 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT08 - Validar filtro no Período de 30 dias - Tudo
    [Tags]    CT-008    SZERO-913    iago.ramos  core
    Dado que o usuário fez uma transação    ${extrato.cpf10}
    Quando clicar "ver extrato"
    E filtrar por Período de 30 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT09 - Validar filtro no Período de 60 dias - Tudo
    [Tags]    CT-009    SZERO-914    iago.ramos  core
    Dado que o usuário fez uma transação    ${extrato.cpf9}
    Quando clicar "ver extrato"
    E filtrar por Período de 60 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT10 - Validar filtro no Período de 90 dias - Tudo
    [Tags]    CT-010    SZERO-915    iago.ramos  core
    Dado que o usuário fez uma transação    ${extrato.cpf8}
    Quando clicar "ver extrato"
    E filtrar por Período de 90 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT11 - Validar filtro no Período de 120 dias - Tudo
    [Tags]    CT-011    SZERO-916    iago.ramos  core
    Dado que o usuário fez uma transação    ${extrato.cpf7}
    Quando clicar "ver extrato"
    E filtrar por Período de 120 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT12 - Validar filtro no Período de 150 dias - Tudo
    [Tags]    CT-012    SZERO-918    iago.ramos
    Dado que o usuário fez uma transação    ${extrato.cpf6}
    Quando clicar "ver extrato"
    E filtrar por Período de 150 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT13 - Validar filtro no Período de 180 dias - Tudo
    [Tags]    CT-013    SZERO-919    iago.ramos
    Dado que o usuário fez uma transação    ${extrato.cpf4}
    Quando clicar "ver extrato"
    E filtrar por Período de 180 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro

CT14 - Validar filtro no Período de 7 dias - Saída
    [Tags]    CT-014    SZERO-907    iago.ramos
    Dado que o usuário fez uma transação    ${extrato.cpf3}
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Saida
    Então o resultado da transferência será exibido conforme o filtro

CT15 - Validar filtro no Período de 7 dias - Futuro
    [Tags]    CT-015    SZERO-908    iago.ramos
    Dado que o usuário fez uma transação futura    ${extrato.cpf4}
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Futuro
    Então o resultado da transferência será exibido conforme o filtro futuro

CT16 - Validar filtro no Período de 7 dias - Entrada
    [Tags]    CT-016    SZERO-905    iago.ramos
    Dado que o usuário recebe uma transação    ${extrato.cpf13}    ${extrato.cpf2}    ${extrato.dadosConta.banco}    ${extrato.dadosConta.ag}    ${extrato.dadosConta.conta}    ${extrato.dadosConta.digito}
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Entrada
    Então o resultado da transferência será exibido conforme o filtro

#Neste E2E estão incluidos cts do 01 ao 16
CT17 - Validar todos os filtros do Período validando entrada, saida, futuro e data
    [Tags]    CT-017    SZERO-764    renan.bortoletto   smoke
    Dado que estou na home do aplicativo    ${extrato.cpf17}    ${extrato.senha}
    Quando clicar "ver extrato"
    Então filtrar por Período data e validar extrato e validando entrada saida e futuro