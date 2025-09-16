*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${LCI_LCA}          ${duda.LCI_LCA}
${mensagem}         ${duda.LCI_LCA.mensagem}
 
*** Test Cases ***
CT001 - Validar FAQ LCI e LCA na Duda Logada
    [Tags]     CT-001    SZERO-1001    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${LCI_LCA.cpf_ct01}    ${LCI_LCA.senha}    ${LCI_LCA.pesquisa}
    Então visualizo a FAQ LCI LCA
 
CT002 - Validar LCI e LCA - Ver investimentos
    [Tags]     CT-002    SZERO-1003    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${LCI_LCA.cpf_ct02}    ${LCI_LCA.senha}    ${LCI_LCA.pesquisa}
    Quando clico na opção "Ver investimentos"
    Então sou redirecionado para a Home de Investimentos

CT003 - Validar LCI e LCA - Falar com consultor
    [Tags]     CT-003   SZERO-1004    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                      ${LCI_LCA.cpf_ct03}    ${LCI_LCA.senha}    ${LCI_LCA.pesquisa}
    Quando clico na opção "falar com consultor"
    Então sou redirecionado para a url                          ${mensagem.url}
    