*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${selic}                               ${duda.selic}
${mensagem}                            ${duda.selic.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Selic
    [Tags]     CT-001    SZERO-1020    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda             ${selic.cpf_ct01}      ${selic.senha}    ${selic.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq}
 