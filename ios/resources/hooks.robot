*** Settings ***
Resource    base.robot

*** Variables ***
${URL}                        id=TabBarItemTitle
${APP_FECHAR_PERMISSOES}      id=Permitir Uma Vez
${BTN_OK}                     xpath=//XCUIElementTypeButton[contains(@name,"Done") or contains(@name,"OK") or contains(@name,"Ok")]

*** Keywords ***

#################  UTILS  #################
Swipe rigth to element
    [Arguments]    ${elemento_procurado}    ${elemento_scrollable}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento_procurado}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent    20    50    70    50
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe left to element
    [Arguments]    ${elemento_procurado}    ${elemento_scrollable}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento_procurado}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent    70    50    20    50
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe rigth to left
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${elemento}  
    ${element_location}=    Get Element Location    ${elemento}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.7)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.2)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1

Swipe left to rigth
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${elemento}  
    ${element_location}=    Get Element Location    ${elemento}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.2)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.7)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1 

Valida o cpf
    [Arguments]    ${cpf}
   ${status}=    Validar Cpf    ${cpf}
    IF    '${status}'=='${true}'
        Log To Console    CPF VALIDO
    ELSE
        Fail    CPF INVALIDO
    END

Esperar tela carregar elemento
    [Arguments]    ${elemento}
    Wait Until Page Contains Element    ${elemento}

Aceitar alertas se visivel na tela
    [Documentation]    Aceitar alertas caso apareçam na tela | @param: texto    | @EX: Allow    Permitir    OK    
    [Arguments]    @{textos_botoes_alerta}
    FOR    ${INDEX}    IN RANGE    1    6
        Sleep     500ms
        IF    '${PLATFORM}' == 'bs'
            ${elemento}=       ELEMENT_BY_TEXT    Would Like to Access 
            ${status}    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        ELSE
            ${status}=    Validar se algum dos textos esta presente na tela    Gostaria de Ter Acesso    Deseja Ter Acesso
        END
        IF    '${status}' == '${true}'
            FOR    ${texto_botao}    IN    @{textos_botoes_alerta}
                Accept Alerts    ${texto_botao}
            END
        END
    END

Validar se algum dos textos esta presente na tela
    [Documentation]    Esse metodo tem como objetivo validar se um ou mais textos estao presentes na tela | @param: textos | @EX: Texto1    Texto2
    [Arguments]    @{textos}
    @{texts}    Create List
    FOR    ${texto}    IN    @{textos}
    ${elemento}=       ELEMENT_BY_TEXT    ${texto}
    ${status}    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${status}' == '${true}'
            Sleep    1s
            Append To List    ${texts}    ${true}
            Log List    ${texts}
        ELSE
            Log    texto nao encontrado - ${texto}
        END
    END

    ${len}=    Get Length    ${texts}
    IF    ${len} > 0
        RETURN    ${True}
    ELSE
        RETURN    ${False}
    END

Gerar boleto pagamento "${dia_pagamento}" de R$"${valor}" para beneficiario "${cpf}"
    [Documentation]    Gera boleto para dia atual ou para datas futuras | @param: texto | @EX: $dia_pagamento= futuro - em dia
    ${data}=     Get Current Date    result_format=%Y-%m-%d
    ${valor}=    Set Variable    ${valor}
    IF    '${dia_pagamento}' == 'futuro'
        ${data_vencimento}=    Pegar próximo dia útil
        Gerar fatura de cartão pela API    ${valor}    ${data_vencimento}    ${data}    ${cpf}
    ELSE IF    '${dia_pagamento}' == 'em dia'
        Gerar fatura de cartão pela API    ${valor}    ${data}    ${data}    ${cpf}
    END
    ${valor}=    Replace String    ${valor}    search_for=.    replace_with=,
    Set Global Variable    ${valor}

Digitar a senha
    [Documentation]    Digita a senha, interagindo com o teclado | @param: 0 - 9 | @EX: 1    2    3    4
    [Arguments]    @{digitos}
    Verificar se elemento está visível    ${TOKEN_BTN_TECLA_1}  
    FOR    ${digito}    IN    @{digitos}
        Log    ${digito}
        Click Element    ${TOKEN_BTN_TECLA_${digito}}
    END
    
