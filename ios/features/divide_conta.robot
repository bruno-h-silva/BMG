*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}                ${divide_conta.mensagem}

*** Test Cases ***
# Funcionalidade esta DESATIVADA, nao ha previsao de voltar
# CT001 - Validar telas sem contas
#     [Tags]     CT-001    SZERO-1608    bruno.hsilva
#     Dado que acessei a funcionalidade do Divide conta após validar Token       ${divide_conta.cpf_ct01}    ${divide_conta.senha}
#     Quando visualizo a mensagem                         ${mensagem.sem_contas_dividir}
#     E o botão "Dividir nova conta" está habilitado
#     Entao visualizo esta mesma mensagem ao acessar a tela de contas pagas      ${mensagem.sem_contas_dividir}
