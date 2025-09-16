*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${cartoes}                  ${duda.cartoes}
${mensagem}                 ${duda.cartoes.mensagem}

*** Test Cases ***
CT01 - Validar FAQ cartão adicional ainda não chegou
    [Tags]     CT-001    SZERO-702    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct01}      ${cartoes.senha}    ${cartoes.pesquisar_cartao}
    Quando clico no botão                                 ${cartoes.pedir_cartao_adicional}
    E seleciono a opção "Cartão adicional não chegou"    
    Então visualizo um FAQ	                              ${mensagem.mensagem_faq}	
    E visualizo as opções "Falar com atendente", "Menu de cartões", "Menu inicial" e "Finalizar"

CT02 - Validar Falar com atendente cartão adicional ainda não chegou
    [Tags]     CT-002    SZERO-703    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct02}      ${cartoes.senha}    ${cartoes.pesquisar_cartao}
    Quando clico no botão                                 ${cartoes.pedir_cartao_adicional}
    E seleciono a opção "Cartão adicional não chegou"
    E seleciono a opção "Falar com atendente" 
    Então sou direcionado para a funcionalidade de Transbordo Humano com as opções: "Continuar atendimento" e "Agora não"
 
CT03 - Validar cartão adicional ainda não chegou - Menu de cartões
    [Tags]     CT-003    SZERO-704    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct03}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando clico nos botões                               ${cartoes.pedir_cartao_adicional}         ${cartoes.cartao_adicional_nao_chegou}
    E clico no botão                                      ${cartoes.menu_de_cartoes}
    Então visualizo o menu anterior de cartões

CT05 - Validar pedir cartão adicional - Menu de cartões
    [Tags]     CT-005    SZERO-706    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct05}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    E clico no botão                                      ${cartoes.menu_de_cartoes}
    Então visualizo o menu anterior de cartões
 
CT06 - Validar pedir cartão adicional - Quero solicitar
    [Tags]     CT-006    SZERO-707    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct06}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    E clico no botão                                      ${cartoes.quero_solicitar}
    Então sou redirecionado para a tela                   ${mensagem.nao_solicitou_cartao_ainda}

CT07 - Validar FAQ pedir cartão adicional com cliente que não possui cartão
    [Tags]     CT-007    SZERO-710    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct07}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
	Então sou redirecionado para a tela                   ${mensagem.cliente_sem_cartao}
	E visualizo as opções "Ir para a home de cartões", Menu de cartões", "Menu principal" e "Finalizar" 
 
CT08 - Validar Ir para a home de cartões - pedir cartão adicional com cliente que não possui cartão
    [Tags]     CT-008    SZERO-711    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct08}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    E clico no botão                            ${cartoes.ir_para_home_cartoes}
    Então sou redirecionado para a tela         ${mensagem.tala_menu_cliente_sem_cartao}

CT09 - Validar redirecionamento site Ver sobre benefícios
    [Tags]     CT-009    SZERO-705    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct09}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando clico no botão                                 ${cartoes.pedir_cartao_adicional} 
    E seleciono a opção "Ver sobre benefícios"
    Então sou redirecionado para a url                    ${cartoes.url}

CT10 - Validar faq informações do cartão
    [Tags]     CT-010    SZERO-1046    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct10}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Então visualizo a FAQ explicando informações do cartão

CT11 - Validar texto hint informações do cartão
    [Tags]     CT-011    SZERO-1048    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct11}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Quando clico no hint
    Então visualizo o Hint Cartões de crédito e débito

CT12 - Validar ir para a área de cartões em informações do cartão
    [Tags]     CT-012    SZERO-1049    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct12}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Quando clico "Ir para área de cartões"
    Então sou redirecionado para a Home de cartões

CT13 - Validar mais informações sobre cartão
    [Tags]     CT-013    SZERO-1050    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct13}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Quando clico "Mais informações sobre meus cartões"
    Então sou redirecionado para o menu de cartões da Duda Logada

CT14 - Validar ver mais cartões cartão virtual com cartão de débito e crédito
    [Tags]     CT-014    SZERO-1674    vinicius.franca
    Dado que realizei uma pesquisa na duda                     ${cartoes.cpf_ct14}     ${cartoes.senha}      ${cartoes.pesquisar_cartao_virtual}
    Quando clico na opção "Ver mais sobre cartões" da lista
    Então visualizo a mensagem                                 ${mensagem.faq_gostaria_de_fazer}

