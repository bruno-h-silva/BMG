*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_OPCOES_LIMITE_CARTOES}                            xpath=//android.widget.TextView[@text='Limites dos Cartões']
${DUDA_OPCOES_MELHOR_DIA_COMPRA}                         xpath=//android.widget.TextView[@text='Melhor dia de compra dos Cartões']
${DUDA_BTN_PAGAR_CONTA}                                  xpath=//android.widget.TextView[@text="Pagar Conta"]
${DUDA_BTN_LER_COD_BARRAS}                               xpath=//android.widget.Button[@text="Ler o código de barras"]
${DUDA_BTN_FAZER_INVESTIMENTO}                           xpath=//android.widget.TextView[@text="Fazer um investimento"]
${DUDA_BTN_FATURA_CARTAO}                                xpath=//android.widget.TextView[@text="Fatura do cartão"]
${DUDA_OPCOES_FAZER_TRANSFERENCIA}                       xpath=//android.widget.TextView[@text='Fazer Transferência']
${DUDA_OPCOES_SALDO_DOS_INVESTIMENTOS}                   xpath=//android.widget.TextView[@text='Saldo dos meus investimentos']
${DUDA_OPCOES_EXTRATO_DA_CONTA}                          xpath=//android.widget.TextView[@text='Extrato da conta corrente']
${DUDA_OPCOES_TXT_VIEW_VER_OPCOES}                       xpath=//android.widget.TextView[contains(@text,'Ver opções')]
${DUDA_OPCOES_CONSULTAR_SALDO}                           xpath=//android.widget.TextView[@text='Consultar Saldo']
${DUDA_OPCOES_EXTRATO_DO_CARTAO}                         xpath=//android.widget.TextView[@text='Extrato do cartão']

*** Keywords ***
 