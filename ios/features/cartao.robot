*** Settings ***
Resource    ../resources/base.robot
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${cartao.mensagem}

*** Test Cases ***
CT001 - Validar a alteração de arquivo do botão 'Regulamento' - Cashback
    [Tags]     CT-001    AUT-140    thiago.campos    core
    Dado que cliente acessa o menu lateral    ${cartao.cpf_ct001}    ${cartao.senha}
    Quando acessa a tela Meu Cashback
    E acessa a tela Regulamentos
    Então consegue visualizar o Regulamento e abrir o PDF

CT002 - Validação de valores de CashBack Menu Lateral
    [Tags]     CT-002    AUT-208    thiago.campos    core
    Dado que cliente acessa o menu lateral    ${cartao.cpf_ct002}    ${cartao.senha}
    Quando acessa a tela Meu Cashback
    Então visualiza a tela do Meu CashBack com os lançamentos

CT003 - CVV Correto - Troca de senha
    [Tags]      CT-003   TQA-42     vinicius.franca    core
    Dado que acessei a home do cartão       ${cartao.cpf_ct003}    ${cartao.senha}
    Quando estou na tela de cvv
    E informo o cvv correto                 ${cartao.cvv_ct003}
    Então serei direcionado a tela de troca de senha

CT004 - Menu Completo de cartões
    [Tags]    CT-004    TQA-41   vinicius.franca   core
    Dado que acessei a home do cartão     ${cartao.cpf_ct004}    ${cartao.senha}
    Quando clicar no botão mais opções
    Então é exibido o menu "Opções do cartão" com as opções

CT005 - Senha do cartão na home de cartões
    [Tags]      CT-005   TQA-40  vinicius.franca   core
    Dado que acessei a home do cartão       ${cartao.cpf_ct005}    ${cartao.senha}
    Quando clicar no botão Senha do cartão
    Então serei direcionado a tela de explicação da troca de senha

CT006 - CVV Incorreto - Troca de senha
    [Tags]      CT-006   TQA-43  vinicius.franca    core
    Dado que acessei a home do cartão       ${cartao.cpf_ct006}    ${cartao.senha}
    Quando estou na tela de cvv
    E informo o cvv incorreto               ${cartao.cvv_incorreto}
    Então receberei a mensagem de CVV incorreto e as tentativas restantes

CT007 - Acionar botão Perda ou Roubo
    [Tags]      CT-007   TQA-44  vinicius.franca    core
    Dado que acessei a home do cartão       ${cartao.cpf_ct007}    ${cartao.senha}
    Quando clicar no botão mais opções
    Então clico em Perda ou Roubo

CT008 - Menu Ajustar limite
    [Tags]    CT-008   TQA-47    uilen.moreira    
    Dado que acessei a home do cartão    ${cartao.cpf_ct008}    ${cartao.senha}
    Quando Clicar no botão mais opções
    Então é exibida a opção "Ajustar limite"

CT009 - Acessar Programa MasterCard Surpreenda
    [Tags]    CT-009    TQA-48    uilen.moreira
    Dado que acessei a home do cartão    ${cartao.cpf_ct009}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico na opcao "Mastercard Surpreenda"
    Então sou levado para a tela com o texto    Mastercard® Surpreenda


CT010 - Ver valor da cotação do dia
    [Tags]    CT-010    TQA-49    uilen.moreira  
    Dado que acessei a home do cartão    ${cartao.cpf_ct010}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico na opcao "Cotação dólar"
    Então visualizo a cotacao após selecionar o dia

CT011 - Informar tipo de renda
    [Tags]    CT-011    TQA-50    uilen.moreira
    Dado que acessei a home do cartão com token SMS ativo   ${cartao.cpf_ct011}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico na opcao "Solicitar aumento de limite"
    Então sou levado para a tela com o texto     Aposentado/Pensionista    Assalariado    Autônomo/MEI

CT012 - Informar valor de renda
    [Tags]    CT-012    TQA-51    uilen.moreira
    Dado que acessei a home do cartão com token SMS ativo    ${cartao.cpf_ct012}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico nas opcoes    Solicitar aumento de limite    Assalariado    Continuar
    Então sou levado para a tela com o texto    Renda Mensal

CT013 - Informar valor de renda
    [Tags]    CT-013    TQA-52    uilen.moreira
    Dado que acessei a home do cartão com token SMS ativo    ${cartao.cpf_ct013}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico nas opcoes    Solicitar aumento de limite    Assalariado    Continuar
    E informo o valor "10,00" para a renda 
    E clico na opcao "Enviar solicitação"
    Então sou levado para a tela com o texto    Digite a senha

CT14 - Selecionar cartão em alterar vencimento da fatura
    [Tags]    CT-014   TQA-53    vinicius.franca    core
    Dado que estou na home de cartões com cartão ativo   ${cartao.cpf_ct014}    ${extrato.senha}    ${cartao.cvv_ct014}
    Quando Clicar no botão mais opções
    E clico em "Alterar vencimento"
    E seleciono o cartão desejado
    Então á apresentado a tela para alterar o vencimento

