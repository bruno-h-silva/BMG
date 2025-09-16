*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${open_finance}				    ${duda.open_finance}
${mensagem}				        ${duda.open_finance.mensagem}	

*** Test Cases ***
CT001 - Validar faq open finance
    [Tags]     CT-001    SZERO-1041    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${open_finance.cpf}      ${open_finance.senha}   ${open_finance.pesquisa}
    Então visualizo um FAQ	                              ${mensagem.faq}

CT002 - Validar saiba mais open finance
    [Tags]     CT-004    SZERO-1044    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${open_finance.cpf2}      ${open_finance.senha}   ${open_finance.pesquisa}
    Quando clico na opção "Saber mais" da lista                           
    Então sou redirecionado para a url                    ${open_finance.url}            
