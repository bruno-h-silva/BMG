*** Settings ***
Resource    ../../resources/base.robot
 

*** Variables ***

${DUDA_BTN_VALOR}                 id=btn_r$100,00
${DUDA_BTN_DIA_UTIL1}             xpath=(//XCUIElementTypeStaticText[contains(@name,"feira")][1][@visible="true"])
${DUDA_BTN_DIA_UTIL2}             xpath=(//XCUIElementTypeStaticText[contains(@name,"feira")][2][@visible="true"])
${DUDA_BTN_DIA_UTIL3}             xpath=(//XCUIElementTypeStaticText[contains(@name,"feira")][3][@visible="true"])
${DUDA_BTN_DIA_UTIL4}             xpath=(//XCUIElementTypeStaticText[contains(@name,"feira")][4][@visible="true"])
${DUDA_BTN_ESCOLHER_DIA}          xpath=((//XCUIElementTypeStaticText[@name="Escolha outra data"])[@visible="true"])
${DUDA_COD_DE_BARRAS}             id=Código de barras:
${DUDA_BTN_BAIXAR_BOLETO}         id=btn_baixar_boleto
${DUDA_BTN_COPIAR_COD_BARRAS}     id=btn_copiar_código_de_barras
${DUDA_BTN_CANCELAR_BOLETO}       id=btn_cancelar
    

*** Keywords ***

Validar cod de barras
    Verificar se elemento está visível    ${DUDA_COD_DE_BARRAS}

Validar botão baixar boleto
    Verificar se elemento está visível    ${DUDA_BTN_BAIXAR_BOLETO} 

Validar botão copiar cod de barras
    Verificar se elemento está visível    ${DUDA_BTN_COPIAR_COD_BARRAS} 

Validar dias uteis para emissão do boleto
    Verificar se elemento está visível    ${DUDA_BTN_DIA_UTIL1} 
    Verificar se elemento está visível    ${DUDA_BTN_DIA_UTIL2}
    Verificar se elemento está visível    ${DUDA_BTN_DIA_UTIL3}
    Verificar se elemento está visível    ${DUDA_BTN_DIA_UTIL4}

Validar escolher outra data 
    Verificar se elemento está visível    ${DUDA_BTN_ESCOLHER_DIA}  

Validar botão cancelar emissão de boleto deposito pela duda
    Swipe para encontrar elemento    90    88    10    88     3000    ${DUDA_BTN_CANCELAR_BOLETO}

Copiar código de barras
    Clicar no elemento    ${DUDA_BTN_COPIAR_COD_BARRAS}
