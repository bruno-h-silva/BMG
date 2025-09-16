*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${banco_central}				            ${duda.banco_central}
${mensagem}				                    ${duda.banco_central.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Banco Central
    [Tags]     CT-001    SZERO-1190    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${banco_central.cpf}      ${banco_central.senha}    ${banco_central.pesquisar}
    Então visualizo um FAQ 			                  ${mensagem.faq}

CT002 - Validar FAQ Papel Banco Central
    [Tags]     CT-002    SZERO-1189    bruno.hsilca
    Dado que realizei uma pesquisa na duda            ${banco_central.cpf}      ${banco_central.senha}    ${banco_central.pesquiser_papel_do_banco_central}
    Então visualizo um FAQ 			                  ${mensagem.faq_papel_banco_central}