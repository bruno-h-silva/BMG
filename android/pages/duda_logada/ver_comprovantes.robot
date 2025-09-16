*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${VER_COMPROVANTES_BTN_OK_CALENDARIO}						      xpath=//android.widget.Button[@text="OK"]
${VER_COMPROVANTES_TXT_COMPROVANTES}						      xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/tipo_plano_text_view"]
${VER_COMPROVANTES_BTN_ULTIMOS_15_DIAS}                     xpath=//android.widget.Button[@text="Últimos 15 dias"]
${DUDA_BTN_CANCELAR_VER_COMPROVANTES}                       xpath=//android.widget.Button[@content-desc="Cancelar"]
${VER_COMPROVANTES_COMPROVANTES}                            id=br.com.bancobmg.bancodigital.qa:id/favorecidos_mais_utilizados_recyclerview

*** Keywords ***
Clicar na opcao de ver comprovantes
   [Arguments]     ${opcao}
   Sleep  5
   Swipe para encontrar elemento    90    98    10    98     3000        xpath=//android.widget.Button[@text="${opcao}"]

Selecionar data
  [Arguments]    ${data}
  Clicar no elemento    xpath=//android.view.View[@text="${data}"]

Clicar em fechar comprovante
   Clicar no botao    ${PIX_BTN_FECHAR_FECHAR_JANELA}   

Clicar no botão enviar pix
   Swipe para encontrar elemento     50    90    50    20     1000       ${PIX_BTN_ENVIAR_REVISAO}
   #Adicionar senha Token

