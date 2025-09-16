*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_MEU_BMG}                      xpath=(//XCUIElementTypeStaticText[@name='Meu Bmg'][@visible="true"])
${DUDA_BTN_CORINTHIANS}                  xpath=(//XCUIElementTypeStaticText[@name='Corinthians'][@visible="true"])
${DUDA_BTN_VASCO}                        xpath=(//XCUIElementTypeStaticText[@name='Vasco'][@visible="true"])
${DUDA_BTN_GALO}                         xpath=(//XCUIElementTypeStaticText[@name='Galo'][@visible="true"])
${DUDA_BTN_VOZAO}                        xpath=(//XCUIElementTypeStaticText[@name='Vozão'][@visible="true"])
${DUDA_BTN_MENU_INICIAL}                 xpath=(//XCUIElementTypeStaticText[@name='Menu inicial'][@visible="true"])
${DUDA_BTN_FINALIZAR_BENEFICIOS}         xpath=(//XCUIElementTypeStaticText[@name='Finalizar'][@visible="true"])
${DUDA_BTN_SOBRE_PLANOS}                 xpath=(//XCUIElementTypeStaticText[@name='Ver mais sobre os Planos'][@visible="true"])
${DUDA_TXT_PAGE_BENEFICIOS}              xpath=(//XCUIElementTypeStaticText[@name="Planos de Benefícios"][@visible="true"])