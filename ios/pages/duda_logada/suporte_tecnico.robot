*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_SUPORTE_PROBLEMAS_PIX}                              xpath=(//XCUIElementTypeStaticText[@name='Problemas com Pix'][@visible="true"])
${DUDA_SUPORTE_PROBLEMAS_APP}                              xpath=(//XCUIElementTypeStaticText[@name='Problemas com app'][@visible="true"])
${DUDA_SUPORTE_PROBLEMAS_PIX_FALAR_BMG}                    xpath=(//XCUIElementTypeStaticText[@name='Falar com o Bmg'][@visible="true"])
${DUDA_SUPORTE_PROBLEMAS_PIX_RECLAMACOES}                  xpath=(//XCUIElementTypeStaticText[@name='Reclamações'][@visible="true"])
${DUDA_SUPORTE_DICAS_SEGURANCA}                            xpath=(//XCUIElementTypeStaticText[@name='Dicas de segurança'][@visible="true"])
${DUDA_SUPORTE_FALAR_ATENDENTE}                            xpath=(//XCUIElementTypeStaticText[@name='Falar com atendente'][@visible="true"])
${DUDA_SUPORTE_ATENDIMENTO_PRESENCIAL}                     xpath=(//XCUIElementTypeStaticText[@name='Atendimento presencial'][@visible="true"])
${DUDA_SUPORTE_BUSCAR_AGENCIA}                             xpath=(//XCUIElementTypeStaticText[@name='Buscar por agência ou loja'][@visible="true"])