ELEMENT IS PRESENT BY XPATH
    [Documentation]    retorna True ou False dependendo se o elemento esta presente na tela | @param: xpath 
    [Arguments]    ${xpath}
    ${c}=    Get Matching Xpath Count    ${xpath}
    IF    ${c} > 0
        RETURN    ${True}
    ELSE
        RETURN    ${False}
    END

BTN_BY_NAME
    [Documentation]    Retorna xpath do botao pelo nome do atributo | @param: name 
    [Arguments]    ${texto}
    [Return]    xpath=//XCUIElementTypeButton[contains(@name,'${texto}')][@visible="true"]

ELEMENT_BY_TEXT
    [Documentation]    Retorna xpath se o texto está presente na tela | @param: texto 
    [Arguments]    ${texto}
    [Return]    xpath=(//*[contains(@value,'${texto}')])[last()]

ELEMENT_BY_TEXT_AND_PRECEDING_SIBLING_BY_NAME
    [Documentation]    Retorna xpath do elemento que antecede, se ele contem o nome do atributo | @param: name 
    [Arguments]    ${text}    ${name}
    [Return]    xpath=//*[contains(@value,'${text}')]//preceding-sibling::*[contains(@name,'${name}')]

ELEMENT_BY_TEXT_AND_FOLLOWING_SIBLING_BY_NAME
    [Documentation]    Retorna xpath do elemento que sucede, se ele contem o nome do atributo | @param: name 
    [Arguments]    ${text}    ${name}
    [Return]    xpath=//*[contains(@value,'${text}')]//following-sibling::*[contains(@name,'${name}')]


#################  DADO  #################
Dado que estou na tela de login do Meu BMG
    Abrir a tela de login


#################  QUANDO  #################
Quando insiro meus dados corretamente
    [Arguments]             ${cpf}      ${senha}
    Fazer login             ${cpf}      ${senha}
    Run Keyword And Ignore Error    Pular token
    Seguir para a home
    Validar que estou logado

Quando clico nos botões
    [Arguments]                                   ${botao1}    ${botao2}
    Quando clico no botão                         ${botao1}
    Quando clico no botão                         ${botao2}

#################    E    #################

E informo uma senha incorreta
    Digitar a senha    @{caracteres_senha_errada}
    

E clico no botao 
   [Arguments]                           ${text}
   Wait Until Page Contains              ${text}	    ${TIMEOUT}
   Click Text 				                 ${text}

E clico no botao com o texto "${texto}"
    ${elemento}    BTN_BY_NAME    ${texto}
    Wait Until Element Is Visible    ${elemento}    ${TIMEOUT}
    Click Element    ${elemento}

E visualizo a mensagem
    [Arguments]     ${mensagem}
    Wait Until Page Contains                    ${mensagem}    ${TIMEOUT}
    Page Should Contain Text                    ${mensagem}

#################  ENTAO  #################

Então devo visualizar a mensagem  
    [Arguments]     ${mensagem}
    Wait Until Page Contains                    ${mensagem}    ${TIMEOUT}
    Page Should Contain Text                    ${mensagem}

Então não devo visualizar a mensagem
    [Arguments]     ${mensagem}
    Page Should Not Contain Text                ${mensagem}

Então sou redirecionado para a url
    [Arguments]    ${site}
    Wait Until Element Is Visible    ${URL}
    Element Should Contain Text      ${URL}    ${site}

Então sou redirecionado para tela de Informe seu e CPF
    Wait Until Element Is Visible    ${LOGIN_INPUT_CPF}    ${TIMEOUT}

Então visualizo a FAQ
    [Arguments]    ${mensagem}
    Então visualizo a mensagem    ${mensagem}

################# GERAL #################

Acessar menu lateral
    Clicar no botao    ${HOME_BTN_MENU}
    Verificar se elemento está visível    ${HOME_BTN_ACESSO_RAPIDO}

Selecionar a opcao
    [Arguments]    ${opcao}
    Swipe Up to element    xpath=//XCUIElementTypeStaticText[@name="${opcao}"]
    Clicar no botao    xpath=//XCUIElementTypeStaticText[@name="${opcao}"]

Limpar texto do campo
    [Arguments]    ${localizador}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Click Element    ${localizador}
    Clear Text    ${localizador}

Inserir texto no elemento selecionado
    [Arguments]    ${texto}
    Input Text Into Current Element    ${texto}
    
Exibir duda 
    [Arguments]            ${cpf}      ${senha}
    Fechar permissoes app  
    Fazer login            ${cpf}      ${senha}   
    Seguir para a home
    Acessar duda

Exibir home 
    [Arguments]            ${cpf}      ${senha}
    Fechar permissoes app  
    Fazer login            ${cpf}      ${senha}   
    Seguir para a home

validar modal
    [Arguments]    ${elemento}    ${mensagem}    
    Wait Until Element Is Visible    ${elemento}    ${TIMEOUT}
    Page Should Contain Text         ${mensagem}
    

Verificar se elemento está visível
    [Arguments]    ${elemento}
    Wait Until Element Is Visible                    ${elemento}       ${TIMEOUT}
    Page Should Contain Element                      ${elemento}

Verificar se elemento está presente
    [Arguments]    ${elemento}
    Page Should Contain Element                      ${elemento}    ${TIMEOUT}
 
Verificar se o texto está visível
    [Arguments]    ${text}
    Wait Until Page Contains                     ${text}       ${TIMEOUT}
    Page Should Contain Text                     ${text}

Clicar no botao
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}    ${TIMEOUT}
    Click Element                    ${elemento}

