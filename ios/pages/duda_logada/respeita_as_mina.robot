*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${VIDEO_YOUTUBE_CORINTHIANS_TV}		          xpath=//XCUIElementTypeLink[@name="Corinthians TV"]
${DUDA_BTN_ACESSAR_LOJA_TIMAO}                xpath=(//XCUIElementTypeStaticText[@name="Loja do Timão"][@visible="true"])
${DUDA_BTN_CAMPANHA_NAO_E_NAO}                xpath=(//XCUIElementTypeStaticText[@name="Campanha Não é não"][@visible="true"])

*** Keywords ***