*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Test Cases ***
CT01 - Validar informações do comprovante
    [Tags]    CT-001    SZERO-1857    thiago.campos
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct1}    ${pagamentos.senha}
    Quando realizo um pagamento em dia
    Então devo visualizar o comprovante e as informações do comprovante

CT03 - Tentativa de pagamento sem saldo suficiente
    [Tags]    CT-003    SZERO-1858    thiago.campos
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct3}    ${pagamentos.senha}
    Quando realizo a tentativa de realizar o pagamento de um boleto
    Então devo visualizar o informativo do Saldo insuficiente

CT04 - Não deve efetuar pagamento de um boleto vencido
    [Tags]    CT-004    SZERO-1861    thiago.campos
    Dado que estou na home do aplicativo com token ativo    ${pagamentos.cpf_ct4}    ${pagamentos.senha}
    Quando realizo a tentativa de realizar o pagamento de um boleto vencido
    Então deve visualizar a mensagem "Recebimento não permitido. Data limite para o pagamento foi ultrapassada!"

CT05 - Compartilhar comprovante de pagamento
    [Tags]    CT-005    SZERO-1863    thiago.campos
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct5}    ${pagamentos.senha}
    Quando realizo um pagamento em dia
    Então deve exibir a opção "Compartilhar Comprovante"

CT06 - Realizar pagamento na data atual - conta pagamento
    [Tags]    CT-006    SZERO-1872    vinicius.franca   core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct6}     ${pagamentos.senha}
    Quando realizo um pagamento em dia
    Então devo visualizar o comprovante e as informações do comprovante

CT07 - Validar não deve ser possível agendar um pagamento para um feriado ou final de semana
    [Tags]    CT-007    SZERO-1859    vinicius.franca     core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia para o proximo final de semana   ${pagamentos.cpf_ct7}    ${pagamentos.senha}
    Quando realizo um agendamento em uma data de final de semana ou feriado
    Então deve visualizar “A data escolhida para o pagamento é final de semana ou feriado”

CT08 - Realizar o pagamento e não validar o 3º fator
    [Tags]    CT-008    AUT-37    bruno.hsilva    core
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"650.00"   ${pagamentos.cpf_ct8}    ${pagamentos.senha}
    Quando o cliente tenta finalizar o fluxo de pagamento sem validar o 3º fator
    Então recebe mensagem de senha invalida

CT09 - Excluir um agendamento de conta pagamento
    [Tags]    CT-009    AUT-39    bruno.hsilva    core
    Dado que estou na home com um agendamento na conta    ${pagamentos.cpf_ct9}    ${pagamentos.senha}
    Quando acesso o menu Ver agendamentos
    Então deve ser possível cancelar o agendamento realizado

CT10 - Data especifica no agendamento - Conta pagamento
    [Tags]    CT-010    AUT-40    vinicius.franca   core
    Dado que estou na página home após gerar boleto futuro em dia  ${pagamentos.cpf_ct10}     ${pagamentos.senha}
    Quando seleciono a opção “Agendar data especifica”
    Então realizo o pagamento na data específica validando as informações no boleto

CT11 - Data especifica no agendamento – Conta consumo
    [Tags]    CT-011    AUT-41    thiago.campos    core
    Dado que estou na home do aplicativo com token ativo    ${pagamentos.cpf_ct11}     ${pagamentos.senha}
    Quando seleciono a opção “Agendar data especifica” conta consumo
    Então realizo o pagamento na data específica validando as informações no boleto

CT12 - Cenário: Excluir um agendamento de conta consumo
    [Tags]    CT-012    AUT-38    vinicius.franca    core
    Dado que estou na home com um agendamento na conta   ${pagamentos.cpf_ct12}    ${pagamentos.senha}    
    Quando acesso o menu Ver agendamentos
    Então deve ser possível cancelar o agendamento realizado

CT13 - Desconto desabilitado para contas de consumo
    [Tags]    CT-013    AUT-44    thiago.campos    core
    Dado que estou na home do aplicativo com token ativo    ${pagamentos.cpf_ct13}     ${pagamentos.senha}
    Quando sigo o fluxo de pagamento conta consumo até a tela de confirmação
    Então o campo de desconto deve estar oculto

CT14 - Realizar o pagamento e validar o 3º fator
    [Tags]    CT-014    AUT-42    thiago.campos    core
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"650.00"    ${pagamentos.cpf_ct14}    ${pagamentos.senha}
    Quando finalizo o fluxo de pagamentos validando o 3º fator
    Então devo concluir o pagamento com sucesso
