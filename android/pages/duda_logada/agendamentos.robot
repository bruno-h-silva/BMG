*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_VER_OPCOES}              xpath=//android.widget.TextView[@text='Ver opções']
${DUDA_VER_AGENDAMENTOS}            id=${prefixo_${ENV}}/status