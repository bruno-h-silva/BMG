*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${LGPD}                     ${duda.LGPD}
${mensagem}                 ${duda.LGPD.mensagem}

*** Test Cases ***
CT01 - Validar FAQ LGPD
    [Tags]     CT-001    SZERO-951    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                        ${LGPD.cpf_ct01}      ${LGPD.senha}    ${LGPD.pesquisa}
    Então visualizo a FAQ LGPD

CT03 - Validar quero saber mais LGPD
    [Tags]     CT-003    SZERO-953   leonardo.mesquita
    Dado que realizei uma pesquisa na duda              ${LGPD.cpf_ct02}      ${LGPD.senha}    ${LGPD.pesquisa}
    Quando clico no botão quero saber mais LGPD
    Então sou redirecionado para a url                  ${LGPD.url}
