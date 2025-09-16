*** Settings ***
Resource    base.robot


*** Variables ***
${APP_NAME}                           app-meuBmg-qa-4.apk
${APP}                                ${CURDIR}/../apk/${APP_NAME}
${ENV}                                qa    # Não remover essa linha - valor padrão de    "../resources/test_data/${ENV}.yaml"
${TIMEOUT}                            60

###Criar as variáveis abaixo com os valores dos dados de acesso ao Browserstack no arquivo variables.robot (mencionado abaixo).
${REMOTE_URL}                         http://${USERNAME_BS}:${ACCESS_KEY_BS}@hub-cloud.browserstack.com/wd/hub
${BROWSERSTACK_APP_ID}                bs://fd99f6c965add1c5bda9556ba829eff7ec9237e3
${PACKAGE}                            br.com.bancobmg.bancodigital.qa
${MAIN}                               br.com.bancobmg.bancodigital.core.activities.SplashActivity
${PLATFORM_NAME}                      Android
${AUTOMATION_NAME}                    UIAutomator2

${prefixo_qa}                         br.com.bancobmg.bancodigital.qa:id

################################################################################################################################
#!!!Criar um arquivos dentro da pasta resources com o nome "variables.robot" e colocar as demais variáveis individuais nele
#!!!Variáveis obrigatórias nesse arquivo: ${PLATFORM}, ${USERNAME_BS}, ${ACCESS_KEY_BS} e variáveis das capabilities do appium para exeução local
#!!!Deverá conter apenas os valores "local" ou "bs" dependendo de qual ambiente você for querer executar os testes
################################################################################################################################

*** Keywords ***
Open App
    IF    '${PLATFORM}' == 'bs'
        Abrir app BS
    ELSE IF    '${PLATFORM}' == 'local'
        Abrir app local
    END


Abrir app local
    Log To Console    | Ambiente: ${ENV}

    open application    ${LOCAL_URL}     #Criar variável no arquivo variables.robot
    ...    automationName=${AUTOMATION_NAME}
    #...    app=${APP}
    # ...    platformVersion=${PLATFORM_VERSION}
    ...    appActivity=${MAIN}
    ...    appPackage=${PACKAGE}
    ...    platformName=${PLATFORM_NAME}
    ...    enableMultiWindows=${true}
    ...    disableWindowAnimation=${true}
    ...    autoGrantPermissions=${true}
    ...    appWaitPackage=${PACKAGE}


Abrir app BS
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
    ...    browserstack.geoLocation=Br
    ...    browserstack.interactiveDebugging=${true}
    ...    browserstack.buildIdentifier=${time_identifier}
    ...    browserstack.browserstackLocal=${true}
    ...    browserstack.testObservability=${true}
    ...    unicodeKeyboard=${true}
    ...    autoGrantPermissions=${true}
    ${session_id}=    Evaluate    sys.modules['robot.libraries.BuiltIn'].BuiltIn().get_library_instance('AppiumLibrary')._current_application().session_id
    Set Test Variable    ${session_id}

Close App
    Run Keyword And Ignore Error    Capture Page Screenshot
    Close All Applications
    Run    adb shell pm clear ${PACKAGE}
    IF    '${PLATFORM}' == 'bs'
        Send test results to browserstack    ${session_id}    ${USERNAME_BS}    ${ACCESS_KEY_BS}
    END

Suite Setup
    Set Appium Timeout    ${TIMEOUT}
    ${suite_start_time}=    Get Current Date    result_format=%d/%m/%Y - %H:%M:%S
    Set Parallel Value For Key    suite_start_time    ${suite_start_time}
    Register Keyword To Run On Failure    Tirar print ao falhar
    Log To Console    | Ambiente: ${ENV}

Tirar print ao falhar
    Run Keyword And Ignore Error    Capture Page Screenshot