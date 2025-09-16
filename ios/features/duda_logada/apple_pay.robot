*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${apple_pay}                            ${duda.apple_pay}
${mensagem}                             ${duda.apple_pay.mensagem}

*** Test Cases ***

# CT001 - Validar FAQ Apple Pay
#     [Tags]     CT-001    SZERO-1191    bruno.hsilva
#     Dado que realizei uma pesquisa na duda          ${apple_pay.cpf}      ${apple_pay.senha}    ${apple_pay.pesquisar}
#     Então visualizo um FAQ 			                ${mensagem.faq}

