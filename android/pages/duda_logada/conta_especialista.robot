*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_CONTA_ESPECIALISTA_FAQ}                        id=${prefixo_qa}/texto
${DUDA_CONTA_ESPECIALISTA_BTN_HINT}                   xpath=//android.widget.ImageButton[@content-desc="Informação"]
${DUDA_BTN_ACESSAR_CONTA_ESPECIALISTA}                xpath=//android.widget.TextView[@text='Saber mais'][1]
${DUDA_TXT_DESPEDIDA}                                 xpath=//android.widget.TextView[@text='Tudo bem! Se precisar, é só chamar!']

*** Keywords ***
