*** Settings ***
Resource    ../resources/base.robot

Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}        ${extrato.mensagem}
${pesquisar}       ${extrato.pesquisar}

*** Test Cases ***
CT01 - Validar todos os filtros do Período
    [Tags]    CT-001    SZERO-778    uilen.moreira    
    Dado que estou na home do aplicativo    ${extrato.cpf_ct01}    ${extrato.senha}
    Quando clicar "ver extrato"
    Então filtrar por Período e validar extrato

CT02 - Validar todos lançamentos realizados
    [Tags]    CT-002    SZERO-780    uilen.moreira    
    Dado que estou na home do aplicativo    ${extrato.cpf_ct02}    ${extrato.senha}
    Quando clicar "ver extrato"
    Então devo visualizar todos os lançamentos transacionais realizados    ${mensagem.lancamentos_futuros}

CT03 - Validar PESQUISA de transação no extrato
    [Tags]    CT-003    SZERO-792    uilen.moreira    
    Dado que estou na home do aplicativo    ${extrato.cpf_ct03}    ${extrato.senha}
    Quando clicar "ver extrato"
    E fazer uma pesquisa "PIX”              ${pesquisar.pix}
    Então o resultado será exibido conforme o preenchimento do filtro

CT04 - Validar comprovante no extrato
    [Tags]    CT-004    SZERO-782    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct04}    ${extrato.senha}
    Quando clicar "ver extrato"
    E visualizo uma transação que tenha a seta " > " indicando que possui comprovante para ser exibido
    Então clico nesta transação e o comprovante será exibido

CT05 - Validar filtro por data
    [Tags]    CT-005    SZERO-798    uilen.moreira    
    Dado que estou na home do aplicativo    ${extrato.cpf_ct}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Data
    Então o resultado será exibido conforme o filtro selecionado

CT06 - Validar filtro no Período de 7 dias - Tudo
    [Tags]    CT-006    SZERO-924    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct06}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT07 - Validar filtro no Período de 15 dias - Tudo
    [Tags]    CT-007    SZERO-931    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct07}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 15 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT08 - Validar filtro no Período de 30 dias - Tudo
    [Tags]    CT-008    SZERO-957    uilen.moreira   
    Dado que o usuário fez uma transação    ${extrato.cpf_ct08}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 30 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT09 - Validar filtro no Período de 60 dias - Tudo
    [Tags]    CT-009    SZERO-958    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct09}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 60 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT10 - Validar filtro no Período de 90 dias - Tudo
    [Tags]    CT-010    SZERO-959    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct10}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 90 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT11 - Validar filtro no Período de 120 dias - Tudo
    [Tags]    CT-011    SZERO-960    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct11}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 120 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT12 - Validar filtro no Período de 150 dias - Tudo
    [Tags]    CT-012    SZERO-961    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct12}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 150 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT13 - Validar filtro no Período de 180 dias - Tudo
    [Tags]    CT-013    SZERO-962    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct13}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 180 dias - Tudo
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT14 - Validar filtro no Período de 7 dias - Saída
    [Tags]    CT-014    SZERO-926    uilen.moreira    
    Dado que o usuário fez uma transação    ${extrato.cpf_ct14}    ${extrato.senha}
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Saida
    Então o resultado da transferência será exibido conforme o filtro    ${mensagem.recarga_celular}    ${mensagem.valor_20}

CT15 - Validar filtro no Período de 7 dias - Futuro
    [Tags]    CT-015    SZERO-928    uilen.moreira    
    Dado que possuo um PIX agendado    ${extrato.cpf_ct15}    ${extrato.senha} 
    E volto para home
    Quando clicar "ver extrato"
    E filtrar por Período de 7 dias - Futuro
    Então o resultado da transferência será exibido conforme o filtro futuro    ${mensagem.pagamento_pix}    ${valor_pix}

# Nao é possivel interagir com o elemento de codigo de barras, pois o atributo esta como 
# visible=false
# CT16 - Validar filtro por DATA
#     [Tags]    CT-016    AUT-32    thiago.campos    
#     Dado que o usuário fez um pagamento    ${extrato.cpf_ct16}    ${extrato.senha}
#     Quando clicar "ver extrato"
#     E filtrar por Data
#     Então visualiza a transação realizada
