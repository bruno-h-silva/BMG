*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${IGPM}                     ${duda.IGPM}
${mensagem}                 ${duda.IGPM.mensagem}

*** Test Cases ***
CT01 - Validar FAQ IGPM
    [Tags]     CT-001    SZERO-1029    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${IGPM.cpf_ct01}           ${IGPM.senha}    ${IGPM.pesquisa}
    Então visualizo a mensagem                            ${mensagem.FAQ}
