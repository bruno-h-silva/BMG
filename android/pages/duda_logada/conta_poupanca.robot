*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_CONTA_POUPANCA_CONTADIGITAL}                xpath=//android.widget.Button[@text='Conta Digital']
${DUDA_CONTA_POUPANCA_SABERMAIS}                   xpath=//android.widget.TextView[@text='Saber mais']

*** Keywords ***
Quando clico no hint da Duda
    Abrir hint duda    ${DUDA_EMPRESTIMOS_HINT}