*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_CANCELAR_PAGAR}                    xpath=(//XCUIElementTypeStaticText[@name="Cancelar"][@visible="true"])
${DUDA_BTN_LER_CODIGO_BARRAS}                 xpath=(//XCUIElementTypeButton[@name="btn_ler_código_de_barras"][@visible="true"])