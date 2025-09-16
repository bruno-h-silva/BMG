*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${registrato}               ${duda.registrato}
${mensagem}                 ${duda.registrato.mensagem}

*** Test Cases ***

CT01 - Validar FAQ registrato
    [Tags]     CT-001    SZERO-1340    daniel.arruda
    Dado que realizei uma pesquisa na duda              ${registrato.cpf}           ${registrato.senha}    ${registrato.pesquisa}
    Então visualizo a mensagem                          ${mensagem.FAQ}

CT02 - Validar saber mais registrato
    [Tags]     CT-002    SZERO-1342    daniel.arruda
    Dado que realizei uma pesquisa na duda              ${registrato.cpf}           ${registrato.senha}    ${registrato.pesquisa}
    Quando clico em "Saber mais"
    Então sou redirecionado para a url                  ${registrato.url} 

CT03 - Validar acessar o Registrato
    [Tags]     CT-003    SZERO-1343    daniel.arruda
    Dado que realizei uma pesquisa na duda              ${registrato.cpf}           ${registrato.senha}    ${registrato.pesquisa}
    Quando clico em "Acessar o Registrato"
    Então sou redirecionado para a url                  ${registrato.url_primeiro_acesso}