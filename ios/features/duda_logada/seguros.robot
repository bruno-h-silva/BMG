*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${seguros}                    ${duda.seguros}
${mensagem}                   ${seguros.mensagem}

*** Test Cases ***

CT01 - Validar faq seguros
    [Tags]     CT-001   SZERO-1357   bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${seguros.cpf}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Então visualizo uma FAQ: "Segurança nos seus empréstimos, aqui no Bmg você tem!

CT02 - Validar faq seguro prestamista
    [Tags]     CT-002   SZERO-1358   bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${seguros.cpf}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro Prestamista"
    Então visualizo a FAQ                                       ${mensagem.faq_seguro_prestamista}

CT03 - Validar faq seguro de vida
    [Tags]     CT-003   SZERO-1359   bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${seguros.cpf}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro de vida"
    Então visualizo a FAQ                                       ${mensagem.faq_seguro_prestamista}

CT04 - Validar saiba mais seguro de vida
    [Tags]     CT-004   SZERO-1360   bruno.hsilva
    Dado que realizei uma pesquisa na duda                      ${seguros.cpf}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro de vida"
    E clico na opção "Perguntas frequentes"
    Então sou redirecionado para a url                          ${seguros.url_seguros}
