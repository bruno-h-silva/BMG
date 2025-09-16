*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_AVALIAR_ATENDIMENTO}                xpath=//android.widget.TextView[@text='Avaliar atendimento']
${DUDA_TXT_CORINTHIANS_AVALIAR}                xpath=//android.widget.TextView[@text='O que acha de avaliar nossa conversa? De acordo com sua experiência selecione a sua nota.']
${DUDA_TXT_CORINTHIANS_MENU)OPCOES}            xpath=//android.widget.TextView[@text='Veja as opções que eu tenho para você:']