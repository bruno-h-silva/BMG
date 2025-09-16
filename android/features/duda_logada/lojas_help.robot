*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${lojas_help}				${duda.lojas_help}
${mensagem}				    ${duda.lojas_help.mensagem}	

*** Test Cases ***
CT001 - Validar faq lojas help
    [Tags]     CT-001   SZERO-1060   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf_ct01}     ${lojas_help.senha}    ${lojas_help.pesquisa}
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT003 - Validar buscar uma loja help
    [Tags]     CT-003   SZERO-1062   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf_ct03}     ${lojas_help.senha}    ${lojas_help.pesquisa}
    Então sou redirecionado para a url lojas help                           ${lojas_help.url_buscar}

CT004 - Validar conhecer os empréstimos em lojas help
    [Tags]     CT-004   SZERO-1063   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf_ct04}     ${lojas_help.senha}    ${lojas_help.pesquisa}
    Então sou redirecionado para a url conhecer emprestimos                           ${lojas_help.url_conhecer}

CT005 - Validar ir pro site help
    [Tags]     CT-005   SZERO-1064   vinicius.franca
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf_ct05}     ${lojas_help.senha}    ${lojas_help.pesquisa}
    Quando clico na opção "Ir pro site" lojas help
    Então sou redirecionado para a url                           ${lojas_help.url_help}