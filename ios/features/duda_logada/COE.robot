*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${COE}      ${duda.COE}
${mensagem}                   ${duda.COE.mensagem}

*** Test Cases ***
CT001 - Validar FAQ COE
    [Tags]     CT-001    SZERO-1213    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${COE.cpf}    ${COE.senha}    ${COE.pesquisa} 
    Então visualizo um FAQ                                      ${mensagem.faq}

CT002 - Validar Ver investimentos COE
    [Tags]     CT-002    SZERO-1212   bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${COE.cpf}    ${COE.senha}    ${COE.pesquisa} 
    Quando clico na opção "Ver investimentos"
    Então sou redirecionado para a Home de Investimentos