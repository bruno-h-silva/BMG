*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${IPCA}                     ${duda.IPCA}
${mensagem}                 ${duda.IPCA.mensagem}

*** Test Cases ***

CT01 - Validar FAQ IPCA
    [Tags]     CT-001    SZERO-1025    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${IPCA.cpf}           ${IPCA.senha}    ${IPCA.pesquisa}
    Então visualizo a mensagem                            ${mensagem.FAQ}
