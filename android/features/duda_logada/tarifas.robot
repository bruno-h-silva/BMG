*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
# massa cenários positivos
${tarifas}                  ${duda.tarifas}
${mensagem}                 ${duda.tarifas.mensagem}
 
*** Test Cases ***
CT001 - Validar faq tarifas do cartão
    [Tags]     CT-001    SZERO-967    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${tarifas.cpf1}    ${tarifas.senha}    ${tarifas.pesquisar} 
    Quando clico em "Tarifa do cartão" de tarifas
    Então visualizo um FAQ             ${mensagem.faq_tarifa_cartao}  

CT002 - Validar faq tarifas da conta
    [Tags]     CT-002    SZERO-968    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${tarifas.cpf2}    ${tarifas.senha}    ${tarifas.pesquisar} 
    Quando clico em "Tarifa da conta" de tarifas
    Então visualizo um FAQ            ${mensagem.faq_tarifa_conta}  

CT003 - Validar faq tarifa para transações bancárias
    [Tags]     CT-003    SZERO-969    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${tarifas.cpf3}    ${tarifas.senha}    ${tarifas.pesquisar} 
    Quando clico em Tarifa para transações bancárias de tarifas
    Então visualizo um FAQ            ${mensagem.faq_transacoes_bancarias}  

CT004 - Validar hint texto tarifa para transações bancárias
    [Tags]     CT-004    SZERO-970    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${tarifas.cpf4}    ${tarifas.senha}    ${tarifas.pesquisar} 
    Quando clico em Tarifa para transações bancárias de tarifas
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ            ${mensagem.faq_hint_transacoes_bancarias}
 
CT005 - Validar ver minha cesta de serviços em tarifas para transações bancárias
    [Tags]     CT-005    SZERO-971    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${tarifas.cpf5}    ${tarifas.senha}    ${tarifas.pesquisar} 
    Quando clico em Tarifa para transações bancárias de tarifas
    E clico em Ver minha cesta de serviços de tarifas
    Então sou redirecionado para a funcionalidade de Cesta de serviços no app
  
CT006 - Validar dúvidas frequentes em tarifas para transações bancárias
    [Tags]     CT-006    SZERO-972    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                      ${tarifas.cpf6}    ${tarifas.senha}    ${tarifas.pesquisar} 
    Quando clico em Tarifa para transações bancárias de tarifas
    E clico em "Dúvidas frequentes" de tarifas
    Então sou redirecionado para a funcionalidade de Ajuda no app        ${mensagem.duvidas_frequentes}
    