Clicar no elemento
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}    ${TIMEOUT}     
    Click Element                    ${elemento}

Abrir hint duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible              ${localizador}    ${TIMEOUT}           
    Click Element                              ${localizador}

Fechar hint duda 
    [Arguments]    ${localizador}
    Wait Until Element Is Visible              ${localizador}    ${TIMEOUT}           
    Click Element                              ${localizador}

Clicar botão entendi duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible              ${localizador}    ${TIMEOUT}           
    Click Element                              ${localizador}

Clicar botao x na duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible              ${localizador}    ${TIMEOUT}           
    Click Element                              ${localizador}

Validar mensagem         
    [Arguments]                                ${mensagem}    
    Wait Until Page Contains                   ${mensagem}       ${TIMEOUT}   
    Page Should Contain Text                   ${mensagem}

Validar mensagem com Swipe
    [Arguments]                                ${mensagem}    
    Swipe para validar o texto na tela         90    88   10   88     500    ${mensagem}

Validar que não exibe a mensagem         
    [Arguments]                                ${mensagem}    
    Wait Until Page Contains                   ${mensagem}       ${TIMEOUT}   
    Page Should Not Contain Text               ${mensagem}
    
Inserir texto
    [Arguments]                                ${localizador}    ${text}
    Wait Until Element Is Visible              ${localizador}    ${TIMEOUT}
    Input Text                                 ${localizador}    ${text}
    Fechar teclado

Fechar teclado
    ${teclado}=    Run Keyword And Return Status    Element Should Be Visible    ${FECHAR_TECLADO}
    Run Keyword If    '${teclado}' == '${true}'    Clicar no botao    ${FECHAR_TECLADO}

Swipe para baixo 
    Sleep    2
    Do Swipe By Percent      50     50     50    10    1000

Permitir localizaçao
    Clicar no botao    ${HOME_BTN_PERMITIR_LOCALIZACAO}

Swipe para validar elemento
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    1s
        ${STATUS}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${elemento}    timeout=2s
        IF    '${STATUS}' == '${true}'
            Exit For Loop
        ELSE
            Do Swipe By Percent      ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
        END
    END
    Run Keyword If    ${INDEX}>=15    Fail    Elemento ${elemento} não encontrado.

Swipe para validar o texto na tela
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${texto}
    FOR    ${INDEX}    IN RANGE    1    16
            ${STATUS}=    Run Keyword And Return Status    Page Should Contain Text    ${texto}
            IF    '${STATUS}' == '${true}'
                Exit For Loop
            ELSE
                Do Swipe By Percent      ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
            END
        END
    Run Keyword If    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe Up to element
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    2s
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent      50    70    50    20    
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe Up
    Do Swipe By Percent    50    80    50    25    

Swipe Down to element
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    2s
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent    50    20    50    70
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe Down
    Do Swipe By Percent    50    25    50    80

Swipe Up in specific element
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${element}  
    ${element_location}=    Get Element Location    ${element}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.7)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.3)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1

Swipe Down in specific element
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${element}  
    ${element_location}=    Get Element Location    ${element}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.3)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.7)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1

Clicar no botao com sleep
    [Arguments]    ${elemento}    ${sleep}
    Wait Until Element Is Visible    ${elemento}
    Sleep    ${sleep}
    Click Element                    ${elemento}


