*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que acessei a Duda Deslogada
    Abrir a tela de login
    Clicar no botao    ${DUDA_BTN_FALE_COM_DUDA}

###QUANDO
Quando clico no botão "Iniciar atendimento"
    Sleep    5s
    Do Swipe By Percent     50    80    50    1    500
    Do Swipe By Percent     50    80    50    1    500
    ${status}=    Run Keyword And Return Status    Element Should Be Visible   ${DUDA_BTN_INICIAR_ATENDIMENTO_POSICAO_2}
    Run Keyword If   '${status}' == '${true}'     Clicar no botao    ${DUDA_BTN_INICIAR_ATENDIMENTO_POSICAO_2}
    Run Keyword If   '${status}' == '${false}'    Clicar no botao    ${DUDA_BTN_INICIAR_ATENDIMENTO}

###E
E clico em "Cartões Bmg"
    Swipe para encontrar elemento    50    90    50    20     1000    ${DUDA_BTN_CARTOES}

E clico no hint ao lado da FAQ para Duda deslogada  
    Swipe para encontrar elemento    50     50     50    10  2000    ${DUDA_BTN_HINT}

E clico em "Entendi"
    Clicar no botao    ${DUDA_BTN_ENTENDI}

E clico em "Abra sua conta"
    Swipe para encontrar elemento    50    75    50    10    250    ${DUDA_BTN_ABRA_CONTA}

E clico em "Menu anterior"
    Swipe para encontrar elemento    80    98    20    98    500    ${DUDA_BTN_MENU_ANTERIOR}

E clico em "Baixar Vozão"
    ${btn_vozao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="Baixar Vozão${SPACE}${SPACE}Bmg Android"][@visible="true"]
    Swipe para encontrar elemento    50    75    50    10    250    ${btn_vozao}

E clico em "Baixar Vozão iOS"
    ${btn_vozao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="Baixar Vozão${SPACE}${SPACE}Bmg iOS"][@visible="true"]
    Swipe para encontrar elemento    50    75    50    10    250    ${btn_vozao}

E clico em "Cadastrar ou excluir chave Pix" da duda deslogada novamente
    ${btn_excluir}              Set Variable        xpath=(//XCUIElementTypeStaticText[@name="Cadastrar ou excluir chave Pix"])[3][@visible="true"]
    Swipe para baixo
    Swipe para baixo
    Swipe para encontrar elemento    50    75    50    10    5000    ${btn_excluir}

E clico no "X" no canto superior direito
    Clicar no botao    ${DUDA_BTN_FECHAR_HINT}

###ENTAO
Então a Duda me redireciona para a URL
    [Arguments]    ${site}
    Validar URL    ${site}

Então sou direcionado para a tela de Identificação
    Verificar se elemento está visível    ${DUDA_TITLE_IDENTIFICACAO}

Então visualizo que o Hint da Duda Deslogada fechou
    Wait Until Page Does Not Contain Element    ${DUDA_BTN_ENTENDI}

Então recebo a FAQ de pesquisa de satisfação
    Wait Until Page Contains    Essa informação foi útil pra você?

Então sou direcionado para a página da Google Play
    Verificar se elemento está visível    ${DUDA_BTN_LOGO_GOOGLE_PLAY}

Então sou redirecionado para a página da App Store
    Verificar se elemento está visível    ${DUDA_BTN_LOGO_APP_STORE}

Então sou direcionado para a página da Google Play para instalar o app "Banco bmg: cartão, empréstimo"
    Sleep    5s
    Wait Until Page Contains    Banco bmg: cartão, empréstimo