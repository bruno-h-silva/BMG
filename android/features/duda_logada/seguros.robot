*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${seguros}                    ${duda.seguros}
${mensagem}                   ${duda.seguros.mensagem}

*** Test Cases ***

CT01 - Validar faq seguros
    [Tags]     CT-001   SZERO-974   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct01}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Então visualizo um FAQ                       ${mensagem.faq_seguros} 

CT02 - Validar faq seguro prestamista
    [Tags]     CT-002   SZERO-975   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct02}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro Prestamista"
    Então visualizo um FAQ                       ${mensagem.faq_seguro_prestamista} 

CT03 - Validar faq seguro de vida
    [Tags]     CT-003   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct03}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro de Vida"
    Então visualizo um FAQ                       ${mensagem.faq_seguro_vida}                

CT04 - Validar perguntas frequentes seguro de vida
    [Tags]     CT-004   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct04}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro de Vida"
    E clico em "Perguntas frequentes" da lista
    Então sou redirecionado para a url            ${mensagem.url_perguntas_frequentes_seguro_vida}

CT05 - Validar faq contratar seguro prestamista
    [Tags]     CT-005   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct05}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro Prestamista"
    E clico em "Contratar Seguro Prestamista" da lista
    Então visualizo um FAQ                       ${mensagem.faq_contratar_seguro_prestamista}

CT06 - Validar contratar pelo WhatsApp seguro prestamista
    [Tags]     CT-006   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct06}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro Prestamista"
    E clico em "Contratar Seguro Prestamista" da lista
    E clico em "Contratar pelo WhatsApp" da lista
    Então sou redirecionado para a url           ${mensagem.url_whatsapp}

CT07 - Validar perguntas frequentes seguro prestamista
    [Tags]     CT-007   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct07}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro Prestamista"
    E clico em "Perguntas frequentes" da lista
    Então sou redirecionado para a url           ${mensagem.url_perguntas_frequentes_seguro_prestamista}

CT08 - Validar faq contratar seguro de vida
    [Tags]     CT-011   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct08}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro de Vida"
    E clico em "Contratar Seguro de Vida" da lista
    Então visualizo um FAQ                       ${mensagem.faq_contratar_seguro_vida}

CT09 - Validar contratar pelo WhatsApp seguro de vida
    [Tags]     CT-009   SZERO-976   bruno.hsilva
    Dado que realizei uma pesquisa na duda       ${seguros.cpf_ct09}    ${seguros.senha}    ${seguros.pesquisar_seguros} 
    Quando clico em "Seguro de Vida"
    E clico em "Contratar Seguro de Vida" da lista
    E clico em "Contratar pelo WhatsApp" da lista
    Então sou redirecionado para a url           ${mensagem.url_whatsapp}
