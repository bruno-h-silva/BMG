*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${fatura}                   ${duda.fatura}
${mensagem}                 ${duda.fatura.mensagem}

*** Test Cases ***

CT001 - Validar FAQ em Pagar fatura
    [Tags]     CT-001    SZERO-732    leonardo.mesquita    
    Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}    ${fatura.pesquisar_fatura}
    Quando clico na opção "Pagar fatura" da lista
    Então visualizo um FAQ	                              ${mensagem.faq_fatura}

CT003 - Validar FAQ sem possuir cartão
    [Tags]     CT-003    SZERO-728    leonardo.mesquita    
    Dado que realizei uma pesquisa na duda                ${fatura.cpf_sem_cartao}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Então visualizo um FAQ	                              ${mensagem.faq_sem_cartao}

CT005 - Validar Ver meus cartões sem possuir cartão
    [Tags]     CT-005    SZERO-729    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${fatura.cpf5}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico na opção "Ver meus cartões" da lista
    Então sou redirecionado para a tela                   ${mensagem.tela_cartões}

CT006 - Validar FAQ em Antecipar pagamento da fatura
    [Tags]     CT-006    SZERO-739    leonardo.mesquita    
    Dado que realizei uma pesquisa na duda                ${fatura.cpf6}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico na opção "Pagar fatura antecipada" da lista
    Então visualizo um FAQ	                              ${mensagem.faq_antecipar_pagamento_fatura}

CT007 - Validar redirecionamento Alterar dia do vencimento
    [Tags]     CT-007    SZERO-737    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${fatura.cpf7}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico na opção "Alterar dia do vencimento" da lista
    E clico em "Alterar dia do vencimento"
    Então sou redirecionado para a funcionalidade Alterar dia do vencimento da Duda Logada	

CT008 - Validar opção Menu principal do menu Fatura com cartão
    [Tags]    CT-008    ALCN-3053    vitor.galinari
    Dado que realizei uma pesquisa na duda                           ${fatura.cpf8}    ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico na opção "Menu principal" da lista
    Então visualizo um FAQ com swipe                    ${mensagem.menu_principal}
    E visualizo a lista de opções                                    @{MENU_PRINCIPAL_COM_CARTAO}

CT009 - Validar FAQ do Menu Fatura possuindo cartão de crédito
    [Tags]    CT-009    ALCN-3065    vitor.galinari
    Dado que realizei uma pesquisa na duda        ${fatura.cpf9}    ${fatura.senha}    ${fatura.pesquisar_fatura}
    Então visualizo um FAQ                        ${mensagem.menu_fatura}
    E visualizo a lista de opções                 @{MENU_INICIAL_FATURA}

CT010 - Validar fluxo Última fatura fechada no menu Segunda via fatura
    [Tags]    CT-010    ALCN-3083    vitor.galinari
    Dado que realizei uma pesquisa na duda                                      ${fatura.cpf10}    ${fatura.senha}    ${fatura.pesquisar_fatura}
    Quando clico na opção "2ª via da fatura"                                    ${mensagem.segunda_via_fatura}
    E clico em um dos meus cartões no menu 2ª via da fatura                     ${mensagem.FAQ_apos_cartao_credito}
    E clico em "Última fatura fechada"          
    Então visualizo um FAQ                                                      ${mensagem.ultima_fatura_fechada}
    E visualizo o botão "Ver fatura"
    
CT011 - Validar fluxo Ver faturas no menu Segunda via fatura
    [Tags]    CT-011    ALCN-3085    vitor.galinari
    Dado que realizei uma pesquisa na duda                                      ${fatura.cpf11}    ${fatura.senha}    ${fatura.pesquisar_fatura}
    Quando clico na opção "2ª via da fatura"                                    ${mensagem.segunda_via_fatura}
    E clico em um dos meus cartões no menu 2ª via da fatura                     ${mensagem.FAQ_apos_cartao_credito}
    E clico em "Ver meses anteriores"                                           ${mensagem.ver_meses_anteriores}
    E clico em "Ver faturas"
    Então sou direcionado para a funcionalidade de Fatura