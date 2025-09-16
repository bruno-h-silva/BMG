*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${Garantia_invest_CDB}      ${duda.Garantia_invest_CDB}
${mensagem}                   ${duda.Garantia_invest_CDB.mensagem}

*** Test Cases ***

CT002 - Validar Ver investimentos Garantia_invest_CDB
    [Tags]     CT-002    SZERO-1033   eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${Garantia_invest_CDB.cpf2}    ${Garantia_invest_CDB.senha}    ${Garantia_invest_CDB.pesquisa} 
    Então visualizo um FAQ                                      ${mensagem.faq}
    E visualizo as opções "Voltar ao menu principal" e "Finalizar"