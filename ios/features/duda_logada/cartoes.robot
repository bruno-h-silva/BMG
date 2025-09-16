*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${cartoes}                  ${duda.cartoes}
${mensagem}                 ${duda.cartoes.mensagem}
${url}                      ${duda.cartoes.url}

*** Test Cases ***
CT01 - Validar FAQ cartão adicional ainda não chegou
    [Tags]     CT-001    SZERO-847    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}    ${cartoes.pesquisar_cartao}
    Quando clico em pedir cartao adicional
    E seleciono a opção "Cartão adicional não chegou" 
    Então visualizo um FAQ	                              ${mensagem.mensagem_faq}	

CT02 - Validar Falar com atendente cartão adicional ainda não chegou
    [Tags]     CT-002    SZERO-848    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}    ${cartoes.pesquisar_cartao}
    Quando clico em pedir cartao adicional
    E seleciono a opção "Cartão adicional não chegou"
    E seleciono a opção "Falar com atendente" 
    Então sou direcionado para a funcionalidade de Transbordo Humano com as opções: "Continuar atendimento" e "Agora não"
 
CT03 - Validar cartão adicional ainda não chegou - Menu de cartões
    [Tags]     CT-003    SZERO-849    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_cartao_ativo}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando clico em pedir cartao adicional
    E seleciono a opção "Cartão adicional não chegou"
    E clico em menu de cartoes
    Então visualizo o menu anterior de cartões

CT04 - Validar FAQ pedir cartão adicional com conta que não tem nenhum cartão elegível para cartão adicional
    [Tags]     CT-004    SZERO-853    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_sem_cartao_adicional}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    Então visualizo a FAQ "cartao adicional"              ${mensagem.mensagem_cartao_indisponivel}

CT05 - Validar pedir cartão adicional - Menu de cartões
    [Tags]     CT-005    SZERO-851    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    E clico em menu de cartoes
    Então visualizo o menu anterior de cartões

CT06 - Validar pedir cartão adicional - Quero solicitar
    [Tags]     CT-006    SZERO-852    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    E clico em quero solicitar
    Então sou redirecionado para a tela                   ${mensagem.nao_solicitou_cartao_ainda}

CT07 - Validar FAQ pedir cartão adicional com cliente que não possui cartão
    [Tags]     CT-007    SZERO-855    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_sem_cartao}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
	Então sou redirecionado para a tela                   ${mensagem.cliente_sem_cartao}

CT08 - Validar Ir para a home de cartões - pedir cartão adicional com cliente que não possui cartão
    [Tags]     CT-008    SZERO-711    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf_sem_cartao}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando seleciono a opção do menu Pedir cartão adicional
    E clico em ir para home de cartoes
    Então sou redirecionado para a tela         ${mensagem.tela_menu_cliente_sem_cartao}

CT09 - Validar redirecionamento site Ver sobre benefícios
    [Tags]     CT-009    SZERO-850    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.pesquisar_cartao}
    Quando clico em pedir cartao adicional
    E seleciono a opção "Ver sobre benefícios"
    Então sou redirecionado para a url                    ${cartoes.url}

CT10 - Validar faq informações do cartão
    [Tags]     CT-010    SZERO-1311    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Então visualizo um FAQ                                ${mensagem.informacoes_cartao_faq}

CT11 - Validar texto hint informações do cartão
    [Tags]     CT-011    SZERO-1312    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Quando clico no hint
    Então visualizo um FAQ que da 4 dicas sobre cartão de crédito e débito para não cair em fraudes

CT12 - Validar ir para a área de cartões em informações do cartão
    [Tags]     CT-012    SZERO-1313    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Quando clico "Ir para área de cartões"
    Então sou redirecionado para a Home de cartões

CT13 - Validar mais informações sobre cartão
    [Tags]     CT-013    SZERO-1314    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${cartoes.cpf}      ${cartoes.senha}      ${cartoes.informacoes_cartao}
    Quando clico "Mais informações sobre meus cartões"
    Então sou redirecionado para o menu de cartões da Duda Logada

