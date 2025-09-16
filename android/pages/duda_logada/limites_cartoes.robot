*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_LIMITES_DA_CONTA}             xpath=//android.widget.Button[@content-desc="Limites da conta"]
${DUDA_BTN_VER_CESTA_SERVICOS}           xpath=//android.widget.Button[@content-desc="Ver minha cesta de serviços"]
${DUDA_BTN_DUVIDAS_FREQUENTES}           xpath=//android.widget.Button[@text="Dúvidas frequentes"]
${DUDA_BTN_LIMITES_PIX}                  xpath=//android.widget.Button[@text="Limites do Pix"]
${DUDA_BTN_DEPOSITO_CONTA}               xpath=//android.widget.Button[@text="Depósito na Conta"]
${DUDA_BTN_200_REAIS}                    xpath=//android.widget.Button[@text="R$200,00"]
${DUDA_BTN_OUTROS_LIMITES}               xpath=//android.widget.TextView[@text='Outros Limites']
${DUDA_TXT_MEUS_LIMITES_PIX}             xpath=//android.widget.TextView[@text='Meus limites de Pix']
${DUDA_BTN_DEPOSITO_BOLETO}             xpath=//android.widget.Button[@text="Depósito por boleto"]
${DUDA_BTN_ESCOLHA_OUTRA_DATA}           xpath=//android.widget.TextView[@text="Escolha outra data"]
${DUDA_BTN_CARTOES_LIMITES_CARTOES}      xpath=//android.widget.Button[@text='Cartões']