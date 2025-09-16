*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_TODOS_LANCAMENTOS}             xpath=//android.widget.Button[@text="Todos Lançamentos"]
${DUDA_BTN_ULTIMOS_7_DIAS}                xpath=//android.widget.Button[@text="Últimos 7 dias"]
${DUDA_BTN_VER_EXTRATO}                   xpath=//android.widget.Button[@text="Ver Extrato"]
${DUDA_TXT_EXTRATO_POUPA}                 xpath=//android.widget.TextView[@text="Extrato Poupa pra Mim"]
${DUDA_BTN_ALTERAR_DADOS_CADASTRAIS}      xpath=//android.widget.TextView[@text="Alterar dados cadastrais"]
