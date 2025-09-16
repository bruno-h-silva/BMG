*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${banco_central}				            ${duda.banco_central}
${mensagem}				                    ${duda.banco_central.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Banco Central
    [Tags]     CT-001    SZERO-1139    leonardo.mesquita
    Dado que realizei uma pesquisa na duda            ${banco_central.cpf_ct01}      ${banco_central.senha}    ${banco_central.pesquisar}
    Então visualizo um FAQ 			                  ${mensagem.faq}

CT002 - Validar FAQ Banco Central
    [Tags]     CT-002    SZERO-1022    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda            ${banco_central.cpf_ct02}      ${banco_central.senha}    ${banco_central.pesquiser_papel_do_banco_central}
    Então visualizo um FAQ 			                  ${mensagem.faq_papel_banco_central}