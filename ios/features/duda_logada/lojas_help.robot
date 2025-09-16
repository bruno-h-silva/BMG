*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${lojas_help}				${duda.lojas_help}
${mensagem}				    ${duda.lojas_help.mensagem}	

*** Test Cases ***
CT001 - Validar faq lojas help
    [Tags]     CT-001   SZERO-1305   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf}     ${lojas_help.senha}    ${lojas_help.pesquisa}  
    Então visualizo um FAQ	                                     ${mensagem.faq}

CT002 - Validar hint texto lojas help
    [Tags]     CT-002   SZERO-1306   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf}     ${lojas_help.senha}    ${lojas_help.pesquisa}  
    Quando clico no hint
    Então visualizo um FAQ                                       ${mensagem.faq_hint}

CT003 - Validar buscar uma loja help
    [Tags]     CT-003   SZERO-1307   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf}     ${lojas_help.senha}    ${lojas_help.pesquisa}  
    Quando clico em buscar loja help
    Então sou redirecionado para a url                           ${lojas_help.url}

CT004 - Validar conhecer os empréstimos em lojas help
    [Tags]     CT-004   SZERO-1308   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf}     ${lojas_help.senha}    ${lojas_help.pesquisa}  
    Quando clico em conhecer emprestimos
    Então sou redirecionado para a url                           ${lojas_help.url}

CT005 - Validar ir pro site help
    [Tags]     CT-005   SZERO-1309   bruno.hsilva
    Dado que realizei uma pesquisa na duda                       ${lojas_help.cpf}     ${lojas_help.senha}    ${lojas_help.pesquisa}  
    Quando clico na opção "Ir pro site"                          ${lojas_help.ir_pro_site}
    Então sou redirecionado para a url                           ${lojas_help.url}
