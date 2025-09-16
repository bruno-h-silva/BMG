*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_TXT_AUXILIO_EMERGENCIAL}            xpath=(//XCUIElementTypeStaticText[@name="Auxílio Emergencial"][@visible="true"])
${DUDA_TXT_AUXILIO_SAIBA_MAIS}             xpath=(//XCUIElementTypeStaticText[@name="Saiba mais"][@visible="true"])
${DUDA_TXT_AUXILIO_BRASIL}                 xpath=(//XCUIElementTypeStaticText[@name="Auxílio Brasil"][@visible="true"])
${DUDA_TXT_AUXILIO_SITE_CAIXA}             xpath=(//XCUIElementTypeStaticText[@name="Site da Caixa"][@visible="true"])
${DUDA_TXT_AUXILIO_BRASIL_SITE_CAIXA}      xpath=(//XCUIElementTypeStaticText[@name="Site da CAIXA"][@visible="true"])



*** Keywords ***

Acessar o Auxilio Emergencial
    Swipe para encontrar elemento com sleep no click     90    90    10      40     100        ${DUDA_TXT_AUXILIO_EMERGENCIAL}

Acessar o site da Caixa
    Swipe para baixo
    Clicar no botao       ${DUDA_TXT_AUXILIO_SITE_CAIXA}

Acessar auxilio Brasil
    Swipe para baixo
    Clicar no botao        ${DUDA_TXT_AUXILIO_BRASIL}

Acessar o saiba mais auxilio
    Swipe para baixo    
    Clicar no botao        ${DUDA_TXT_AUXILIO_SAIBA_MAIS}

Acessar site o site da Caixa Auxilio Brasil
    Swipe para baixo
    Clicar no botao        ${DUDA_TXT_AUXILIO_BRASIL_SITE_CAIXA}  
