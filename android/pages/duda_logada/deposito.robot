*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_VALOR}               xpath=//android.widget.Button[contains(@text, '100')]
${DUDA_BTN_DIA_UTIL1}           xpath=//androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[1]/android.view.ViewGroup/android.view.ViewGroup/android.widget.TextView
${DUDA_BTN_DIA_UTIL2}           xpath=//androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[2]/android.view.ViewGroup/android.view.ViewGroup/android.widget.TextView
${DUDA_BTN_DIA_UTIL3}           xpath=//androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[3]/android.view.ViewGroup/android.view.ViewGroup/android.widget.TextView
${DUDA_BTN_DIA_UTIL4}           xpath=//androidx.recyclerview.widget.RecyclerView/android.widget.FrameLayout[4]/android.view.ViewGroup/android.view.ViewGroup/android.widget.TextView        
${DUDA_BTN_ESCOLHER_DIA}        xpath=//android.widget.TextView[@text='Escolha outra data']
${DUDA_COD_DE_BARRAS}           xpath=//android.widget.TextView[@text='Código de barras:']
${DUDA_BTN_BAIXAR_BOLETO}       id=${prefixo_qa}/baixar_boleto_button
${DUDA_BTN_COPIAR_COD_BARRAS}   id=${prefixo_qa}/copiar_codigo_button
${DUDA_BTN_CANCELAR_BOLETO}     xpath=//android.widget.Button[@text='Cancelar']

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
    Swipe para encontrar elemento      90    90    10    90    1000    ${DUDA_BTN_CANCELAR_BOLETO}

Copiar código de barras
    Clicar no elemento    ${DUDA_BTN_COPIAR_COD_BARRAS}
