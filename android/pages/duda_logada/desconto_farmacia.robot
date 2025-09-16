*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_TEXTVIEW_DESCONTO_PRESENCIAL}            xpath=//android.widget.TextView[contains(@text,"Aqui no Bmg você tem desconto em compras presenciais nas redes Drogaria São Paulo e Drogarias Pacheco!")]
${DUDA_BTN_HINT}                                xpath=//android.widget.ImageButton[@content-desc="Informação"]
${DUDA_TEXTVIEW_VALE_LEMBRAR}                   xpath=//android.widget.TextView[@text="Vale lembrar:"]
${DUDA_BTN_VEJA_O_REGULAMENTO}                  xpath=//android.widget.Button[@text="Veja o Regulamento "]
${DUDA_BTN_CONHECER_CARTOES_FARMACIA}           xpath=//android.widget.Button[@text="Conhecer cartões Bmg"]
${DUDA_URL_BAR}                                 id=com.android.chrome:id/url_bar