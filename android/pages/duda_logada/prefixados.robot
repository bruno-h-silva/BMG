*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_INVESTIR_TXT_VIEW_VOLTAR_AO_MENU_PRINCIPAL}             xpath=//android.widget.TextView[@resource-id='${prefixo_qa}/descriptionTextView' and @text='Voltar ao menu principal']
${DUDA_INVESTIR_TXT_VIEW_FINALIZAR}                            xpath=//android.widget.TextView[@resource-id='${prefixo_qa}/descriptionTextView' and @text='Finalizar']

*** Keywords ***
