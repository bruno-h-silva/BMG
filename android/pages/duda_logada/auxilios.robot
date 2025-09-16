*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_TXT_AUXILIO_EMERGENCIAL}            xpath=//android.widget.TextView[@text="Auxílio Emergencial"]
${DUDA_TXT_AUXILIO_SAIBA_MAIS}             xpath=//android.widget.TextView[@text="Saiba mais"]
${DUDA_TXT_AUXILIO_BRASIL}                 xpath=//android.widget.TextView[@text="Auxílio Brasil"]
${DUDA_TXT_AUXILIO_SITE_CAIXA}             xpath=//android.widget.TextView[@text="Site da Caixa"]
${DUDA_TXT_AUXILIO_BRASIL_SITE_CAIXA}      xpath=//android.widget.TextView[@text="Site da CAIXA"]



*** Keywords ***

Acessar o Auxilio Emergencial
    Swipe para baixo
    Swipe para encontrar elemento com sleep no click     90    90    10      40     200        ${DUDA_TXT_AUXILIO_EMERGENCIAL}

Acessar o site da Caixa
    Swipe para encontrar elemento com sleep no click     90    90    10      40     100        ${DUDA_TXT_AUXILIO_SITE_CAIXA}

Acessar auxilio Brasil
    Swipe para baixo
   Swipe para encontrar elemento                50    50    50      10     2000	           ${DUDA_TXT_AUXILIO_BRASIL}

Acessar o saiba mais auxilio
    Swipe para baixo
    Swipe para encontrar elemento com sleep no click    90    90    10      40     100        ${DUDA_TXT_AUXILIO_SAIBA_MAIS}

Acessar site o site da Caixa Auxilio Brasil
    Swipe para encontrar elemento     90    90    10      40     100        ${DUDA_TXT_AUXILIO_BRASIL_SITE_CAIXA}  
