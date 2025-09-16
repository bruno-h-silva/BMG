*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${inflacao}          ${duda.inflacao}
${mensagem}          ${duda.inflacao.mensagem}
 
*** Test Cases ***
CT001 - Validar FAQ Inflação
    [Tags]     CT-001    SZERO-1026    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${inflacao.cpf_ct01}    ${inflacao.senha}    ${inflacao.pesquisa}
    Então visualizo a FAQ                                       ${mensagem.faq}

CT002 - Validar Saber mais sobre inflação
    [Tags]     CT-002    SZERO-1027    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${inflacao.cpf_ct02}    ${inflacao.senha}    ${inflacao.pesquisa}
    Quando clico na opção "Saber mais sobre inflação" da lista
    Então sou redirecionado para a url 		                    ${inflacao.url}  