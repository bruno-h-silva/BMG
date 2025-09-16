*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${IGPM}                     ${duda.IGPM}
${mensagem}                 ${duda.IGPM.mensagem}

*** Test Cases ***

CT01 - Validar FAQ IGPM
    [Tags]     CT-001    SZERO-1203    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${IGPM.cpf}           ${IGPM.senha}    ${IGPM.pesquisa}
    Então visualizo a mensagem                            ${mensagem.FAQ}
