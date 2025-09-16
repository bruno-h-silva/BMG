*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${conta_especialista}       ${duda.conta_especialista}
${mensagem}                 ${duda.conta_especialista.mensagem}

*** Test Cases ***
CT01 - Validar FAQ conta especialista
    [Tags]     CT-001    SZERO-933    renan.bortoletto
    Dado que realizei uma pesquisa na duda                        ${conta_especialista.cpf_ct01}      ${conta_especialista.senha}    ${conta_especialista.pesquisa}
    Então visualizo a FAQ explicando sobre o Conta especialista

CT04 - Validar acessar url conta especialista
    [Tags]     CT-004    SZERO-936   renan.bortoletto
    Dado que realizei uma pesquisa na duda              ${conta_especialista.cpf_ct04}      ${conta_especialista.senha}    ${conta_especialista.pesquisa}
    Quando acesso o Conta Especialista                              
    Então sou redirecionado para a url                  ${conta_especialista.url}