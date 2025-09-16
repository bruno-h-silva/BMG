*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${cartao_futebol_feminino}      ${duda.cartao_futebol_feminino}
${mensagem}                     ${duda.cartao_futebol_feminino.mensagem}
 
*** Test Cases ***
CT001 - Validar Parcerias
    [Tags]     CT-001    SZERO-1182    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "Parcerias" Cartão do Futebol Feminino 
    Então a Duda me redireciona para a URL                         ${cartao_futebol_feminino.url}

CT002 - Validar História Futebol Feminino
    [Tags]     CT-002    SZERO-1183    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "História futebol feminino" Cartão do Futebol Feminino 
    Então a Duda me redireciona para a URL                         ${cartao_futebol_feminino.url2}

CT003 - Validar Saiba mais
    [Tags]     CT-003    SZERO-1184    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "Saiba mais" Cartão do Futebol Feminino 
    Então a Duda me redireciona para a URL                          ${cartao_futebol_feminino.url3}

CT004 - Validar Quero meu cartão
    [Tags]     CT-004    SZERO-1185    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "Quero meu cartão" Cartão do Futebol Feminino 
    Então sou redirecionado para a Home de cartões

CT005 - Validar FAQ Cartão do Futebol Feminino
    [Tags]     CT-005    SZERO-1186    bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Validar listas de mensagens de faq