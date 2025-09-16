*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${open_finance}				    ${duda.open_finance}
${mensagem}				        ${duda.open_finance.mensagem}	

*** Test Cases ***
CT001 - Validar faq open finance
    [Tags]     CT-001    SZERO-2571    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${open_finance.cpf1}      ${open_finance.senha}   ${open_finance.pesquisa}
    Então visualizo a mensagem                            ${mensagem.faq}              

CT002 - Validar saiba mais open finance
    [Tags]     CT-002    SZERO-1215    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${open_finance.cpf2}      ${open_finance.senha}   ${open_finance.pesquisa}
    Quando clico em "Saber mais"                         
    Então a Duda me redireciona para a URL                ${open_finance.url}            
