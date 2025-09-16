*** Settings ***
Resource    ../../resources/base.robot
Resource    ../../Steps/onboarding.robot

Test Setup        Open App 
Test Teardown     Close App

*** Variables *** 
${ver_opcoes}                  ${duda.ver_opcoes}
${mensagem}                    ${duda.ver_opcoes.mensagem}

*** Test Cases ***
CT01 - Validar redirecionamento menu de Limites dos Cartões
    [Tags]    CT-001    SZERO-1652    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_ct01}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Limites dos Cartões"
    Então visualizo a mensagem    ${mensagem.limite_cartoes}

CT02 - Validar Validar redirecionamento menu de Melhor dia de compra dos Cartões
    [Tags]    CT-002    SZERO-1653    thiago.campos
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_ct02}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Melhor dia de compra dos Cartões"
    Então visualizo a mensagem de melhor dia de compra

CT03 - Validar redirecionamento menu de Pagar Conta
    [Tags]    CT-003    SZERO-1646   eduardo.bazevedo
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_ct03}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botao "Pagar Conta"
    Então sou redirecionado para a funcionalidade Pagar Conta da Duda Logada
 
CT04 - Validar redirecionamento menu de Fatura do cartão
    [Tags]    CT-004    SZERO-1655    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_ct04}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botao "Fatura do cartão"
    Então sou redirecionado para a funcionalidade Fatura do cartão da Duda Logada    ${mensagem.fatura_cartao}

CT05 - Validar redirecionamento menu de Fazer transferência
    [Tags]    CT-005    SZERO-1647    vinicius.franca
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_ct05}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Fazer transferência"
    Então visualizo a mensagem                                   ${mensagem.fazer_transferencia}

CT06 - Validar redirecionamento menu de Saldos dos meus investimentos
    [Tags]    CT-006    SZERO-1651    vinicius.franca
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_ct06}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Saldo dos meus investimentos"
    Então visualizo a mensagem                                    ${mensagem.saldo_investimentos}

CT07 - Validar redirecionamento menu de Extrato da conta corrente
    [Tags]    CT-007    SZERO-1649    vinicius.franca
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_ct07}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Extrato da conta corrente"
    Então visualizo a mensagem                                    ${mensagem.conta_corrente}

CT08 - Validar redirecionamento menu de Consultar saldo
    [Tags]    CT-008    SZERO-1648    bruna.aribeiro
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_ct08}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Consultar saldo"
    Então visualizo o saldo da conta corrente

CT09 - Validar redirecionamento menu de Extrato do cartão
    [Tags]    CT-009    SZERO-1654    bruna.aribeiro
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_ct09}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Extrato do cartão"
    Então visualizo o extrato cartão

CT10 - Validar redirecionamento menu de Fazer um investimento
    [Tags]    CT-010    SZERO-1650    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_ct10}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botao "Fazer um investimento"
    Então sou redirecionado para a funcionalidade de investimentos