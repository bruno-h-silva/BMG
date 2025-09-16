*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${selic}                               ${duda.selic}
${mensagem}                            ${duda.selic.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Selic
    [Tags]     CT-001    SZERO-1187    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda             ${selic.cpf}      ${selic.senha}    ${selic.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq}
 