*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
@{lista_cpf}    
...    

*** Test Cases ***
Bypass Token
    [Documentation]    Faz o bypass em todas as massas passadas na variavel lista_cpf acima. Exemplo de como passar as massas:
    ...    12345678910
    ...    12345678911
    FOR    ${cpf}    IN    @{lista_cpf}
        Bypass prova de vida e token email    ${cpf}
    END
    
*** Keywords ***
Bypass prova de vida e token email
    [Arguments]    ${cpf}
    ${startDate}=       Get Current Date        result_format=%Y-%m-%dT%H:%M:%SZ
    ${endDate}=    Add Time To Date    ${startDate}    4000 days    result_format=%Y-%m-%dT%H:%M:%SZ
    ${url}=    Set Variable    https://fraud-prevention-backoffice-hml.bancobmg.com.br/api/backoffice/bypass

    ${liveness}=        Create Dictionary
    ...    name=Liveness
    ...    startDate=${startDate}
    ...    endDate=${endDate}
    ...    createdBy=automacao
    
    ${token_email}=        Create Dictionary
    ...    name=TokenEmail
    ...    startDate=${startDate}
    ...    endDate=${endDate}
    ...    createdBy=automacao

    @{factors}=    Create List    ${liveness}    ${token_email}

    ${body}=        Create Dictionary
    ...    cpf=${cpf}
    ...    factors=@{factors}
    
    ${headers}=     Create Dictionary
    ...    Content-Type=application/json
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