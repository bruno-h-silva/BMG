*** Settings ***
Resource    ../../resources/base.robot
 
       
Test Setup        Open App 
Test Teardown     Close App

*** Variables ***
${pagar_conta}	            ${duda.pagar_conta}

*** Test Cases ***
CT01 - Validar ler o código de barras
    [Tags]     CT-001   SZERO-1137   thiago.campos
    Dado que realizei uma pesquisa na duda      ${pagar_conta.cpf}     ${pagar_conta.senha}    ${pagar_conta.pesquisar}
    Quando clico em "Ler o código de barras"
    Então sou redirecionado para a funcionalidade de Leitor de código de barras no app

CT02 - Validar cancelar pagar conta
    [Tags]     CT-002   SZERO-1138   thiago.campos
    Dado que realizei uma pesquisa na duda      ${pagar_conta.cpf2}     ${pagar_conta.senha}    ${pagar_conta.pesquisar}
    Quando clico em "Cancelar”
    Então visualizo uma mensagem de "Pagamento cancelado com sucesso."