*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${FGC}                               ${duda.FGC}
${mensagem}                          ${duda.FGC.mensagem}

*** Test Cases ***

CT001 - Validar faq FGC
    [Tags]     CT-001    SZERO-1015    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda             ${FGC.cpf}      ${FGC.senha}    ${FGC.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq}
 
CT002 - Validar FAQ Garantia Título Privado
    [Tags]     CT-002    SZERO-1030    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda             ${FGC.cpf2}      ${FGC.senha}    ${FGC.pesquisar_GTP}
    Então visualizo um FAQ 			                   ${mensagem.faqGTP}
    E visualizo as opções "Voltar ao menu principal" e "Finalizar"