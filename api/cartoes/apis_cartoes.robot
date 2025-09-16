*** Settings ***
Resource     ../resources/base.robot
Variables    ../resources/api.yaml

*** Test Cases ***
CT001 - Criar cartão débito e crédito
    [Tags]    GERAR-CARTAO-DEBITO-CREDITO
    Cadastrar cartão de débito e crédito   79230712507   

CT002 - Criar cartão débito
    [Tags]    GERAR-CARTAO-DEBITO
    Cadastrar cartão de débito  20887654339 


*** Keywords ***
Consultar dados CC
    [Arguments]     ${CPF}
    ${UUID}=        Uuid 4

    ${headers}=     Create Dictionary   Content-Type=application/json    CPF=${CPF}
    
    ${response}=    GET    ${api.consulta_cartao.endpoint}     headers=${headers}    expected_status=200
    
    Set Global Variable    ${response}

Gerar cartão de débito e crédito em CPF
    [Arguments]     ${CPF}    ${agencia}    ${numero_conta}
    ${UUID}=        Uuid 4
    
    ${dados_bancarios}=    Create Dictionary
    ...    agencia=${agencia}
    ...    numeroContaCorrente=${numero_conta}
    
    ${body}=        Create Dictionary
    ...    dadosBancarios=${dados_bancarios}
    ...    valorLimiteCredito=${api.cadastrar_cartao.valor_limite_para_credito}
    ...    idOrigemSolicitacaoCartao=${api.cadastrar_cartao.id_origem_solicitacao}
    
    ${headers}=     Create Dictionary   Content-Type=application/json    CPF=${CPF}
    
    ${response}=    POST    ${api.cadastrar_cartao.endpoint}    json=${body}    headers=${headers}    expected_status=200
    
    Set Global Variable    ${response}

Gerar cartão de débito em CPF
    [Arguments]     ${CPF}    ${agencia}    ${numero_conta}
    ${UUID}=        Uuid 4
    
    ${dados_bancarios}=    Create Dictionary
    ...    agencia=${agencia}
    ...    numeroContaCorrente=${numero_conta}
    
    ${body}=        Create Dictionary
    ...    dadosBancarios=${dados_bancarios}
    ...    valorLimiteCredito=${api.cadastrar_cartao.valor_limite_para_debito}
    ...    idOrigemSolicitacaoCartao=${api.cadastrar_cartao.id_origem_solicitacao}
    
    ${headers}=     Create Dictionary   Content-Type=application/json    CPF=${CPF}
    
    ${response}=    POST    ${api.cadastrar_cartao.endpoint}    json=${body}    headers=${headers}    expected_status=200
    
    Set Global Variable     ${response}

Cadastrar cartão de débito e crédito
    [Arguments]            ${cpf}
    Consultar dados CC     ${cpf}
    ${response_json}=      Set Variable       ${response.json()}
    ${agencia}=            Set Variable       ${response_json['Contas'][0]['Agencia']}
    ${numero_conta}=       Set Variable       ${response_json['Contas'][0]['NumeroConta']}
    Gerar cartão de débito e crédito em CPF   ${cpf}    ${agencia}    ${numero_conta}

Cadastrar cartão de débito
    [Arguments]            ${cpf}
    Consultar dados CC     ${cpf}
    ${response_json}=      Set Variable        ${response.json()}
    ${agencia}=            Set Variable        ${response_json['Contas'][0]['Agencia']}
    ${numero_conta}=       Set Variable        ${response_json['Contas'][0]['NumeroConta']}
    Gerar cartão de débito em CPF    ${cpf}    ${agencia}    ${numero_conta}
