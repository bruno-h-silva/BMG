*** Settings ***
Resource    ../resources/base.robot

Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${pagamentos.mensagem}

*** Test Cases ***
CT01 - Validar informações do comprovante
    [Tags]    CT-001    SZERO-1843    thiago.campos     core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct001}    ${pagamentos.senha}
    Quando realizo um pagamento em dia
    Então devo visualizar o comprovante e as informações do comprovante

#NÃO APRESENTA MAIS A OPÇÃO DE COMPARTILHAR COMPROVANTE APOS EFETUAR AGENDAMENTO
#CT02 - Compartilhar comprovante de agendamento do pagamento
#    [Tags]    CT-002    SZERO-1846    thiago.campos     core
#    Dado que estou na home do aplicativo após gerar boleto de pagamento com vencimento futuro    ${pagamentos.cpf_ct002}    ${pagamentos.senha}
#    Quando realizo um agendamento de pagamento
#    Então deve exibir a opção "Compartilhar Comprovante"

CT03 - Tentativa de pagamento sem saldo suficiente
    [Tags]    CT-003    SZERO-1844    thiago.campos     core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct003}    ${pagamentos.senha}
    Quando realizo a tentativa de realizar o pagamento de um boleto
    Então devo visualizar o informativo do Saldo insuficiente

CT04 - Não deve efetuar pagamento de um boleto vencido
    [Tags]    CT-004    SZERO-1847    thiago.campos     core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct004}    ${pagamentos.senha}
    Quando realizo a tentativa de realizar o pagamento de um boleto vencido
    Então deve visualizar a mensagem "Infelizmente não podemos receber o pagamento pois o documento está vencido"

#NÃO APRESENTA MAIS A OPÇÃO DE COMPARTILHAR COMPROVANTE APOS EFETUAR AGENDAMENTO
#CT05 - Compartilhar comprovante de pagamento
#    [Tags]    CT-005    SZERO-1849    thiago.campos     core
#    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct005}    ${pagamentos.senha}
#    Quando realizo um pagamento em dia
#    Então deve exibir a opção "Compartilhar Comprovante"

CT06 - Validar não deve ser possível agendar um pagamento para um feriado ou final de semana
    [Tags]    CT-006    SZERO-1845    leonardo.mesquita     core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia para o proximo final de semana   ${pagamentos.cpf_ct006}    ${pagamentos.senha}
    Quando realizo um agendamento em uma data de final de semana ou feriado
    Então deve visualizar “A data escolhida para o pagamento é final de semana ou feriado”

CT07 - Data especifica no agendamento - Conta pagamento
    [Tags]    CT-007    SZERO-1852    vinicius.franca   core
    Dado que estou na home do aplicativo após gerar boleto de pagamento com vencimento futuro   ${pagamentos.cpf_ct007}     ${pagamentos.senha}
    Quando seleciono a opção “Agendar data especifica”
    Então realizo o pagamento na data específica validando as informações no boleto

CT08 - Realizar pagamento na data atual - conta pagamento
    [Tags]    CT-008    SZERO-1854    vinicius.franca   core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct008}     ${pagamentos.senha}
    Quando realizo um pagamento em dia
    Então devo visualizar o comprovante e as informações do comprovante

CT09 - Data especifica no agendamento - Conta consumo
    [Tags]    CT-009    SZERO-1853    vinicius.franca   core
    Dado que estou na home do aplicativo após gerar boleto de pagamento com vencimento futuro   ${pagamentos.cpf_ct009}     ${pagamentos.senha}
    Quando seleciono a opção “Agendar data especifica”
    Então realizo o pagamento na data específica validando as informações no boleto

CT10 - Realizar pagamento na data atual - conta consumo
    [Tags]    CT-010    SZERO-1869    vinicius.franca   core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${pagamentos.cpf_ct010}     ${pagamentos.senha}
    Quando realizo um pagamento em dia
    Então devo visualizar o comprovante e as informações do comprovante

CT11 - Validar excluir um agendamento de conta pagamento
   [Tags]    CT-011    SZERO-1851    leonardo.mesquita  core
   Dado que o cliente realizou um agendamento de conta pagamento                 ${pagamentos.cpf_ct011}    ${pagamentos.senha}
   Quando acesso o menu Ver agendamentos
   Então deve ser possível cancelar o agendamento realizado