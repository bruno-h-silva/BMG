*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${perfil_investidor}                             ${duda.perfil_investidor}
${mensagem}                                      ${duda.perfil_investidor.mensagem}

*** Test Cases ***
 
CT001 - Validar FAQ Perfil Investidor
    [Tags]     CT-001    SZERO-1021    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda             ${perfil_investidor.cpf}      ${perfil_investidor.senha}    ${perfil_investidor.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq_perfil_de_investidor}