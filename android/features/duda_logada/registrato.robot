*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${registrato}               ${duda.registrato}
${mensagem}                 ${duda.registrato.mensagem}

*** Test Cases ***

CT01 - Validar FAQ registrato
    [Tags]     CT-001    SZERO-1002    vinicius.franca
    Dado que realizei uma pesquisa na duda              ${registrato.cpf_ct01}           ${registrato.senha}    ${registrato.pesquisa}
    Então visualizo a mensagem                          ${mensagem.faq}

CT02 - Validar acessar o registrato
    [Tags]     CT-002    SZERO-1005    vinicius.franca
    Dado que realizei uma pesquisa na duda              ${registrato.cpf_ct02}           ${registrato.senha}    ${registrato.pesquisa}
    Quando clico no botão                               ${registrato.acessar_registrato}
    Então sou redirecionado para a url                  ${mensagem.url_acessar_registrato}  

CT03 - Validar saiba mais registrato
    [Tags]     CT-003    SZERO-1006    vinicius.franca
    Dado que realizei uma pesquisa na duda              ${registrato.cpf_ct03}           ${registrato.senha}    ${registrato.pesquisa}
    Quando clico no botão                               ${registrato.saber_mais}
    Então sou redirecionado para a url                  ${mensagem.url_saber_mais} 