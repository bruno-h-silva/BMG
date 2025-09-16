*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_poupanca}              ${duda.conta_poupanca}
${mensagem}                    ${duda.conta_poupanca.mensagem}

*** Test Cases ***
CT01 - Validar faq conta poupança
    [Tags]    CT-001    SZERO-1180    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${conta_poupanca.cpf}    ${conta_poupanca.senha}    ${conta_poupanca.pesquisar}
    Então visualizo a FAQ explicando sobre as vantagens da Conta Digital BMG    ${mensagem.vantagens_conta_digital}

CT02 - Validar texto hint conta poupança
    [Tags]    CT-002    SZERO-1181    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${conta_poupanca.cpf}    ${conta_poupanca.senha}    ${conta_poupanca.pesquisar}
    Quando clico no hint
    Então visualizo a FAQ que explica sobre o Cashback no crédito e débito

CT03 - Validar conta digital em conta poupança
    [Tags]    CT-003    SZERO-1179    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${conta_poupanca.cpf}    ${conta_poupanca.senha}    ${conta_poupanca.pesquisar}
    Quando clico em "Conta Digital"
    Então sou redirecionado para a url do video "Conta Positiva BMG"

CT04 - Validar saiba mais em conta poupança
    [Tags]    CT-004    SZERO-1667    thiago.campos
    Dado que realizei uma pesquisa na duda    ${conta_poupanca.cpf4}    ${conta_poupanca.senha}    ${conta_poupanca.pesquisar}
    Quando clico em Saber mais
    Então a Duda me redireciona para a URL    ${conta_poupanca.url.saber_mais}