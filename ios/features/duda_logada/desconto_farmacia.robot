*** Settings ***
Resource     ../../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${desconto}    ${duda.desconto}

*** Test Cases ***
CT01 - Validar faq desconto farmácia
    [Tags]     CT-001   SZERO-1389    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${desconto.cpf}      ${desconto.senha}     ${desconto.pesquisar_desconto}
    Então visualizo a FAQ explicando em quais farmácias tenho desconto em compras presenciais

CT02 - Validar texto hint desconto farmácia
    [Tags]     CT-002   SZERO-1390    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${desconto.cpf}      ${desconto.senha}     ${desconto.pesquisar_desconto}
    Quando clico no hint
    Então visualizo a FAQ que lembra que o programa de cashback devolve dinheiro no débito e no crédito

CT03 - Validar veja o regulamento em desconto farmácia
    [Tags]     CT-003   SZERO-1391    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${desconto.cpf}      ${desconto.senha}     ${desconto.pesquisar_desconto}
    Quando clico em "Veja o Regulamento"
    Então sou redirecionado para a url                      ${desconto.url}

CT04 - Validar conhecer cartões BMG em desconto farmácia
    [Tags]     CT-004   SZERO-1392    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${desconto.cpf}      ${desconto.senha}     ${desconto.pesquisar_desconto}
    Quando clico em "Conhecer cartões BMG"
    Então sou redirecionado para a url                      ${desconto.url}
