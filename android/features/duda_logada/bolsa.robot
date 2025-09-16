*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${bolsa}                             ${duda.bolsa}
${mensagem}                          ${duda.bolsa.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Bolsa
    [Tags]     CT-001    SZERO-1035    leonardo.mesquita
    Dado que realizei uma pesquisa na duda             ${bolsa.cpf}      ${bolsa.senha}    ${bolsa.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq}

CT002 - Validar Ver investimentos Bolsa
    [Tags]     CT-002    SZERO-1036    leonardo.mesquita
    Dado que realizei uma pesquisa na duda             ${bolsa.cpf2}      ${bolsa.senha}    ${bolsa.pesquisar}
    Quando clico na opção "Ver investimentos" da lista
    Então sou redirecionado para a tela	               ${bolsa.tela_investimentos}
