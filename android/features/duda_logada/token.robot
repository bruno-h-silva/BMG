*** Settings ***
Resource    ../../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${ativar_token}     ${duda.ativar_token}

*** Test Cases ***
CT001 - Validar a FAQ do menu Ativar token
    [Tags]     CT-001    SZERO-826    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ativar_token.cpf_ct01}    ${ativar_token.senha}    ${ativar_token.pesquisar}
    Então visualizo um FAQ    ${ativar_token.mensagem}

CT002 - Validar falar com atendente em ativar token
    [Tags]     CT-002   SZERO-2212    vinicius.franca
    Dado que realizei uma pesquisa na duda    ${ativar_token.cpf_ct02}    ${ativar_token.senha}    ${ativar_token.pesquisar}
    Quando clico na opção "Falar com atendente" da lista
    Então sou direcionado para a funcionalidade de Transbordo Humano com as opções: "Continuar atendimento" e "Agora não"
