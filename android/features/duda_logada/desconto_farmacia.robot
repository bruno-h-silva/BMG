*** Settings ***
Resource     ../../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${desconto}    ${duda.desconto}

*** Test Cases ***
CT01 - Validar faq desconto farmácia
    [Tags]     CT-001   SZERO-942    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${desconto.cpf_ct01}      ${desconto.senha}     ${desconto.pesquisar_desconto}
    Então visualizo a FAQ explicando em quais farmácias tenho desconto em compras presenciais

CT02 - Validar saber mais em desconto farmácia
    [Tags]     CT-002   SZERO-944    bruno.hsilva
    Dado que realizei uma pesquisa na duda                  ${desconto.cpf_ct02}      ${desconto.senha}     ${desconto.pesquisar_desconto}
    Quando clico em "Saber mais"
    Então sou redirecionado para a url    ${desconto.url_saber_mais}
