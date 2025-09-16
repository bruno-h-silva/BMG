*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_OPCOES_LIMITE_CARTOES}                            xpath=(//XCUIElementTypeStaticText[@name='Limites dos Cartões '][@visible="true"])
${DUDA_OPCOES_MELHOR_DIA_COMPRA}                         xpath=(//XCUIElementTypeStaticText[@name='Melhor dia de compra dos Cartões'][@visible="true"])
${DUDA_BTN_PAGAR_CONTA}                                  xpath=(//XCUIElementTypeStaticText[@name="Pagar Conta "][@visible="true"])
${DUDA_BTN_LER_COD_BARRAS}                               xpath=(//XCUIElementTypeStaticText[@name="Ler código de barras"][@visible="true"])
${DUDA_BTN_FAZER_INVESTIMENTO}                           xpath=(//XCUIElementTypeStaticText[@name="Fazer um investimento"][@visible="true"])
${DUDA_BTN_FATURA_CARTAO}                                xpath=(//XCUIElementTypeStaticText[@name="Fatura do cartão "][@visible="true"])
${DUDA_OPCOES_FAZER_TRANSFERENCIA}                       xpath=(//XCUIElementTypeStaticText[@name="Fazer Transferência "][@visible="true"])
${DUDA_OPCOES_SALDO_DOS_INVESTIMENTOS}                   xpath=(//XCUIElementTypeStaticText[contains(@name,'Saldo dos meus investimentos')][@visible="true"])
${DUDA_OPCOES_EXTRATO_DA_CONTA}                          xpath=(//XCUIElementTypeStaticText[contains(@name,'Extrato da conta corrente')][@visible="true"])
${DUDA_OPCOES_TXT_VIEW_VER_OPCOES}                       xpath=/(//XCUIElementTypeStaticText[contains(@name,'Ver opções')][@visible="true"])
${DUDA_OPCOES_CONSULTAR_SALDO}                           xpath=(//XCUIElementTypeStaticText[@name="Consultar Saldo "][@visible="true"])
${DUDA_OPCOES_EXTRATO_DO_CARTAO}                         xpath=(//XCUIElementTypeStaticText[@name="Extrato do cartão "][@visible="true"])

*** Keywords ***
 