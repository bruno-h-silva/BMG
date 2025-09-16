*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${procon}				${duda.procon}
${mensagem}				${duda.procon.mensagem}	

*** Test Cases ***
CT001 - Validar FAQ Procon
    [Tags]     CT-001   SZERO-1224   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${procon.cpf}     ${procon.senha}    ${procon.pesquisa}  
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT002 - Validar Atendimento WhatsApp
    [Tags]     CT-002   SZERO-1225   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${procon.cpf}     ${procon.senha}    ${procon.pesquisa}  
    Quando clico em atendimento por WhatsApp                                 
    Então sou redirecionado para a url                           ${procon.url}
