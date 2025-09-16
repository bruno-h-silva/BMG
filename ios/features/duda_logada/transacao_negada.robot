*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${transacao_negada}         ${duda.transacao_negada}
${mensagem}                 ${duda.transacao_negada.mensagem}

*** Test Cases ***

CT01 - Validar FAQ transação negada
    [Tags]     CT-001    SZERO-1367    bruno.hsilva
    Dado que realizei uma pesquisa na duda                             ${transacao_negada.cpf}           ${transacao_negada.senha}    ${transacao_negada.pesquisa}
    Então visualizo a mensagem                                         ${mensagem.FAQ}

CT02 - Validar falar com um especialista em transação negada
    [Tags]     CT-002    SZERO-1368    bruno.hsilva
    Dado que realizei uma pesquisa na duda                             ${transacao_negada.cpf}           ${transacao_negada.senha}    ${transacao_negada.pesquisa}
    Quando clico em "Falar com um especialista"
    Então sou redirecionado a Transbordo Humano da Duda Logada         ${mensagem.whatsapp}

CT03 - Validar cancelar transação negada
    [Tags]     CT-003    SZERO-1369    bruno.hsilva
    Dado que realizei uma pesquisa na duda                             ${transacao_negada.cpf}           ${transacao_negada.senha}    ${transacao_negada.pesquisa}
    Quando clico em "Cancelar”
    Então finalizo minha conversa com a Duda                           ${mensagem.duda_despedida}

