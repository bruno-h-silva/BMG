*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_QUERO_INVESTIR}                        xpath=(//XCUIElementTypeStaticText[@name='Quero investir'][@visible="true"])
${DUDA_BTN_ESPECIALISTA_INVESTIR}                 xpath=(//XCUIElementTypeStaticText[@name='Falar com especialista'][@visible="true"])
${DUDA_BTN_SUPER_POUP}                            xpath=(//XCUIElementTypeStaticText[@name='Super Poup Bmg'][@visible="true"])
${DUDA_TITULO_TELA_INVESTIMENTO}                  xpath=(//XCUIElementTypeStaticText[@name='Investir'][@visible="true"])
${DUDA_BTN_FALAR_WHATSAPP}                        xpath=(//XCUIElementTypeStaticText[@name='Falar no WhatsApp'][@visible="true"])
${DUDA_TITULO_SUPER_POUP}                         xpath=(//XCUIElementTypeStaticText[@name='Simule a sua aplicação'][@visible="true"])