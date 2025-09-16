*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_BTN_ALTERAR_DADOS}              xpath=//android.widget.TextView[contains(@text, 'Alterar dados cadastrais')]
${DUDA_BTN_VOLTAR_MENU}                xpath=//android.widget.TextView[contains(@text, 'Voltar ao menu principal')]
${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}    xpath=//android.widget.TextView[contains(@text, 'Finalizar')]

*** Keywords ***
