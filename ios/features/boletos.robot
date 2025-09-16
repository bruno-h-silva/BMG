*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Test Cases ***
CT01 - Validar no menu lateral Pagar de Pj não mostra a opção “Boletos- DDA”
    [Tags]    CT-001    SZERO-    bruno.hsilva
    Dado que cliente acessa o menu lateral conta PJ   ${boletos.cpf_pj}    ${boletos.senha}
    Quando clico no botão Pagar
    Então não visualizo o botão de “Boletos DDA” no menu lateral

CT02 - Validar na home de pagar de Pj não mostra a opção “Boletos- DDA”
    [Tags]    CT-002    SZERO-2664    bruno.hsilva    core
    Dado que estou na home do aplicativo conta PJ    ${boletos.cpf_pj}    ${boletos.senha}
    Quando clico no botão Pagar
    Então não visualizo o botão de “Boletos DDA”

CT03 - Validar menu lateral Minha conta de Pj não mostra a opção “Boletos- DDA”
    [Tags]    CT-003    SZERO-2734    bruno.hsilva   core
    Dado que cliente acessa o menu lateral conta PJ   ${boletos.cpf_pj}    ${boletos.senha}
    Quando o cliente clica em "minha conta"
    Então não visualizo o botão de “Boletos DDA” na minha conta

CT04 - Validar pagar boleto em dia
    [Tags]    CT-004    SZERO-2660    thiago.campos    core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct04}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    Então visualizo que foi feito o pagamento

CT05 - Validar não pagar boleto em dia sem saldo
    [Tags]    CT-005    SZERO-2661    thiago.campos    core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct05}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto até a seleção de pagamento
    Então sou direcionado a uma tela de saldo insuficiente

CT06 - Validar não pagar boleto em dia caso passe senha incorreta
    [Tags]    CT-006    SZERO-2733    bruno.hsilva  core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct06}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto até a tela de senha
    E digito a senha errada
    Então recebo um pop-up de senha inválida
    
CT07 - Validar não agendar pagamento de um boleto ao digitar senha incorreta
    [Tags]    CT-007  SZERO-2656    vinicius.franca    core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct07}  ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto até a tela de senha
    E digito a senha errada
    Então recebo um pop-up de senha inválida

CT08 - Validar não pagar boleto em atraso sem saldo
    [Tags]    CT-008    SZERO-2735    bruno.hsilva  core
    Dado que estou na página Boletos DDA após gerar boleto vencido    ${boletos.cpf_ct08}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em atraso até a seleção de pagamento
    Então sou direcionado a uma tela de saldo insuficiente

CT09 - Validar não pagar boleto em atraso caso passe senha incorreta
    [Tags]    CT-009    SZERO-2659    vinicius.franca    core
    Dado que estou na página Boletos DDA após gerar boleto vencido          ${boletos.cpf_ct09}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto vencido até a tela de senha
    E digito a senha errada
    Então recebo um pop-up de senha inválida

CT10 - Validar visualizar todos boletos cadastrados no DDA
    [Tags]    CT-010    SZERO-2652    thiago.campos    core
    Dado que estou na home do aplicativo após gerar boleto depósito em dia    ${boletos.cpf_ct10}    ${boletos.senha}
    Quando acesso a página de Boletos DDA
    Então sou direcionado a uma tela com todos os boletos cadastrados no meu CPF

CT11 - Validar na home de pagar de Pj não mostra a opção “Fazer depósito”
    [Tags]    CT-011    SZERO-2736    bruno.hsilva     core
    Dado que estou na home do aplicativo conta PJ    ${boletos.cpf_pj}    ${boletos.senha}
    Então não deve mostrar a opção de Fazer Depósito

CT12 - Validar erro na digitação do código de barras do boleto
    [Tags]    CT-012    SZERO-2667    thiago.campos
    Dado que cliente acessa o menu lateral com token ativo    ${boletos.cpf_ct12}    ${boletos.senha}
    E acessa “Pagar conta” com Código de barras
    Quando o usuário informa o código de barra com erro de digitação
    Então o app apresenta a mensagem de “Código de barras inválido”

CT13 - Validar o botão “Boletos - DDA” em pagamentos cliente com conta bloqueada
    [Tags]    CT-013    SZERO-2684    vinicius.franca    core
    Dado que cliente acessa o menu lateral com token ativo                        ${boletos.cpf_ct13}    ${boletos.senha}
    E acessa o menu lateral “Pagar”
    Entao devo ser direcionado a um menu com várias opções de pagamentos          @{OPCOES_MENU_PAGAR}

CT14 - Validar pagar boleto depósito através da digitação do código de barras
    [Tags]    CT-014   SZERO-2666   vinicius.franca    core
    Dado que cliente acessa o menu lateral com token ativo            ${boletos.cpf_ct14}    ${boletos.senha}
    E acessa “Pagar conta” com Código de barras
    Quando insiro um código de barras válido                          ${boletos.cpf_ct14}
    E confirmo o pagamento do boleto
    Então visualizo o comprovante de pagamento
    E o botão "Compartilhar comprovante" estará habilitado

CT15 - Validar detalhes de boleto com valor de multa
    [Tags]    CT-015    SZERO-2665    bruno.hsilva     core
    Dado que estou na home do aplicativo após gerar boleto com multa de 10%    ${boletos.cpf_ct15}    ${boletos.senha}
    Quando acesso a tela de pagar por código de barras pelo menu lateral
    E informo um codigo de barras com valor de multa
    Então visualizo nos seus detalhes o resumo da conta e o valor da multa

CT16 - Realizar um pagamento com Desconto
    [Tags]    CT-016    SZERO-2688    thiago.campos    core
    Dado que estou na página Home do APP após gerar boleto futuro com desconto    ${boletos.cpf_ct16}    ${boletos.senha}
    Quando sigo o fluxo de pagamento até a tela Detalhes do Pagamento
    Então deve mostrar a tela de detalhes com o valor total com o desconto aplicado

CT17 - Validar que o valor do desconto seja aplicado quando realizar o agendamento antes do vencimento
    [Tags]    CT-017    SZERO-2686    thiago.campos
    Dado que estou na página Home do APP após gerar boleto futuro com desconto    ${boletos.cpf_ct17}    ${boletos.senha}
    Quando sigo o fluxo de agendamento até a tela Detalhes do Pagamento
    Então deve mostrar a tela de detalhes com o valor total com o desconto aplicado

CT18 - Validar gerar boleto depósito com sucesso
    [Tags]    CT-018    SZERO-2682    thiago.campos
    Dado que estou na tela Depósito via boleto bancário    ${boletos.cpf_ct18}    ${boletos.senha}
    Quando insiro dados válidos do boleto depósito
    Então consigo gerar meu boleto depósito com sucesso
    E visualizo as opções Copiar código de barras, Baixar boleto e Comprovante do boleto

CT19 - Realizar o agendamento D+1
    [Tags]    CT-019    SZERO-2689   vinicius.franca     core
    Dado que estou na página home após gerar boleto futuro em dia      ${boletos.cpf_ct19}    ${boletos.senha}
    E acesso a opção "Pagar conta" do menu lateral
    Quando insiro um código de barras válido                           ${boletos.cpf_ct19}
    E seleciono a opção agendar data especifica
    Então deve mostrar a tela efetivação
