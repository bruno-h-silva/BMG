*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${fatura}                   ${duda.fatura}
${mensagem}                 ${duda.fatura.mensagem}

*** Test Cases ***

CT001 - Validar FAQ em Pagar fatura
    [Tags]     CT-001    SZERO-859    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}    ${fatura.pesquisar_fatura}
    Quando clico em pagar fatura
    Então visualizo um FAQ	                              ${mensagem.faq_fatura}

# CT002 - Validar FAQ em Limite indisponível
#     [Tags]     CT-002    SZERO-1668    bruno.hsilva
#     Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}    ${fatura.pesquisar_fatura}
#     Quando clico em liberacao limite credito
#     E clico em limite indisponível
#     Então visualizo um FAQ	                              ${mensagem.faq_limite_indisponivel}

CT003 - Validar FAQ sem possuir cartão
    [Tags]     CT-003    SZERO-857    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${fatura.cpf_sem_cartao}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Então visualizo um FAQ	                              ${mensagem.faq_sem_cartao}

# CT004 - Validar Ver limite do cartão em Liberação do limite de crédito
#     [Tags]     CT-004    SZERO-1669    bruno.hsilva
#     Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}    ${fatura.pesquisar_fatura}
#     Quando clico em liberacao limite credito
#     E clico em "Ver limite do cartão"
#     Então visualizo o menu de Ver limite do cartão Duda Logada

CT005 - Validar Ver meus cartões sem possuir cartão
    [Tags]     CT-005    SZERO-858    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${fatura.cpf_sem_cartao}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico em ver meus cartoes
    Então sou redirecionado para a tela                   ${mensagem.tela_cartões}

CT006 - Validar FAQ em Antecipar pagamento da fatura
    [Tags]     CT-006    SZERO-866    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico em antecipar pagamento da fatura
    Então visualizo um FAQ	                              ${mensagem.faq_antecipar_pagamento_fatura}

CT007 - Validar redirecionamento Alterar dia do vencimento
    [Tags]     CT-007    SZERO-864    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}   ${fatura.pesquisar_fatura}
    Quando clico em alterar dia vencimento
    Então sou redirecionado para a funcionalidade Alterar dia do vencimento da Duda Logada	

# CT008 - Validar Alterar dia do vencimento em Pagar Fatura
#     [Tags]     CT-008    SZERO-861    bruno.hsilva
#     Dado que realizei uma pesquisa na duda                ${fatura.cpf}      ${fatura.senha}   ${fatura.pesquisar_fatura}
#     Quando clico em pagar fatura
#     E clico em alterar dia vencimento
#     Então sou redirecionado para a funcionalidade Alterar dia do vencimento da Duda Logada
