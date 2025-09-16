*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_poupanca}              ${duda.conta_poupanca}
${mensagem}                    ${duda.conta_poupanca.mensagem}

*** Test Cases ***
CT01 - Validar faq conta poupança
    [Tags]    CT-001    SZERO-939    thiago.campos
    Dado que realizei uma pesquisa na duda    ${conta_poupanca.cpf_ct01}    ${conta_poupanca.senha}    ${conta_poupanca.pesquisar}
    Então visualizo a FAQ explicando sobre as vantagens da Conta Digital BMG    ${mensagem.vantagens_conta_digital}

CT04 - Validar saiba mais em conta poupança
    [Tags]    CT-004    SZERO-1666    thiago.campos
    Dado que realizei uma pesquisa na duda    ${conta_poupanca.cpf_ct04}    ${conta_poupanca.senha}    ${conta_poupanca.pesquisar}
    Quando clico no botão "Saiba Mais"
    Então sou redirecionado para a url    ${duda.conta_poupanca.url.conta_digital_gratuita}