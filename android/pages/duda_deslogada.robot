*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${DUDA_BTN_FALE_COM_DUDA}                            xpath=//android.widget.TextView[contains(@text,'Fale com a Duda')]
${DUDA_BTN_INICIAR_ATENDIMENTO}                      xpath=//android.widget.Button[@text='Iniciar atendimento']
${DUDA_TITLE_IDENTIFICACAO}                          xpath=//android.widget.TextView[@text='Identificação']
${DUDA_BTN_AVALIAR_INFORMACAO}                       xpath=//android.widget.Button[@content-desc="Avaliar informação"]
${DUDA_BTN_MENU_ANTERIOR}                            xpath=//android.widget.Button[@content-desc="Menu anterior"]
${DUDA_BTN_OPCOES_GOOGLE_PLAY}                       xpath=//android.widget.ImageView[@content-desc="Opções"]
${DUDA_TXT_APP_STORE}                                xpath=//android.view.View[@content-desc="App Store"]
${APLICATIVO_BANCO_BMG}                              Banco bmg: cartão, empréstimo
${APP_GOOGLE_PLAY}                                   xpath=/hierarchy/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.FrameLayout/android.widget.FrameLayout/android.widget.FrameLayout/android.view.ViewGroup/android.widget.FrameLayout/android.widget.FrameLayout/android.widget.FrameLayout/android.widget.FrameLayout/androidx.compose.ui.platform.ComposeView/android.view.View/android.view.View/android.view.View[2]
${YOUTUBE_INSCRICOES}                                xpath=//android.widget.Button[@content-desc="Subscriptions"]/android.widget.FrameLayout/android.widget.ImageView

*** Keywords ***
E clico em "${opcao}" da duda deslogada
    ${opcao}              Set Variable        xpath=//android.widget.TextView[@text='${opcao}']
    Clicar no elemento    ${opcao}

E clico em "${opcao}" da duda deslogada com swipe
    ${opcao}              Set Variable        xpath=//android.widget.TextView[contains(@text,'${opcao}')]
    Swipe para validar elemento    50     70     50    10    500    ${opcao}
    Do Swipe By Percent         50     70     50    10    500
    Clicar no elemento    ${opcao}

E clico em "${opcao}" botão da duda deslogada 
    ${opcao}              Set Variable        xpath=//android.widget.Button[contains(@text,'${opcao}')]
    Clicar no elemento    ${opcao}

Então sou direcionado para a página da Google Play para instalar o app "${aplicativo}"
   Wait Until Element Is Visible    ${APP_GOOGLE_PLAY}
   Page Should Contain Text         ${aplicativo} 

Então sou redirecionado para o canal do Youtube no canal "${CANAL_YOUTUBE}"
    Verificar se elemento está visível    ${YOUTUBE_INSCRICOES}
    Verificar se o texto está visível     ${CANAL_YOUTUBE}