*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${limites_cartoes}                  ${duda.limites_cartoes}
${mensagem}                         ${duda.limites_cartoes.mensagem}

*** Test Cases ***
CT01 - Validar faq limites da conta em limites dos cartões
    [Tags]     CT-001    SZERO-2221    rafael_marques
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct01}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    E seleciono a opção "Limites da conta"
    Então visualizo um FAQ	                              ${mensagem.limites_da_conta}

CT02 - Validar texto hint limites da conta em limites dos cartões
    [Tags]     CT-002    SZERO-2223    rafael_marques
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct02}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    E seleciono a opção "Limites da conta"
    E clico no hint ao lado da FAQ
    Então visualizo um FAQ	                              ${mensagem.limites_da_conta_hint}

CT03 - Validar ver minha cesta de serviços em limites dos cartões
    [Tags]     CT-003    SZERO-2224    rafael_marques
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct03}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    E seleciono a opção "Limites da conta"
    E seleciono a opção "Ver minha cesta de serviços"
    Então sou redirecionado para a tela                   ${mensagem.tela_cesta_de_serviços}

CT04 - Validar dúvidas frequentes limites da conta em limites dos cartões
    [Tags]     CT-004    SZERO-2225    rafael_marques
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct04}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    E seleciono a opção "Limites da conta"
    E seleciono a opção "Dúvidas frequentes" por texto
    Então sou redirecionado para a tela                   ${mensagem.tela_ajuda}

CT05 - Validar limites do pix limites da conta em limites dos cartões
    [Tags]     CT-005    SZERO-2226   rafael_marques
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct05}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    E seleciono a opção "Limites da conta"
    E seleciono a opção "Limites do PIX"
    Então sou redirecionado para a tela limites do pix

CT06 - Validar escolher outra data depósito na conta em limites dos cartões
    [Tags]     CT-006    SZERO-2228   rafael_marques
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_com_conta}      ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    E seleciono a opção "Limites da conta" 
    E seleciono a opção "Depósito na conta"
    E seleciono a opção "R$200,00"
    Então abre uma modal com um calendário no qual posso clicar em qualquer dia para ser a data de vencimento pro meu boleto    ${mensagem.selecione_data}

CT007 - Validar faq extratos cartão disponível sem fatura em aberto em limites dos cartões
    [Tags]     CT-007    SZERO-2314      vinicius.franca
    Dado que realizei uma pesquisa na duda                ${limites_cartoes.cpf_ct07}     ${limites_cartoes.senha}    ${limites_cartoes.pesquisar}
    Quando clico em "Outros Limites"
    E clico na opção "Extratos" com swipe lateral
    E clico em "Ver extrato do cartão" da lista
    E clico na opção cartoes de limite cartoes
    Então visualizo a FAQ                                 ${mensagem.fatura_sem_transacoes}
