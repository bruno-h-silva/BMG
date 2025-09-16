*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${menu_inicial}             ${duda.menu_inicial}
${mensagem}                 ${duda.menu_inicial.mensagem}

*** Test Cases ***

CT01 - Validar ver extrato da conta menu inicial com cartão
    [Tags]     CT-001    SZERO-1702    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    E clico em "Ver extrato da conta" da lista
    Então visualizo a mensagem                            ${mensagem.faq_minha_conta}
    E visualizo os botões com a lista                     ${LISTA_VER_EXTRATO}

CT02 - Validar transferir menu inicial com cartão
    [Tags]     CT-002    SZERO-1703    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf2}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    E clico em "Transferir" da lista
    Então visualizo a mensagem                            ${mensagem.faq_transferir}
    E visualizo os botões com a lista                     ${LISTA_TRANSFERIR}

CT03 - Validar ver resumo da conta menu inicial com cartão
    [Tags]     CT-003    SZERO-1701    vinicius.franca
    Dado que realizei uma pesquisa na duda                                ${menu_inicial.cpf3}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    E clico em "Ver resumo da conta" da lista
    Então visualizo a mensagem                                            ${mensagem.faq_resumo_conta}
    E visualizo as informações de "Conta", "Cartões", e "Investimentos"

CT04 - Validar investir menu inicial com cartão
    [Tags]     CT-004    SZERO-1698    vinicius.franca
    Dado que realizei uma pesquisa na duda                                                ${menu_inicial.cpf_investir}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Investir"
    Então visualizo a mensagem                                                            ${mensagem.faq_investir}
    E visualizo as opções "Quero investir", "Falar com especialista" e "Super Poup Bmg

CT05 - Validar menu inicial sem cartão
    [Tags]     CT-005    SZERO-1687    leonardo.mesquita
    Dado que realizei uma pesquisa na duda        ${menu_inicial.cpf_sem_cartao}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Então visualizo a lista de opções	          @{MENU_INICIAL_OPCOES}

CT06 - Validar pagar contas menu inicial com cartão
    [Tags]     CT-006    SZERO-1704    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    	  ${menu_inicial.cpf6}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    E clico em "Pagar contas" da lista
    Então visualizo a FAQ			              ${menu_inicial.mensagem.faq_pagar_contas}
    E visualizo a lista de opções		          @{MENU_INICIAL_OPCOES_POS_FAQ}

CT07 - Validar cobrança indevida menu inicial com cartão
    [Tags]     CT-007    SZERO-1706    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf7}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    E clico em "Cobrança indevida" da lista
    Então visualizo a FAQ			               ${mensagem.faq_cobranca_indevida}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_POS_FAQ_COBRANCA_INDEVIDA}

CT08 - Validar limite do cartão menu inicial com cartão
    [Tags]     CT-008    SZERO-1693    eduardo.bazevedo    
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf8}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Limite do cartão"
    Então visualizo a FAQ			               ${mensagem.faq_limite_cartao}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_FAQ_LIMITE_CARTAO}
 
CT09 - Validar cartão menu inicial com cartão
    [Tags]     CT-009    SZERO-1694    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf9}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Cartão" da lista
    Então visualizo a FAQ			               ${mensagem.faq_cartao}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_CARTAO}

CT-010 - Validar fatura menu inicial com cartão
    [Tags]     CT-010    SZERO-1695    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${menu_inicial.cpf10}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Fatura"
    Então visualizo a FAQ			               ${mensagem.faq_fatura}
    E visualizo a lista de opções		           @{MENU_INICIAL_FATURA}

CT11 - Validar minha conta menu inicial
    [Tags]     CT-011    SZERO-1696    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf11}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    Então visualizo a FAQ			               ${mensagem.faq_saber_sobre_conta}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_MINHA_CONTA}

CT12 - Validar pix menu inicial com cartão
    [Tags]     CT-012    SZERO-1697    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf12}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Pix" da lista
    Então visualizo a FAQ			               ${mensagem.faq_informacoes_pix}
    E visualizo a lista de opções do Pix		   @{MENU_INICIAL_OPCOES_PIX}

CT13 - Validar bloquear/desbloquear cartão menu inicial com cartão
    [Tags]     CT-013    SZERO-1699    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    	   ${menu_inicial.cpf}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Cartão" da lista
    E clico em "Bloquear/desbloquear cartão" da lista
    Então visualizo a FAQ			               ${mensagem.faq_escolha_opcao}
    E visualizo a lista de opções		           @{MENU_INICIAL_OPCOES_POS_FAQ_DESBLOQUEAR_CARTAO}

CT14 - Validar gerar boleto depósito menu inicial com cartão
    [Tags]    CT-014    SZERO-1705    riam.capibaribe
    Dado que realizei uma pesquisa na duda         ${menu_inicial.cpf14}    ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Minha conta"
    E clico na opção "Gerar boleto depósito"
    Então visualizo a FAQ                          ${mensagem.faq_valor_deposito}
    E visualizo a lista de valores possíveis       ${LISTA_VALORES_BOLETO}

CT15 - Validar rastreio de entrega cartão menu inicial com cartão
    [Tags]     CT-015    SZERO-1700    eduardo.bazevedo    
    Dado que realizei uma pesquisa na duda                 ${menu_inicial.cpf15}           ${menu_inicial.senha}    ${menu_inicial.pesquisa}
    Quando clico na opção "Cartão"
    E clico na opção "Rastreio de entrega" 
    Então visualizo a FAQ			                       ${mensagem.faq_cartao_consultar_envio} 
    E visualizo as informações dos cartões                 ${duda.cartoes.bmg_multi}        ${menu_inicial.cartao_final_9754}
    E posso selecionar algum para continuar o fluxo