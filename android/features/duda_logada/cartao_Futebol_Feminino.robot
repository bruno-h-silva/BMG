*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${cartao_futebol_feminino}      ${duda.cartao_futebol_feminino}
${mensagem}                     ${duda.cartao_futebol_feminino.mensagem}
 
*** Test Cases ***
CT001 - Validar Parcerias
    [Tags]     CT-001    SZERO-995    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf_ct01}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "Parcerias" Cartão do Futebol Feminino 
    Então sou redirecionado para a url                          ${cartao_futebol_feminino.url.parcerias}

CT002 - Validar História Futebol Feminino
    [Tags]     CT-002    SZERO-996    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf_ct02}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "História futebol feminino" Cartão do Futebol Feminino 
    Então sou redirecionado para a url                          ${cartao_futebol_feminino.url.historia_fut_fem}

CT003 - Validar Saiba mais
    [Tags]     CT-003    SZERO-997    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf_ct03}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "Saiba mais" Cartão do Futebol Feminino 
    Então sou redirecionado para a url                          ${cartao_futebol_feminino.url.saiba_mais}

CT004 - Validar Quero meu cartão
    [Tags]     CT-004    SZERO-998    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf_ct04}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Quando clico em "Quero meu cartão" Cartão do Futebol Feminino 
    Então sou redirecionado para a Home de cartões

CT005 - Validar FAQ Cartão do Futebol Feminino
    [Tags]     CT-005    SZERO-1000    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${cartao_futebol_feminino.cpf_ct05}    ${cartao_futebol_feminino.senha}    ${cartao_futebol_feminino.pesquisa} 
    Então visualizo um FAQ                                      ${mensagem.faq}