*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${recuperar_senha}             ${duda.recuperar_senha}
${mensagem}                    ${duda.recuperar_senha.mensagem}

*** Test Cases ***
CT01 - Validar faq recuperar senha
    [Tags]     CT-001    SZERO-1330    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Então visualizo um FAQ    ${mensagem.faq}

CT02 - Validar texto hint recuperar senha
    [Tags]     CT-002    SZERO-1331    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico no hint
    Então visualizo um FAQ    ${mensagem.hint}

CT03 - Validar faq alterar senha sem cartão em recuperar senha
    [Tags]     CT-003    SZERO-1334    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_sem_cartao}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Alterar senha"
    Então visualizo um FAQ    ${mensagem.alterar_senha_cartao}

CT04 - Validar alterar senha agora em recuperar senha
    [Tags]     CT-004    SZERO-1332    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_cartao_valido}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Alterar senha"
    E clico em um dos meus cartões
    E clico em "Alterar senha agora"
    Então sou redirecionado para a tela de Ativar Token pré funcionalidade Alterar senha do cartão no app

CT05 - Validar alterar senha mais tarde em recuperar senha
    [Tags]     CT-005    SZERO-1333    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_cartao_valido}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Alterar senha"
    E clico em um dos meus cartões
    E clico em "Alterar mais tarde"
    Então finalizo minha conversa com a Duda e vejo a mensagem de despedida e o botão "Falar com a Duda"

CT06 - Validar falar com um especialista em recuperar senha
    [Tags]     CT-006    SZERO-1335    bruno.hsilva
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_cartao_valido}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Falar com um especialista"
    Então sou redirecionado a Transbordo Humano da Duda Logada    ${recuperar_senha.mensagem.transbordo}

CT07 - Validar agora não em recuperar senha
    [Tags]     CT-007    SZERO-1337    bruno.hsilva
    Dado que realizei uma pesquisa na duda            ${recuperar_senha.cpf}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em agora nao recuperar
    Então finalizo minha conversa com a Duda          ${mensagem.duda_despedida}
    E devo visualizar o botão "Falar com a Duda"