Verificar se elemento está visível com tempo de espera
    [Arguments]    ${elemento}    ${tempo}
    Wait Until Element Is Visible              ${elemento}    ${tempo}
    Page Should Contain Element                ${elemento}

Clicar no botão até ele não estar mais visível
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}
    FOR     ${INDEX}    IN RANGE    1    16
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Click Element    ${elemento}
                Sleep    1
            ELSE
                Exit For Loop
            END
        END
    Run Keyword If    ${INDEX}>=15    Fail    Elemento Não encontrado.

Verificar se elemento não está visível
    [Arguments]    ${elemento}
    Page Should Not Contain Element    ${elemento}

Clicar até encontrar o elemento para validar
    [Arguments]    ${elementoclicar}        ${elementoencontrar}
    FOR     ${INDEX}    IN RANGE    1    13
            ${STATUS}=    Run Keyword And Return Status    Page Should Contain Element    ${elementoencontrar}
            IF    '${STATUS}' == '${true}'
                Exit For Loop
            ELSE
                Element Should Be Disabled    ${elementoclicar}
            END
        END
    Run Keyword If    ${INDEX}>=12    Fail    Elemento Não encontrado.

Clicar até encontrar o elemento
    [Arguments]    ${elementoclicar}        ${elementoencontrar}
    FOR     ${INDEX}    IN RANGE    1    13
            ${STATUS}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${elementoencontrar}    2s
            IF    '${STATUS}' == '${true}'
                Exit For Loop
            ELSE
                Click Element    ${elementoclicar}
            END
        END
    Run Keyword If    ${INDEX}>=12    Fail    Elemento Não encontrado.

Fechar permissoes app 
    Wait Until Element Is Visible              ${APP_FECHAR_PERMISSOES}    ${TIMEOUT}           
    Click Element                              ${APP_FECHAR_PERMISSOES}   

Aceitar permissao da camera
    Accept Alerts    Permitir
    Accept Alerts    Allow
    Accept Alerts    OK

Fechar modal NPS 
    #Wait Until Element Is Visible              ${HOME_VIEW}                ${TIMEOUT}
    ${STATUS}   ${condition}=    Run Keyword And Ignore Error    Wait Until Page Contains Element     ${LOGIN_BTN_FECHAR_MODAL_NPS}    timeout=15   error=false
    Run Keyword If     '${STATUS}' == 'PASS'
    ...     Click Element   ${LOGIN_BTN_FECHAR_MODAL_NPS}   
    ...     ELSE IF    '${STATUS}' == 'FAIL'
    ...     Click Element   ${HOME_BTN_PULAR_DUDA} 

Pegar próximo dia útil
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    IF         ${current_weekday} == 5
        ${days_to_add}=    Set Variable    3
    ELSE IF    ${current_weekday} == 6
        ${days_to_add}=    Set Variable    2
    ELSE
        ${days_to_add}=    Set Variable    1
    END
    ${next_date}=      Add Time To Date    ${current_date}    ${days_to_add} days
    ${next_weekday}=   Convert Date    ${next_date}    result_format=%Y-%m-%d
    [Return]    ${next_weekday}

Pegar próximo segundo dia útil
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    IF         ${current_weekday} == 5
        ${days_to_add}=    Set Variable    4
    ELSE IF    ${current_weekday} == 6
        ${days_to_add}=    Set Variable    3
    ELSE IF    ${current_weekday} == 4
        ${days_to_add}=    Set Variable    4
    ELSE
        ${days_to_add}=    Set Variable    2
    END
    ${next_date}=      Add Time To Date    ${current_date}    ${days_to_add} days
    ${next_weekday}=   Convert Date    ${next_date}    result_format=%Y-%m-%d
    [Return]    ${next_weekday}

Pegar próximo final de semana
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    ${days_to_add}=         Evaluate    6 - int(${current_weekday})
    ${next_date}=           Add Time To Date    ${current_date}    ${days_to_add} days
    ${next_weekend}=        Convert Date    ${next_date}    result_format=%Y-%m-%d
    [Return]    ${next_weekend}

Procurar elemento na tela
    [Arguments]    ${elemento}
    Esperar tela carregar elemento  ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE IF    ${INDEX}<=2
            Swipe Down
        ELSE
            Swipe Up
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.