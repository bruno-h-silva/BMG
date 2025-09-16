*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_FATURA_TXT_VIEW_VER_LIMITE_CARTAO}                    xpath=//android.widget.TextView[@text="Ver limite do cartão"]
${DUDA_TEXT_VIEW_HOME_CARTOES}                               xpath=//android.view.View[@content-desc="Agora só falta o seu cartão"]
${DUDA_FATURA_TXT_VIEW_VER_FATURA}                           xpath=//android.widget.TextView[@text="Ver fatura"]
${DUDA_FATURA_TXT_VIEW_ALTERAR_DIA_VENCIMENTO}               xpath=//android.widget.TextView[@text="Alterar dia do vencimento"]//following-sibling::android.widget.ImageView
${DUDA_FATURA_TXT_VIEW_CARTAO_ALTERAR_VENCIMENTO}            id=${prefixo_qa}/card_escolha_cartoes
@{MENU_PERIODO_SEGUNDA_VIA}                                  Última fatura fechada    Ver meses anteriores    Cancelar
${DUDA_FATURA_TXT_VIEW_SEGUNDA_VIA_DA_FATURA}                xpath=//android.widget.TextView[@text="2ª via da fatura"]
${DUDA_FATURA_TXT_VIEW_ULTIMA_FATURA_FECHADA}                xpath=//android.widget.TextView[@text="Última fatura fechada"]
${DUDA_FATURA_BTN_VER_FATURA}                                xpath=//android.widget.Button[@text="Ver fatura"]
${DUDA_FATURA_TXT_VIEW_VER_MESES_ANTERIORES}                 xpath=//android.widget.TextView[@text="Ver meses anteriores"]
@{MENU_VER_MESES_ANTERIORES}                                 Ver faturas    Menu inicial    Cancelar 
${DUDA_FATURA_TXT_VIEW_VER_FATURAS}                          xpath=//android.widget.TextView[@text="Ver faturas"]
${TELA_APP_FATURAS}                                          xpath=//android.widget.TextView[@text="Faturas"]

*** Keywords ***