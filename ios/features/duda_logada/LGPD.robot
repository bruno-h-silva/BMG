*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${LGPD}                     ${duda.LGPD}
${mensagem}                 ${duda.LGPD.mensagem}

*** Test Cases ***

CT01 - Validar FAQ LGPD
    [Tags]     CT-001    SZERO-1376    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${LGPD.cpf}      ${LGPD.senha}    ${LGPD.pesquisa}
    Então visualizo um FAQ                                         ${mensagem.faq_lgpd}     

CT02 - Validar texto hint LGPD
    [Tags]     CT-002    SZERO-1377   bruno.hsilva
    Dado que realizei uma pesquisa na duda              ${LGPD.cpf}      ${LGPD.senha}    ${LGPD.pesquisa}
    Quando clico no hint
    Então visualizo a mensagem                          ${mensagem.FAQ}

CT03 - Validar quero saber mais LGPD
    [Tags]     CT-003    SZERO-1378   bruno.hsilva
    Dado que realizei uma pesquisa na duda              ${LGPD.cpf}      ${LGPD.senha}    ${LGPD.pesquisa}
    Quando clico em quero saber mais
    Então sou redirecionado para a url                  ${LGPD.url}
