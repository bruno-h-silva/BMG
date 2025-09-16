*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables *** 
${ver_opcoes}                  ${duda.ver_opcoes}
${mensagem}                    ${duda.ver_opcoes.mensagem}

*** Test Cases ***

CT01 - Validar redirecionamento menu de Limites dos Cartões
    [Tags]    CT-001    SZERO-1660    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_ct1}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico na opção "Limites dos Cartões" da lista
    Então visualizo a mensagem    ${mensagem.limite_cartoes}

CT02 - Validar redirecionamento menu de Melhor dia de compra dos Cartões
    [Tags]    CT-002    SZERO-1659    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_ct2}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Melhor dia de compra dos Cartões"
    Então visualizo a mensagem    ${mensagem.melhor_dia_compra}

CT03 - Validar redirecionamento menu de Pagar Conta
    [Tags]    CT-003    SZERO-1656   bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf_com_limite}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico na opção "Pagar Conta" da lista
    Então sou redirecionado para a funcionalidade Pagar Conta da Duda Logada
 
CT04 - Validar redirecionamento menu de Fatura do cartão
    [Tags]    CT-004    SZERO-16557    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${ver_opcoes.cpf}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar} 
    Quando clico no botao "Fatura do cartão"
    Então sou redirecionado para a funcionalidade Fatura do cartão da Duda Logada    ${mensagem.fatura_cartao}

CT05 - Validar redirecionamento menu de Fazer transferência
    [Tags]    CT-005    SZERO-1665    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Fazer transferência"
    Então visualizo a mensagem                                   ${mensagem.fazer_transferencia}

CT06 - Validar redirecionamento menu de Saldos dos meus investimentos
    [Tags]    CT-006    SZERO-1661    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Saldo dos meus investimentos"
    Então visualizo a mensagem                                    ${mensagem.saldo_investimentos}

CT07 - Validar redirecionamento menu de Extrato da conta corrente
    [Tags]    CT-007    SZERO-1663    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Extrato da conta corrente"
    Então visualizo a mensagem                                    ${mensagem.conta_corrente}

CT08 - Validar redirecionamento menu de Consultar saldo
    [Tags]    CT-008    SZERO-1664    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Consultar saldo"
    Então visualizo a mensagem                                    ${mensagem.consultar_saldo}

CT09 - Validar redirecionamento menu de Extrato do cartão
    [Tags]    CT-009    SZERO-1658    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar}
    Quando clico no botão "Extrato do cartão"
    Então visualizo a mensagem                                    ${mensagem.extrato_cartao}

CT10 - Validar redirecionamento menu de Fazer um investimento
    [Tags]    CT-010    SZERO-1662    bruno.hsilva
    Dado que realizei uma pesquisa na duda                        ${ver_opcoes.cpf_invest}    ${ver_opcoes.senha}    ${ver_opcoes.pesquisar} 
    Quando clico no botao "Fazer um investimento"
    Então sou redirecionado para a funcionalidade Investimentos da Duda Logada     ${mensagem.faq_investimentos}
