*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${recuperar_senha}             ${duda.recuperar_senha}
${mensagem}                    ${duda.recuperar_senha.mensagem}

*** Test Cases ***
CT01 - Validar faq recuperar senha
    [Tags]     CT-001    SZERO-1009    thiago.campos
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_ct01}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Então visualizo um FAQ    ${mensagem.faq}

CT02 - Validar texto hint recuperar senha
    [Tags]     CT-002    SZERO-1010    thiago.campos
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_ct02}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico no hint da Duda
    Então visualizo um FAQ    ${mensagem.hint}

CT03 - Validar faq alterar senha sem cartão em recuperar senha
    [Tags]     CT-003    SZERO-1013    thiago.campos
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_ct03}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Alterar senha"
    Então visualizo um FAQ    ${mensagem.alterar_senha_cartao}

CT04 - Validar alterar senha agora em recuperar senha
    [Tags]     CT-004    SZERO-1011    thiago.campos
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_ct04}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Alterar senha"
    E clico no cartão para recuperar senha
    E clico em "Alterar senha agora"
    Então sou redirecionado para a tela de Ativar Token pré funcionalidade Alterar senha do cartão no app

CT05 - Validar alterar senha mais tarde em recuperar senha
    [Tags]     CT-005    SZERO-1012    thiago.campos
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_ct05}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Alterar senha"
    E clico no cartão para recuperar senha
    E clico em "Alterar mais tarde"
    Então finalizo minha conversa com a Duda          ${mensagem.duda_despedida}
    E devo visualizar o botão "Falar com a Duda"

CT06 - Validar falar com um especialista em recuperar senha
    [Tags]     CT-006    SZERO-1014    thiago.campos
    Dado que realizei uma pesquisa na duda    ${recuperar_senha.cpf_ct06}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico em "Falar com um especialista"
    Então sou redirecionado a Transbordo Humano da Duda Logada    ${recuperar_senha.mensagem.transbordo}

CT07 - Validar agora não em recuperar senha
    [Tags]     CT-007    SZERO-1336    vinicius.franca
    Dado que realizei uma pesquisa na duda            ${recuperar_senha.cpf_ct07}    ${recuperar_senha.senha}    ${recuperar_senha.pesquisar}
    Quando clico na opção "Agora não"                 ${recuperar_senha.agora_nao}
    Então finalizo minha conversa com a Duda          ${mensagem.duda_despedida}
    E devo visualizar o botão "Falar com a Duda"
