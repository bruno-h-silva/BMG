*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_especialista}       ${duda.conta_especialista}
${mensagem}                 ${duda.conta_especialista.mensagem}

*** Test Cases ***

CT01 - Validar FAQ conta especialista
    [Tags]     CT-001    SZERO-1394    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${conta_especialista.cpf}      ${conta_especialista.senha}    ${conta_especialista.pesquisa}
    Então visualizo a FAQ explicando sobre o Conta especialista   ${mensagem.faq}

CT02 - Validar texto hint conta especialista
    [Tags]     CT-002    SZERO-1395   bruno.hsilva
    Dado que realizei uma pesquisa na duda     ${conta_especialista.cpf}      ${conta_especialista.senha}    ${conta_especialista.pesquisa}
    Quando clico no hint
    Então visualizo a mensagem                 ${mensagem.hint}

CT03 - Validar agora não conta especialista
    [Tags]     CT-003    SZERO-1397   bruno.hsilva
    Dado que realizei uma pesquisa na duda              ${conta_especialista.cpf}      ${conta_especialista.senha}    ${conta_especialista.pesquisa}
    Quando clico em agora nao
    Então finalizo minha conversa com a Duda            ${mensagem.duda_despedida}
    E devo visualizar o botão "Falar com a Duda"

CT04 - Validar acessar url conta especialista
    [Tags]     CT-004    SZERO-1396   bruno.hsilva
    Dado que realizei uma pesquisa na duda              ${conta_especialista.cpf}      ${conta_especialista.senha}    ${conta_especialista.pesquisa}
    Quando acesso o Conta Especialista                              
    Então sou redirecionado para a url                  ${conta_especialista.url}
