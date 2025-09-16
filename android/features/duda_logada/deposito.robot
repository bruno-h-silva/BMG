*** Settings ***
Resource     ../../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${deposito}    ${duda.deposito}
${mensagem}                 ${duda.deposito.mensagem}

*** Test Cases ***
CT01 - Gerar Boleto Deposito na Duda Logada - Validar FAQ
    [Tags]     CT-001   SZERO-872    breno.freitas   duda_logada
    Dado que realizei uma pesquisa na duda        ${deposito.cpf_ct01}    ${deposito.senha}    ${deposito.pesquisa_deposito_duda}
    Quando o cliente seleciona um valor para o deposito
    E escolhe uma data de vencimento
    Então o boleto depósito deve ser gerado com sucesso

CT02 - Gerar Boleto Deposito na Duda Logada - Quatro opções de dias úteis para vencimento
    [Tags]     CT-002   SZERO-874    breno.freitas   duda_logada
    Dado que realizei uma pesquisa na duda        ${deposito.cpf_ct02}    ${deposito.senha}    ${deposito.pesquisa_deposito_duda}
    Quando o cliente seleciona um valor para o deposito
    Então deve ser possível selecionar quatro opções de dias úteis

CT03 - Gerar Boleto Deposito na Duda Logada - Escolher outra data de vencimento
    [Tags]     CT-003   SZERO-873    breno.freitas   duda_logada
    Dado que realizei uma pesquisa na duda        ${deposito.cpf_ct03}    ${deposito.senha}    ${deposito.pesquisa_deposito_duda}
    Quando o cliente seleciona um valor para o deposito
    Então deve ser possível escolher outra data

CT04 - Gerar Boleto Deposito na Duda Logada - Cancelar
    [Tags]     CT-004   SZERO-875    breno.freitas   duda_logada
    Dado que realizei uma pesquisa na duda        ${deposito.cpf_ct04}    ${deposito.senha}    ${deposito.pesquisa_deposito_duda}
    Então deve ser possível cancelar

CT05 - Gerar Boleto Deposito na Duda Logada - Validar que o código de barras foi copiado com sucesso
    [Tags]     CT-005   SZERO-1634    breno.freitas   duda_logada
    Dado que realizei uma pesquisa na duda        ${deposito.cpf_ct05}    ${deposito.senha}    ${deposito.pesquisa_deposito_duda}
    Quando o cliente seleciona um valor para o deposito
    E escolhe uma data copiando o código de barras
    Então devo visualizar a mensagem    ${mensagem.codigo}
