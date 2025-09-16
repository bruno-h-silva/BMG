*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${menu_inicial}             ${duda.menu_inicial}
${mensagem}                 ${duda.menu_inicial.mensagem}

*** Test Cases ***

CT01 - Validar ver extrato da conta menu inicial com cartão
    [Tags]     CT-001    SZERO-1717    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf_ct01}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    E clico em "Ver extrato da conta" da lista
    Então visualizo a mensagem                            ${mensagem.faq_minha_conta}
    E visualizo os botões com a lista                     ${LISTA_VER_EXTRATO}

CT02 - Validar transferir menu inicial com cartão
    [Tags]     CT-002    SZERO-1718    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf_ct02}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    E clico em "Transferir" da lista
    Então visualizo a mensagem                            ${mensagem.faq_transferir}
    E visualizo os botões com a lista                     ${LISTA_TRANSFERIR}

CT03 - Validar ver resumo da conta menu inicial com cartão
    [Tags]     CT-003    SZERO-1716    vinicius.franca
    Dado que realizei uma pesquisa na duda                                ${menu_inicial.cpf_ct03}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    E clico em "Ver resumo da conta" da lista
    Então visualizo a mensagem                                            ${mensagem.faq_resumo_conta}
    E visualizo as informações de "Conta", "Cartões", e "Investimentos"
    
CT04 - Validar investir menu inicial com cartão
    [Tags]     CT-004    SZERO-1713    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                ${menu_inicial.cpf_investir}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Investir"
    Então visualizo a mensagem                                                            ${mensagem.faq_investir}
    E visualizo as opções "Quero investir", "Falar com especialista" e "Super Poup Bmg

CT05 - Validar menu inicial sem cartão
    [Tags]     CT-005    SZERO-1707    vinicius.franca
    Dado que realizei uma pesquisa na duda        ${menu_inicial.cpf_sem_cartao}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Então visualizo a lista de opções	          @{MENU_INICIAL_OPCOES}

CT06 - Validar pagar contas menu inicial com cartão
    [Tags]     CT-006    SZERO-1719    vinicius.franca
    Dado que realizei uma pesquisa na duda    	  ${menu_inicial.cpf_ct06}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    E clico em "Pagar contas" da lista
    Então visualizo um FAQ			              ${mensagem.faq}
    E visualizo a lista de opções		          @{MENU_INICIAL_OPCOES_FAQ}

CT07 - Validar cobrança indevida menu inicial com cartão
    [Tags]     CT-007    SZERO-1721    vinicius.franca
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf_ct07}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    E clico em "Cobrança indevida" da lista
    Então visualizo um FAQ			               ${mensagem.faq_cobranca_indevida}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_POS_FAQ_COBRANCA_INDEVIDA}

CT08 - Validar limite do cartão menu inicial com cartão
    [Tags]     CT-008    SZERO-1708    vinicius.franca  
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf_ct08}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Limite do cartão" da lista
    Então visualizo um FAQ			               ${mensagem.faq_limite_cartao}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_FAQ_LIMITE_CARTAO}
 
CT09 - Validar cartão menu inicial com cartão
    [Tags]     CT-009    SZERO-1709    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf_ct09}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Cartão" da lista
    Então visualizo um FAQ			               ${mensagem.faq_cartao}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_CARTAO}

CT-010 - Validar fatura menu inicial com cartão
    [Tags]     CT-010    SZERO-1710    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf_ct10}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Fatura" da lista
    Então visualizo um FAQ			               ${mensagem.faq_fatura}
    E visualizo a lista de opções		           @{MENU_INICIAL_FATURA}

CT11 - Validar minha conta menu inicial
    [Tags]     CT-011    SZERO-1711    vinicius.franca
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf_ct11}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    Então visualizo um FAQ			               ${mensagem.faq_saber_sobre_conta}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_MINHA_CONTA}

CT12 - Validar pix menu inicial com cartão
    [Tags]     CT-012    SZERO-1712    vinicius.franca
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf_ct12}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Pix" da lista
    Então visualizo um FAQ			               ${mensagem.faq_informacoes_pix}
    E visualizo a lista de opções do Pix		   @{MENU_INICIAL_OPCOES_PIX}

CT13 - Validar bloquear/desbloquear cartão menu inicial com cartão
    [Tags]     CT-013    SZERO-1714    vinicius.franca
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Cartão" da lista
    E clico em "Bloquear/desbloquear cartão" da lista
    Então visualizo um FAQ			               ${mensagem.faq_escolha_opcao}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_POS_FAQ_DESBLOQUEAR_CARTAO}

CT14 - Validar gerar boleto depósito menu inicial com cartão
    [Tags]    CT-014    SZERO-1720    thiago.campos
    Dado que realizei uma pesquisa na duda         ${menu_inicial.cpf_ct14}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta" da lista
    E clico na opção "Gerar boleto depósito"
    Então visualizo a FAQ                          ${mensagem.faq_valor_deposito}
    E visualizo a lista de valores possíveis