*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${inflacao}          ${duda.inflacao}
${mensagem}          ${duda.inflacao.mensagem}
 
*** Test Cases ***
CT001 - Validar FAQ Inflação
    [Tags]     CT-001    SZERO-1200    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${inflacao.cpf}    ${inflacao.senha}    ${inflacao.pesquisa} 
    Então visualizo um FAQ                                       ${mensagem.faq}

CT002 - Validar Saber mais sobre inflação
    [Tags]     CT-002    SZERO-1201    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${inflacao.cpf}    ${inflacao.senha}    ${inflacao.pesquisa} 
    Quando clico na opção "Saber mais sobre inflação" da lista
    Então sou redirecionado para a url 		                    ${inflacao.url}  