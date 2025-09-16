*** Settings ***
Resource    ../android/resources/base.robot

*** Test Cases ***
Teste app homologacao
    [Template]    Teste - Logar no app homologacao
    FOR    ${index}    IN RANGE    1
        Samsung Galaxy S22 Ultra    12.0
        Samsung Galaxy S22 Plus     12.0
        Samsung Galaxy S22          12.0
        Motorola Moto G71 5G        11.0
        Motorola Moto G9 Play       10.0
        Motorola Moto G7 Play       9.0
    END

Teste app coroutines
    [Template]    Teste - Logar no app coroutines
    FOR    ${index}    IN RANGE    1
        Samsung Galaxy S22 Ultra    12.0
        Samsung Galaxy S22 Plus     12.0
        Samsung Galaxy S22          12.0
        Motorola Moto G71 5G        11.0
        Motorola Moto G9 Play       10.0
        Motorola Moto G7 Play       9.0
    END

*** Keywords ***
Teste - Logar no app homologacao
    [Arguments]    ${dispositivo}    ${versao}
    Set Appium Timeout    ${TIMEOUT}
    Register Keyword To Run On Failure    Tirar print ao falhar
    open application    ${REMOTE_URL} 
    ...    app=bs://74c5677cbdc1aa03b345cd0565121b9778e4f8e0
    ...    name=${TEST NAME} - ${dispositivo} - ${versao}
    ...    buildName=TESTE LOGIN - HOMOLOGACAO
    ...    projectName=Meu BMG
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${versao}
    ...    deviceName=${dispositivo}
    ...    browserstack.enablePasscode=${true}
    ...    browserstack.geoLocation=Br
    ...    browserstack.interactiveDebugging=${true}
    ...    browserstack.browserstackLocal=${true}
    ...    browserstack.testObservability=${true}
    ...    unicodeKeyboard=${true}
    ...    autoGrantPermissions=${true}
    ${session_id}=    Evaluate    sys.modules['robot.libraries.BuiltIn'].BuiltIn().get_library_instance('AppiumLibrary')._current_application().session_id
    Set Test Variable    ${session_id}
    Abrir a tela de login - Teste homologacao
    Run Keyword And Ignore Error    Capture Page Screenshot
    Terminate Application    br.com.bancobmg.bancodigital.homologacao
    Activate Application     br.com.bancobmg.bancodigital.homologacao
    Abrir a tela de login - Teste homologacao
    Run Keyword And Ignore Error    Capture Page Screenshot
    Close Application
    [Teardown]    Send keyword results to browserstack    ${session_id}    ${USERNAME_BS}    ${ACCESS_KEY_BS}

Teste - Logar no app coroutines
    [Arguments]    ${dispositivo}    ${versao}
    Set Appium Timeout    ${TIMEOUT}
    Register Keyword To Run On Failure    Tirar print ao falhar
    open application    ${REMOTE_URL} 
    ...    app=bs://e74ae403dcc45c8eb9e6ad8173dc8ece9134fe22
    ...    name=${TEST NAME} - ${dispositivo} - ${versao}
    ...    buildName=TESTE LOGIN - COROUTINES
    ...    projectName=Meu BMG
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${versao}
    ...    deviceName=${dispositivo}
    ...    browserstack.enablePasscode=${true}
    ...    browserstack.geoLocation=Br
    ...    browserstack.interactiveDebugging=${true}
    ...    browserstack.browserstackLocal=${true}
    ...    browserstack.testObservability=${true}
    ...    unicodeKeyboard=${true}
    ...    autoGrantPermissions=${true}
    ${session_id}=    Evaluate    sys.modules['robot.libraries.BuiltIn'].BuiltIn().get_library_instance('AppiumLibrary')._current_application().session_id
    Set Test Variable    ${session_id}
    Abrir a tela de login - Teste coroutines
    Run Keyword And Ignore Error    Capture Page Screenshot
    Terminate Application    br.com.bancobmg.bancodigital.qa
    Activate Application     br.com.bancobmg.bancodigital.qa
    Abrir a tela de login - Teste coroutines
    Run Keyword And Ignore Error    Capture Page Screenshot
    Close Application
    [Teardown]    Send keyword results to browserstack    ${session_id}    ${USERNAME_BS}    ${ACCESS_KEY_BS}

Abrir a tela de login - Teste homologacao
    FOR    ${INDEX}    IN RANGE    1    11
        ${FECHAR}=    Run Keyword And Return Status    Element Should Be Visible    id=br.com.bancobmg.bancodigital.homologacao:id/imageViewBottomSheetPermissionsAppClose
        ${ENTRAR}=    Run Keyword And Return Status    Element Should Be Visible    id=br.com.bancobmg.bancodigital.homologacao:id/button_fragment_logar_entrar
        IF    '${FECHAR}' == '${true}'
            Click Element     id=br.com.bancobmg.bancodigital.homologacao:id/imageViewBottomSheetPermissionsAppClose
            Exit For Loop
        ELSE IF    '${ENTRAR}' == '${true}'
            Exit For Loop
        ELSE
            Run Keyword If    ${INDEX}>=10    Fail    Botao 'Entrar' nao encontrado.
        END
    END

Abrir a tela de login - Teste coroutines
    FOR    ${INDEX}    IN RANGE    1    11
        ${FECHAR}=    Run Keyword And Return Status    Element Should Be Visible    id=br.com.bancobmg.bancodigital.qa:id/imageViewBottomSheetPermissionsAppClose
        ${ENTRAR}=    Run Keyword And Return Status    Element Should Be Visible    id=br.com.bancobmg.bancodigital.qa:id/button_fragment_logar_entrar
        IF    '${FECHAR}' == '${true}'
            Click Element     id=br.com.bancobmg.bancodigital.qa:id/imageViewBottomSheetPermissionsAppClose
            Exit For Loop
        ELSE IF    '${ENTRAR}' == '${true}'
            Exit For Loop
        ELSE
            Run Keyword If    ${INDEX}>=10    Fail    Botao 'Entrar' nao encontrado.
        END
    END