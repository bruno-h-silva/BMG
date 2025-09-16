*** Settings ***
Resource    base.robot

*** Variables ***
${APP_NAME}                           qa-bmg.app
${APP}                                ${CURDIR}/../apps/${APP_NAME}
${ENV}                                qa    # Não remover essa linha - valor padrão de    "../resources/dados/${ENV}.yaml"
${TIMEOUT}                            60
###Criar as variáveis abaixo com os valores dos dados de acesso ao Browserstack no arquivo variables.robot (mencionado abaixo).
${REMOTE_URL}                         http://${USERNAME_BS}:${ACCESS_KEY_BS}@hub-cloud.browserstack.com/wd/hub
${BROWSERSTACK_APP_ID}                bs://4375b1c3f23abddaf4fa0887ddcd81cadb53d967
${BUNDLE_ID}                          br.com.bancobmg.banco-digital-bmg.qa
${PLATFORM_NAME}                      iOS
${AUTOMATION_NAME}                    XCUITest
${XCODEORGID}                         XBFD65PL86
${IOS_INSTALL_STRATEGY}               ios-deploy

${prefixo_qa}                         br.com.bancobmg.bancodigital.qa:id

################################################################################################################################
#!!!Criar um arquivos dentro da pasta resources com o nome "variables.robot" e colocar as demais variáveis individuais nele
#!!!Variáveis obrigatórias nesse arquivo: ${PLATFORM}, ${USERNAME_BS}, ${ACCESS_KEY_BS} e variáveis das capabilities do appium para exeução local
#!!! ${PLATFORM} Deverá conter apenas os valores "local" ou "bs" dependendo de qual ambiente você for querer executar os testes
################################################################################################################################

*** Keywords ***
Open App
    IF    '${PLATFORM}' == 'bs'
        Abrir app BS
    ELSE IF    '${PLATFORM}' == 'local'
        Abrir app local
    END

Abrir app local
    Set Appium Timeout    ${TIMEOUT}
    Open Application    ${LOCAL_URL}    #Criar variável no arquivo variables.robot
    ...    automationName=${AUTOMATION_NAME}
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${PLATFORM_VERSION}    #Criar variável no arquivo variables.robot
    ...    deviceName=${DEVICE_NAME}    #Criar variável no arquivo variables.robot
    ...    udid=${UDID}    #Criar variável no arquivo variables.robot
    ...    bundleId=${BUNDLE_ID}
    Setup variaveis globais

Abrir app BS
    Set Appium Timeout    ${TIMEOUT}
    Run Only Once         Suite Setup
    ${time_identifier}    Get Parallel Value For Key    suite_start_time
    Log To Console    ${time_identifier} 

    ${valuesetname}=        Acquire Value Set
    Log to console          ${valuesetname}
 
    ${PLATFORM_VERSION_BS}=    Get Value From Set   platformVersion
    Set Global Variable     ${PLATFORM_VERSION_BS}
    Log to console          ${PLATFORM_VERSION_BS}
 
    ${DEVICE_NAME_BS}=         Get Value From Set   deviceName
    Set Global Variable     ${DEVICE_NAME_BS}
    Log to console          ${DEVICE_NAME_BS}

    open application    ${REMOTE_URL}
    ...    app=${BROWSERSTACK_APP_ID}
    ...    name=${TEST NAME}
    ...    buildName=${PLATFORM_NAME} - ${SUITE NAME} -
    ...    projectName=Meu BMG
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${PLATFORM_VERSION_BS}
    ...    deviceName=${DEVICE_NAME_BS}
    ...    browserstack.enablePasscode=${true}
    ...    browserstack.geoLocation=BR
    ...    browserstack.interactiveDebugging=${true}
    ...    browserstack.buildIdentifier=${time_identifier}
    ...    browserstack.browserstackLocal=${true}
    ...    browserstack.testObservability=${true}
    ...    browserstack.acceptInsecureCerts=${true}
    ...    browserstack.resignApp=${false}
    ...    browserstack.networkLogs=${true}
    ...    appium:appInstallStrategy=${IOS_INSTALL_STRATEGY}
    ${session_id}=    Evaluate    sys.modules['robot.libraries.BuiltIn'].BuiltIn().get_library_instance('AppiumLibrary')._current_application().session_id
    Set Test Variable    ${session_id}
    Setup variaveis globais

Close App
    Run Keyword And Ignore Error    Capture Page Screenshot
    Close All Applications
    IF    '${PLATFORM}' == 'bs'
        Send test results to browserstack    ${session_id}    ${USERNAME_BS}    ${ACCESS_KEY_BS}
    END

Suite Setup
    ${suite_start_time}=    Get Current Date    result_format=%d/%m/%Y - %H:%M:%S
    Set Parallel Value For Key    suite_start_time    ${suite_start_time}
    Register Keyword To Run On Failure    Tirar print ao falhar
    Log To Console    | Ambiente: ${ENV}

Tirar print ao falhar
    Run Keyword And Ignore Error    Capture Page Screenshot

Setup variaveis globais
    @{caracteres_senha}    Separar String    ${user.senha}
    @{caracteres_senha_errada}    Separar String    ${user.senha_errada}
    @{caracteres_senha_cartao}    Separar String    ${user.senha_cartao}
    @{caracteres_senha_errada_cartao}    Separar String    ${user.senha_errada_cartao}
    Set Global Variable    @{caracteres_senha}   
    Set Global Variable    @{caracteres_senha_cartao}   
    Set Global Variable    @{caracteres_senha_errada}   
    Set Global Variable    @{caracteres_senha_errada_cartao}   
