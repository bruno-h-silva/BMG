*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${decimo_terceiro}				${duda.decimo_terceiro}
${mensagem}				        ${duda.decimo_terceiro.mensagem}	

*** Test Cases ***

CT001 - Validar sobre Décimo terceiro salário
    [Tags]     CT-001   SZERO-1232   bruno.hsilva
    Dado que realizei uma pesquisa na duda         ${decimo_terceiro.cpf}     ${decimo_terceiro.senha}    ${decimo_terceiro.pesquisa}
    Então visualizo um FAQ 			               ${mensagem.faq}