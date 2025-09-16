*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_ENCERRAMENTO_CONTA_BTN_CANCELAR_CONTA}		            xpath=(//XCUIElementTypeButton[@name="btn_Cancelar_conta"][@visible="true"])
${DUDA_ENCERRAMENTO__CONTA_BTN_QUERO_CANCELAR_MSM_ASSIM}        xpath=(//XCUIElementTypeStaticText[@name="Quero cancelar mesmo assim"][@visible="true"])
*** Keywords ***