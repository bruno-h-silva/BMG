*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
@{lista_cpf}    
...    

*** Test Cases ***
Exclusao e mock de score
    [Documentation]    Exclue e cria um novo mock para as massas passadas na variavel lista_cpf acima. Exemplo de como passar as massas:
    ...    12345678910
    ...    12345678911
    FOR    ${cpf}    IN    @{lista_cpf}
        Excluir e mockar score    ${cpf}
    END

*** Keywords ***
Excluir e mockar score
    [Arguments]    ${cpf}
    #Verificar quantidade de mocks na massa
    ${url1}=    Set Variable    https://fraud-prevention-backoffice-hml.bancobmg.com.br/api/backoffice/mock-score/${cpf}

    ${response1}=    GET    ${url1}    expected_status=200

    ${mocks}    Set Variable    ${response1.json()}
    ${mocks}    Convert To String     ${mocks}
    @{mocks}    Get Regexp Matches    ${mocks}    _id

    Set Global Variable    ${response1}

    #Deletar os mocks da massa se baseando na quantidade de mocks do passo anterior
    ${url2}=    Set Variable    https://fraud-prevention-backoffice-hml.bancobmg.com.br/api/backoffice/mock-score/${cpf}
    
    FOR    ${_id}    IN    @{mocks}
        ${response2}=    DELETE    ${url2}    expected_status=204
    END

    #Criar novo mock pra massa
    ${url3}=    Set Variable    https://fraud-prevention-backoffice-hml.bancobmg.com.br/api/backoffice/mock-score

    @{reasons}=    Create List    mock

    ${providers_topaz}=      Create Dictionary
    ...    provider=topaz
    ...    score=0
    ...    reasons=@{reasons}
    
    ${providers_incognia}    Create Dictionary
    ...    provider=incognia
    ...    score=low_risk
    ...    reasons=@{reasons}
    
    ${providers_quod}        Create Dictionary
    ...    provider=quod
    ...    score=0
    ...    reasons=@{reasons}
    
    ${providers_biocatch}    Create Dictionary
    ...    provider=biocatch
    ...    score=init
    ...    reasons=@{reasons}

    @{providers}=    Create List    ${providers_topaz}    ${providers_incognia}    ${providers_quod}    ${providers_biocatch}

    ${body}=        Create Dictionary
    ...    cpf=${cpf}
    ...    eventType=global
    ...    enabled=true
    ...    fatores=Token
    ...    providerBloqueio=---
    ...    providers=@{providers}
    
    ${headers}=     Create Dictionary
    ...    Content-Type=application/json
    ...    accept=*/*
    
    ${response3}=    POST    ${url3}    json=${body}    headers=${headers}    expected_status=any

    Set Global Variable    ${response3}
    
    IF  '${response3.status_code}' == '201'
        Log    Status esperado encontrado: ${response3.status_code}
        RETURN
    ELSE IF  '${response3.status_code}' == '422'
        Log    Status esperado encontrado: ${response3.status_code}
        RETURN
    ELSE
        Fail    Status não esperado encontrado: ${response3.status_code}
    END