*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${liquidez_diaria}                             ${duda.liquidez_diaria}
${mensagem}                                     ${duda.liquidez_diaria.mensagem}

*** Test Cases ***
 
CT001 - Validar FAQ Liquidez diária
    [Tags]     CT-001    SZERO-1194    bruno.hsilva
    Dado que realizei uma pesquisa na duda             ${liquidez_diaria.cpf}      ${liquidez_diaria.senha}    ${liquidez_diaria.pesquisar}
    Então visualizo um FAQ 			                   ${mensagem.faq_liquidez_diaria}

CT002 - Validar Ver investimentos Liquidez diária
    [Tags]     CT-002    SZERO-1195    bruno.hsilva
    Dado que realizei uma pesquisa na duda             ${liquidez_diaria.cpf}      ${liquidez_diaria.senha}    ${liquidez_diaria.pesquisar}
    Quando clico na opção "Ver investimentos"
    Então sou redirecionado para a Home de Investimentos
