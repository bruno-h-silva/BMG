*** Settings ***
Resource    ../../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${cancelamentos}            ${duda.cancelamentos}
${mensagem}                 ${duda.cancelamentos.mensagem}

*** Test Cases ***
CT01 - Validar FAQ
    [Tags]     CT-001    SZERO-1018    bruna.aribeiro
    Dado que realizei uma pesquisa na duda                ${cancelamentos.cpf}      ${cancelamentos.senha}    ${cancelamentos.pesquisar_cancelamentos}
    Então visualizo um FAQ	                              ${mensagem.FAQ}

CT02 - Validar Falar com atendente Cancelamentos
    [Tags]     CT-002    SZERO-1019    bruna.aribeiro
    Dado que realizei uma pesquisa na duda                        ${cancelamentos.cpf2}      ${cancelamentos.senha}    ${cancelamentos.pesquisar_cancelamentos}
    E clico em Cancelamentos
    E seleciono a opção "Falar com atendente"
    Então sou redirecionado a Transbordo Humano da Duda Logada    ${mensagem.whatsapp}