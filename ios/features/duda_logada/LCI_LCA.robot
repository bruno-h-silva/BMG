*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${LCI_LCA}          ${duda.LCI_LCA}
${mensagem}         ${duda.LCI_LCA.mensagem}
 
*** Test Cases ***
CT001 - Validar FAQ LCI e LCA na Duda Logada
    [Tags]     CT-001    SZERO-1198    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${LCI_LCA.cpf}    ${LCI_LCA.senha}    ${LCI_LCA.pesquisa} 
    Então visualizo a FAQ "LCI_LCA"                             ${mensagem.faq}
 
 CT002 - Validar LCI e LCA - Ver investimentos
    [Tags]     CT-002    SZERO-1197    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${LCI_LCA.cpf}    ${LCI_LCA.senha}    ${LCI_LCA.pesquisa} 
    Quando clico na opção "Ver investimentos"
    Então sou redirecionado para a Home de Investimentos

CT003 - Validar LCI e LCA - Falar com consultor
    [Tags]     CT-003   SZERO-1196    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${LCI_LCA.cpf}    ${LCI_LCA.senha}    ${LCI_LCA.pesquisa} 
    Quando clico em falar com consultor
    Então sou redirecionado para a url                          ${mensagem.url}
    