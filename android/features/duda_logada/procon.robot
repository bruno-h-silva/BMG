*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${procon}				${duda.procon}
${mensagem}				${duda.procon.mensagem}	

*** Test Cases ***
CT001 - Validar FAQ Procon
    [Tags]     CT-001   SZERO-1051   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${procon.cpf_ct01}     ${procon.senha}    ${procon.pesquisa}  
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT002 - Validar Atendimento WhatsApp
    [Tags]     CT-002   SZERO-1052   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${procon.cpf_ct02}     ${procon.senha}    ${procon.pesquisa}  
    Quando clico no botão                                        ${procon.atendimento}
    Então sou redirecionado para a url                           ${mensagem.url}
