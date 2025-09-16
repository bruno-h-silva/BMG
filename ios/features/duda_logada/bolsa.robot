*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${bolsa}                             ${duda.bolsa}
${mensagem}                          ${duda.bolsa.mensagem}

*** Test Cases ***

CT001 - Validar FAQ Bolsa
    [Tags]     CT-001    SZERO-1220    bruno.hsilva
    Dado que realizei uma pesquisa na duda             ${bolsa.cpf}      ${bolsa.senha}    ${bolsa.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq}

CT002 - Validar Ver investimentos Bolsa
    [Tags]     CT-002    SZERO-1221    bruno.hsilva
    Dado que realizei uma pesquisa na duda             ${bolsa.cpf}      ${bolsa.senha}    ${bolsa.pesquisar}
    Quando clico em ver meus invetimentos
    Então sou redirecionado para a tela	               ${bolsa.tela_investimentos}
