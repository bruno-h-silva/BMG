*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${dados_pessoais}				${duda.dados_pessoais}
${mensagem}				        ${duda.dados_pessoais.mensagem}	

*** Test Cases ***
CT001 - Validar faq alterar dados pessoais
    [Tags]     CT-001    SZERO-1148    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Então visualizo um FAQ	                              ${mensagem.faq}

CT002 - Validar alterar meus dados cadastrais em alterar dados pessoais
    [Tags]     CT-002    SZERO-1150    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Quando clico no botão                                 ${dados_pessoais.alterar_meus_dados_pessoais}
    Então sou redirecionado para a tela                   ${dados_pessoais.tela_alterar_dados}

CT003 - Alterar senha - Validar FAQ
    [Tags]     CT-003    SZERO-920    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    Então visualizo um FAQ                   		      ${mensagem.faq_trocar_senha}

CT004 - Alterar senha - Validar texto do Hint
    [Tags]     CT-004    SZERO-922    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                   		      ${mensagem.hint_alterar_senha}

CT005 - Validar o redirecionamento para a funcionalidade de alterar senha - usuário com cartão
    [Tags]     CT-005    SZERO-927    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${pix.cpf_com_transacoes}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    E clico em um dos meus cartões		 
	E clico em "Alterar senha agora"
	Então sou redirecionado para a tela de Digite a senha     ${pix.token_cvv}

CT006 - Validar a opção Alterar mais tarde
    [Tags]     CT-006   SZERO-938    bruno.hsilva
    Dado que realizei uma pesquisa na duda                ${pix.cpf_com_transacoes}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    E clico em um dos meus cartões		 
    E clico em "Alterar mais tarde"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.despedida_duda}
    E visualizo o botão "Falar com a Duda" 

CT007 - Validar agora não alterar senha do cartão
    [Tags]     CT-009    SZERO-1645    vinicius.franca
    Dado que realizei uma pesquisa na duda                                              ${dados_pessoais.cpf7}              ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E seleciono a opção "Agora não"                                                 
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.despedida_duda}
    E visualizo o botão "Falar com a Duda"

CT008 - Validar FAQ alterar senha do cartão sem cartão
    [Tags]     CT-008    SZERO-1641    thiago.campos
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf8}     ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    Então visualizo a mensagem    ${mensagem.nenhum_cartao}

CT009 - Validar FAQ alterar senha do cartão com cartão em preparação
    [Tags]     CT-009    SZERO-1644   vinicius.franca
    Dado que realizei uma pesquisa na duda               ${dados_pessoais.cpf_cartao_preparacao}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    Quando clico no cartão Em preparação
    Então visualizo a mensagem                           ${mensagem.cartao_bloqueado}

CT010 - Validar alterar dados cadastrais em alterar renda
    [Tags]     CT-010    SZERO-1238   bruno.hsilva
    Dado que realizei uma pesquisa na duda com token ativo                ${dados_pessoais.cpf_ct10}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_renda}
    Quando clico em "Alterar dados cadastrais"
    Então sou direcionado para a tela de atualização cadastral dentro do app

CT012 - Validar não consigo alterar meus dados em alterar dados pessoais
    [Tags]     CT-012    SZERO-2218    thiago.campos
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct12}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Quando clico em "Não consigo alterar meus dados"
    Então visualizo a FAQ                                 ${mensagem.nao_consigo_alterar}
    E visualizo as opções "Falar com atendente", "Menu inicial" e "Finalizar"

CT013 - Validar saber mais sobre o token em alterar dados pessoais
    [Tags]     CT-013    SZERO-2219    thiago.campos
    Dado que realizei uma pesquisa na duda                                        ${dados_pessoais.cpf_ct13}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Quando clico em "Saber mais sobre o token"
    Então visualizo a FAQ                                                         ${mensagem.saber_mais_token}
    E visualizo as opções "Falar com atendente", "Menu inicial" e "Finalizar"