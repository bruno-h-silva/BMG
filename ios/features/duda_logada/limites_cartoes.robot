*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${limites_cartoes}                  ${duda.limites_cartoes}
${mensagem}                         ${duda.limites_cartoes.mensagem}

*** Test Cases ***
CT01 - Validar faq limites da conta em limites dos cartões
    [Tags]     CT-001    SZERO-2282    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct01}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico em "Outros Limites" da lista
    Então visualizo um FAQ	                              ${mensagem.limites_da_conta}	

CT02 - Validar texto hint limites da conta em limites dos cartões
    [Tags]     CT-002    SZERO-2283    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct02}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico em "Limites da conta" da lista
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ	                              ${mensagem.limites_da_conta_hint}

CT03 - Validar ver minha cesta de serviços em limites dos cartões
    [Tags]     CT-003    SZERO-2284    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct03}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico em "Limites da conta" da lista
    E clico em "Ver minha cesta de serviços" da lista
    Então sou redirecionado para a tela                   ${mensagem.tela_cesta_de_serviços}

CT04 - Validar dúvidas frequentes limites da conta em limites dos cartões
    [Tags]     CT-004    SZERO-2285    vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct04}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico em "Limites da conta" da lista
    E clico no botão "Dúvidas frequentes" com swipe lateral
    Então sou redirecionado para a tela                   ${mensagem.tela_ajuda}

CT05 - Validar limites do pix limites da conta em limites dos cartões
    [Tags]     CT-005    SZERO-2286   vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct05}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico em "Limites da conta" da lista
    E clico no botão "Limites do Pix" com swipe lateral
    Então sou redirecionado para a tela                   ${mensagem.tela_limites_pix}

CT06 - Validar faq extratos cartão disponível sem fatura em aberto em limites dos cartões
    [Tags]     CT-006    SZERO-2313      vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct06}     ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico no botão "Extratos" com swipe lateral
    E clico em "Ver extrato do cartão" da lista
    E clico no botão "Cartões" com swipe lateral
    Então visualizo a FAQ                                 ${mensagem.fatura_sem_transacoes}

# CT07 - Validar faq limite indisponível sem fatura em limites dos cartões
#     [Tags]     CT-007    SZERO-2271      vinicius.franca
#     Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct07}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
#     Quando clico em "Limite indisponível"
#     Então visualizo a FAQ                                ${mensagem.sem_cartao_ativo}
#     E visualizo as opções "Ver meus cartões", "Menu inicial" e "Finalizar"

# CT08 - Validar ver meu cartões limite indisponível sem fatura em limites dos cartões
#     [Tags]     CT-008    SZERO-2272      vinicius.franca
#     Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct08}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
#     Quando clico em "Limite indisponível"
#     E clico na opção "Ver meus cartões" da lista
#     Então sou direcionado para a home de cartões dentro do App

# CT09 - Validar cancelar extrato da conta em limites dos cartões
#     [Tags]     CT-009    SZERO-2273      vinicius.franca
#     Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct09}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
#     Quando clico em "Outros Limites"
#     E clico no botão "Extrato da conta" com swipe lateral
#     E clico no botão "Cancelar" com swipe lateral
#     Então visualizo a FAQ                                ${mensagem.cancelar_consulta_extrato}
#     E visualizo a lista de opções                        @{MENU_INICIAL_OPCOES}

CT10 - Validar futuros extrato da conta em limites dos cartões
    [Tags]     CT-010    SZERO-2276      vinicius.franca
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct10}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico no botão "Extrato da conta" com swipe lateral
    E clico no botão "Futuro" com swipe lateral
    Então visualizo a FAQ                                ${mensagem.extrato_pronto}

CT11 - Validar faq limites dos cartões
    [Tags]     CT-011    SZERO-2279      vinicius.franca
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct11}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Então visualizo a FAQ                                ${mensagem.limites_cartoes}
    E visualizo a lista de opções                        @{LISTA_OPCOES_LIMITES_CARTOES} 

CT12 - Validar faq solicitar aumento de limite sem cartão em limites dos cartões
    [Tags]     CT-012    SZERO-2281     bruno.hsilva
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct12}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Solicitar aumento de limite"
    Então visualizo a FAQ                              ${mensagem.sem_cartao_vinculado}

CT13 - Validar cancelar depósito na conta em limites dos cartões
    [Tags]     CT-013    SZERO-2287     bruno.hsilva
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct13}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico na opção "Limites da conta" da lista
    E clico no botão "Depósito na Conta" com swipe lateral
    E clico no botão "Cancelar" com swipe lateral
    Então visualizo a FAQ                              ${mensagem.deposito_cancelado}
    E visualizo o menu principal da Duda novamente

CT14 - Validar faq limites do saque em limites dos cartões
    [Tags]     CT-014    SZERO-2293     bruno.hsilva
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct14}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico na opção "Limites do saque" da lista
    Então visualizo a FAQ                                ${mensagem.sobre_saques}

CT15 - Validar texto hint limites do saque em limites dos cartões
    [Tags]     CT-015    SZERO-2294     bruno.hsilva
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct15}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico na opção "Limites do saque" da lista
    E clico no hint ao lado da FAQ
    Então visualizo a FAQ                                ${mensagem.vantagens_e_beneficios}

CT16 - Validar faq ver limite do cartão em limites dos cartões
    [Tags]     CT-016    SZERO-2280      vinicius.franca
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct16}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Ver limite do cartão"
    Então visualizo a FAQ                                ${mensagem.sem_cartao_vinculado}

CT17 - Validar ver caixa mais próximo limites do saque em limites dos cartões
    [Tags]     CT-017    SZERO-2295      vinicius.franca
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct17}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico na opção "Limites do saque" da lista
    E clico na opção "Ver caixa mais próximo" da lista
    Então sou redirecionado para a tela                  ${mensagem.buscar_caixa_eletronico}

CT18 - Validar faq solicitar aumento de limite ver limite do cartão em limites dos cartões
    [Tags]     CT-018    SZERO-2312      vinicius.franca
    Dado que realizei uma pesquisa na duda               ${limites_cartoes.cpf_ct18}    ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Ver limite do cartão"
    E clico na opção "Solicitar aumento de limite" da lista
    Então visualizo a FAQ                                ${mensagem.dicas_limites}
