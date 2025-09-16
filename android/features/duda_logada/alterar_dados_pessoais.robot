*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${dados_pessoais}				${duda.dados_pessoais}
${mensagem}				        ${duda.dados_pessoais.mensagem}	

*** Test Cases ***
CT001 - Validar faq alterar dados pessoais
    [Tags]     CT-001    SZERO-906    leonardo.mesquita
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct1}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Então visualizo um FAQ	                              ${mensagem.faq}        

CT002 - Validar alterar meus dados cadastrais em alterar dados pessoais
    [Tags]     CT-002    SZERO-917    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct2}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    Então visualizo um FAQ                   		      ${mensagem.faq_trocar_senha}

CT003 - Alterar senha - Validar texto do Hint
    [Tags]     CT-003    SZERO-921    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct3}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ                   		      ${mensagem.hint_alterar_senha}

CT004 - Validar o redirecionamento para a funcionalidade de alterar senha - usuário com cartão
    [Tags]     CT-004    SZERO-923    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct4}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    E clico em um dos meus cartões		 
	E clico em "Alterar senha agora"
	Então sou redirecionado para a tela de Digite a senha 

CT005 - Validar a opção Alterar mais tarde
    [Tags]     CT-005    SZERO-934    eduardo.bazevedo
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct5}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    E clico em um dos meus cartões		 
    E clico em "Alterar mais tarde"
    Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"    ${mensagem.despedida_duda}
    E visualizo o botão "Falar com a Duda"

CT006 - Validar FAQ alterar senha do cartão sem cartão
    [Tags]     CT-006    SZERO-1640    thiago.campos
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct6}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    Então visualizo a mensagem    ${mensagem.nenhum_cartao}

CT007 - Validar FAQ alterar senha do cartão com cartão em preparação
    [Tags]     CT-007    SZERO-1643   vinicius.franca
    Dado que realizei uma pesquisa na duda               ${dados_pessoais.cpf_ct7}      ${dados_pessoais.senha}   ${dados_pessoais.alterar_senha}
    E clico em "Alterar senha do cartão"
    Quando clico no cartão Em preparação
    Então visualizo a mensagem                           ${mensagem.cartao_bloqueado}

CT008 - Validar quero alterar meus dados em alterar dados pessoais
    [Tags]     CT-008    SZERO-2214    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct8}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Quando clico em "Quero alterar meus dados"
    Então sou direcionado para a tela de Atualização Cadastral dentro do app Bmg

CT009 - Validar não consigo alterar meus dados em alterar dados pessoais
    [Tags]     CT-009    SZERO-2216    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${dados_pessoais.cpf_ct9}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Quando clico em "Não consigo alterar meus dados"
    Então visualizo a FAQ                                 ${mensagem.nao_consigo_alterar}

CT010 - Validar saber mais sobre o token em alterar dados pessoais
    [Tags]     CT-010    SZERO-2215    vinicius.franca
    Dado que realizei uma pesquisa na duda                                        ${dados_pessoais.cpf_ct10}      ${dados_pessoais.senha}   ${dados_pessoais.pesquisar_alterar_dados}
    Quando clico em "Saber mais sobre o token"
    Então visualizo a FAQ                                                         ${mensagem.saber_mais_token}
    E visualizo as opções "Falar com atendente", "Menu inicial" e "Finalizar"