CT15 - Validar saber mais cartão virtual com cartão de débito e crédito
    [Tags]     CT-015    SZERO-1675    vinicius.franca
    Dado que realizei uma pesquisa na duda                     ${cartoes.cpf_ct15}     ${cartoes.senha}      ${cartoes.pesquisar_cartao_virtual}
    Quando clico na opção "Saber mais" da lista
    Então sou redirecionado para a url                         ${cartoes.url_cartao_sem_anuidade}

CT16 - Validar faq cartão virtual sem cartão
    [Tags]     CT-016    SZERO-1683    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct16}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo a mensagem    ${mensagem.sem_cartao_virtual}

CT17 - Validar solicitar cartão de crédito cartão virtual sem cartão
    [Tags]     CT-017    SZERO-1684    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct17}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando seleciono a opção “Solicitar cartão de crédito”
    Então sou redirecionado para a Home de Cartões do app

CT18 - Validar saber mais cartão virtual sem cartão
    [Tags]     CT-018    SZERO-1685    thiago.campos
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_ct18}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando seleciono a opção “Saber mais”
    Então sou redirecionado para a url    ${cartoes.url_cartao_sem_anuidade}

CT19 - Validar ver cartão virtual com cartão de débito e crédito
    [Tags]     CT-019    SZERO-1672    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    ${cartoes.cpf_ct19}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico no botão                     ${cartoes.ver_cartao_virtual}
    Então sou redirecionado para a tela       ${cartoes.tela_cartao_virtual}

CT20 - Validar faq cartão virtual com cartão de débito e crédito
    [Tags]     CT-020    SZERO-1673    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    ${cartoes.cpf_ct20}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo um FAQ		              ${mensagem.faq_cartao_virtual}

CT21 - Validar falar pelo Whatsapp cartão virtual com cartão bloqueado por senha incorreta
    [Tags]     CT-021    SZERO-1679    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct21}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico no botão                     	      ${cartoes.falar_whatsapp}
    Então sou redirecionado para a url    	          ${mensagem.url_whatsapp}

CT22 - Validar desbloquear cartão virtual com cartão bloqueado por perda ou roubo
    [Tags]     CT-022    SZERO-1682    leonardo.mesquita
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct22}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico no botão com Swipe                    	      ${cartoes.desloquear_cartao}
    Então sou redirecionado para a tela       	      ${cartoes.tela_desbloqueio}

CT23 - Validar faq cartão virtual com cartão bloqueado por perda ou roubo
    [Tags]     CT-023    SZERO-1680    thiago.campos
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct23}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo a mensagem    ${mensagem.cartao_bloqueado}

CT24 - Validar pedir 2º via do cartão virtual com cartão bloqueado por perda ou roubo
    [Tags]     CT-024    SZERO-1681    thiago.campos
    Dado que realizei uma pesquisa na duda    	           ${cartoes.cpf_ct24}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando seleciono a opção "Pedir 2° via do cartão"
    Então sou direcionado para a home de cartões dentro do app com cartão bloqueado

CT25 - Validar faq cartão virtual com cartão bloqueado temporariamente
    [Tags]     CT-025    SZERO-1677    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct25}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo um FAQ		                      ${mensagem.faq_cartao_virtual_bloqueado}

CT26 - Validar faq cartão virtual com cartão bloqueado por senha incorreta
    [Tags]     CT-026    SZERO-1678    bruna.aribeiro
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct26}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo um FAQ		                      ${mensagem.faq_cartao_bloqueado_seguranca}

CT27 - Validar ver mais sobre cartões cartão virtual com cartão de débito
    [Tags]     CT-027    SZERO-1676    vinicius.franca
    Dado que realizei uma pesquisa na duda                     ${cartoes.cpf_ct27}     ${cartoes.senha}      ${cartoes.pesquisar_cartao_virtual}
    Quando clico na opção "Ver mais sobre cartões" da lista
    Então visualizo um FAQ                                     ${mensagem.faq_saber_sobre_conta}
