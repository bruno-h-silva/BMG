*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${google_play}				            ${duda.google_play}
${mensagem}				                ${duda.google_play.mensagem}

*** Test Cases ***

# CT001 - Validar FAQ Google Pay
#     [Tags]     CT-001    SZERO-1103    leonardo.mesquita
#     Dado que realizei uma pesquisa na duda          ${google_play.cpf}      ${google_play.senha}    ${google_play.pesquisar}
#     Então visualizo um FAQ 			                ${mensagem.faq}