CT015 - Selecionar cartão em Perda ou Roubo
    [Tags]      CT-015   TQA-62  vinicius.franca      core
    Dado que acessei a home do cartão       ${cartao.cpf_ct015}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Perda ou Roubo
    Então selecionei o cartão que foi perdido ou roubado

CT016 - Acionar botão Roubaram / Furtaram
    [Tags]      CT-016   TQA-63  vinicius.franca      core
    Dado que acessei a home do cartão       ${cartao.cpf_ct016}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Perda ou Roubo
    E selecionei o cartao perdido ou roubado
    Então toco no botão para ir a próxima tela

CT017 - Ativar Token em Alterar senha do cartão
    [Tags]      CT-017   TQA-72  vinicius.franca      core
    Dado que acessei a home do cartão                       ${cartao.cpf_ct017}    ${cartao.senha}
    Quando estou na tela de cvv
    E informo o cvv correto                                 ${cartao.cvv_ct017}
    Então serei solicitado a ativar o token

CT18 - Acionar botão Perdi
    [Tags]    CT-018    TQA-203    vinicius.franca    core
    Dado que acessei a home do cartão                       ${cartao.cpf_ct018}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E cliquei em Perda ou Roubo
    E seleciono o cartão desejado
    Então verifico que o botão "Perdi" está habilitado

CT019 - Senha eletrônica incorreta Titular
    [Tags]    CT-019    TQA-209   vinicius.franca   core
    Dado que estou na home de cartões com cartão ativo       ${cartao.cpf_ct019}    ${cartao.senha}     ${cartao.cvv_ct019}
    Quando clicar no botão Senha do cartão
    E sigo o fluxo inserindo a senha eletrônica INCORRETA    ${cartao.cvv_incorreto}
    Então visualizo a mensagem                               ${cartao.mensagem.senha_invalida}

CT020 - Selecionar cartão em Cartão virtual
    [Tags]      CT-020   TQA-69  vinicius.franca      core
    Dado que acessei a home do cartão com token SMS ativo       ${cartao.cpf_ct020}    ${cartao.senha}
    E cliquei em cartão virtual
    Então vejo as informações do cartao virtual criado

CT021 - Cartão titular Status Em preparação
    [Tags]      CT-021   TQA-220  vinicius.franca      core
    Dado que estou na home do aplicativo       ${cartao.cpf_ct021}    ${cartao.senha}
    Quando acesso a home de cartões
    Então vejo o cartão com o Status Em preparação

CT022 - Empty State Menu Mais opções
    [Tags]      CT-022   TQA-188  vinicius.franca     core
    Dado que acessei a home do cartão       ${cartao.cpf_ct022}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Meu CashBack
    Entao visualizo a tela do Meu CashBack no Empty State

CT023 - Confirmar endereço em Cartão adicional
    [Tags]      CT-023   TQA-67   vinicius.franca      core
    Dado que acessei a home do cartão com token SMS ativo      ${cartao.cpf_ct023}    ${cartao.senha}
    E acesso o fluxo de Cartão adicional
    Quando preencho os dados e envio o formulário
    E verifico se os dados do endereço mostrados na tela estão corretos
    E clico em "Continuar pra senha eletronica"
    Então é exibida uma tela para digitação da senha

CT024 - Informações cartão em Cartão virtual
    [Tags]      CT-024   TQA-68  vinicius.franca      core
    Dado que acessei a home do cartão com token SMS ativo       ${cartao.cpf_ct024}    ${cartao.senha}
    E cliquei em gerar cartao virtual
    Então vejo as informações do cartao virtual criado

CT025 - Senha eletrônica incorreta em Ajustar limite de crédito
    [Tags]      CT-025   TQA-71  vinicius.franca      core
    Dado que acessei a home do cartão com token SMS ativo      ${cartao.cpf_ct025}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em ajustar limite
    E ajusto o limite para um valor qualquer
    Quando digito a senha eletronica incorreta
    Então receberei um pop-up com a mensagem de senha inválida

CT026 - Cartão titular Status Entregue
    [Tags]      CT-026   TQA-223  vinicius.franca
    Dado que estou na home do aplicativo       ${cartao.cpf_ct026}    ${cartao.senha}
    Quando acesso a home de cartões
    Então vejo o cartão com o Status Entregue

CT027 - Cartão titular Status Coletado
    [Tags]      CT-027   TQA-222  vinicius.franca
    Dado que estou na home do aplicativo       ${cartao.cpf_ct027}    ${cartao.senha}
    Quando acesso a home de cartões
    Então vejo o cartão com o Status Coletado

CT028 - Validação de valores de CashBack Banner
    [Tags]    CT-028    TQA-190   vinicius.franca   core
    Dado que cliente acessa o menu lateral   ${cartao.cpf_ct028}    ${extrato.senha}
    Quando o cliente clica em "Meus cartões" da home
    E cliquei em Meu CashBack
    Então visualiza a tela do Meu CashBack com os lançamentos