CT14 - Validar ver cartão virtual com cartão de débito e crédito
    [Tags]     CT-014    SZERO-1839           vinicius.franca
    Dado que realizei uma pesquisa na duda                    ${cartoes.cpf_cartao_virtual}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico em "Ver cartão virtual"                  
    Então sou redirecionado para a tela                       ${cartoes.tela_cartao_virtual}

CT15 - Validar falar pelo Whatsapp cartão virtual com cartão bloqueado por senha incorreta
    [Tags]     CT-015    SZERO-1730    vinicius.franca
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_cartao_bloqueado_senha}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico em "Falar pelo WhatsApp"
    Então a Duda me redireciona para a URL   	          ${mensagem.url_whatsapp}

CT16 - Validar desbloquear cartão virtual com cartão bloqueado por perda ou roubo
    [Tags]     CT-016    SZERO-1729    vinicius.franca
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_cartao_bloqueado}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico em "Desbloquear cartão"
    Então sou redirecionado para a tela       	      ${cartoes.tela_debloqueio}

CT17 - Validar faq cartão virtual com cartão bloqueado por perda ou roubo
    [Tags]     CT-017    SZERO-1727    vinicius.franca
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_cartao_bloqueado}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo a mensagem                        ${mensagem.cartao_bloqueado}

CT18 - Validar pedir 2º via do cartão virtual com cartão bloqueado por perda ou roubo
    [Tags]     CT-018    SZERO-1728    vinicius.franca
    Dado que realizei uma pesquisa na duda    	           ${cartoes.cpf_cartao_bloqueado_senha2}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico em "Pedir 2ª via do cartão"
    Então sou redirecionado para a tela       	      ${mensagem.bloq_roubo}

CT19 - Validar faq melhor dia de compra dos cartões sem cartão
    [Tags]     CT-019    SZERO-1218    bruno.hsilva
    Dado que realizei uma pesquisa na duda    	           ${cartoes.cpf_ct19}    ${cartoes.senha}    ${cartoes.pesquisar_melhor_dia_compra}
    Então visualizo a FAQ                                  ${mensagem.sem_cartao}

CT20 - Validar faq cartão virtual sem cartão
    [Tags]     CT-020    SZERO-1724    bruno.hsilva
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct20}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo a FAQ                                  ${mensagem.faq_cartao_virtual}

CT21 - Validar saber mais cartão virtual sem cartão
    [Tags]     CT-021    SZERO-1722    bruno.hsilva
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct21}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico em "Saber mais"
    Então a Duda me redireciona para a URL    ${mensagem.url_institucional}

CT22 - Validar faq cartão virtual com cartão bloqueado temporariamente
    [Tags]     CT-022    SZERO-2211    bruno.hsilva
    Dado que realizei uma pesquisa na duda    	      ${cartoes.cpf_ct22}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Então visualizo a FAQ         ${mensagem.faq_cartao_temporariamente_bloqueado}

CT23 - Validar solicitar cartão de crédito cartão virtual sem cartão
    [Tags]     CT-023    SZERO-1723    thiago.campos
    Dado que realizei uma pesquisa na duda    ${cartoes.cpf_ct23}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando seleciono a opção “Solicitar cartão de crédito”
    Então sou redirecionado para a Home de Cartões do app

CT24 - Validar saber mais cartão virtual com cartão de débito e crédito
    [Tags]     CT-024    SZERO-1842    thiago.campos
    Dado que realizei uma pesquisa na Duda    ${cartoes.cpf_ct24}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico na opção "Saber mais" da lista
    Então a Duda me redireciona para a url    ${cartoes.url_cartao_sem_anuidade}

CT25 - Validar ver mais cartões cartão virtual com cartão de débito e crédito
    [Tags]     CT-025    SZERO-1841   bruno.hsilva
    Dado que realizei uma pesquisa na Duda    ${cartoes.cpf_ct25}    ${cartoes.senha}    ${cartoes.pesquisar_cartao_virtual}
    Quando clico na opção "Ver mais sobre cartões" da lista
    Então visualizo a FAQ         ${mensagem.faq_saber_sobre_conta}
