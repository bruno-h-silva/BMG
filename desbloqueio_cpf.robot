*** Settings ***
Resource    ios/resources/base.robot

*** Test Cases ***
Fazer o desbloqueio de vários CPFs pedindo prova de vida
    FOR    ${cpf}    IN    @{lista_cpf}
        Desbloquear CPF - Prova de vida    ${cpf}
    END

*** Keywords ***
Desbloquear CPF - Prova de vida
    [Arguments]    ${cpf}
    ${startDate}=       Get Current Date        result_format=%Y-%m-%dT%H:%M:%SZ
    ${endDate}=    Add Time To Date    ${startDate}    4000 days    result_format=%Y-%m-%dT%H:%M:%SZ
    ${url}=    Set Variable    https://fraud-prevention-backoffice-hml.bancobmg.com.br/api/backoffice/bypass

    ${factors}=        Create Dictionary
    ...    name=Liveness
    ...    startDate=${startDate}
    ...    endDate=${endDate}
    ...    createdBy=automacao

    @{factors_list}=    Create List    ${factors}

    ${body}=        Create Dictionary
    ...    cpf=${cpf}
    ...    factors=${factors_list}
    
    ${headers}=     Create Dictionary   Content-Type=application/json
    ...    accept=*/*
    
    ${response}=    POST    ${url}    json=${body}    headers=${headers}    expected_status=any

    Set Global Variable    ${response}
    
    IF  '${response.status_code}' == '201'
        Log    Status esperado encontrado: ${response.status_code}
        RETURN
    ELSE IF  '${response.status_code}' == '422'
        Log    Status esperado encontrado: ${response.status_code}
        RETURN
    ELSE
        Fail    Status não esperado encontrado: ${response.status_code}
    END
    
    Log     ${response}

*** Variables ***
@{lista_cpf}   70753828618
    ...    74034859121
    ...    74653123101
    ...    62333263628
    ...    96952062807
    ...    61258661810
    ...    82783483408
    ...    41135493200
    ...    63441655532
    ...    60846682672