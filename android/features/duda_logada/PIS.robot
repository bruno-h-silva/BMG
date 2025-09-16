*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${PIS}                      ${duda.PIS}
${mensagem}                 ${duda.PIS.mensagem}

*** Test Cases ***

CT01 - Validar FAQ PIS
    [Tags]     CT-001    SZERO-1058    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${PIS.cpf}           ${PIS.senha}    ${PIS.pesquisa}
    Então visualizo a mensagem                            ${mensagem.FAQ}
