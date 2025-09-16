*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${RECUPERAR_BTN_ALTERAR_SENHA}                                xpath=//android.widget.Button[@text='Alterar senha']
${RECUPERAR_BTN_FALAR_ESPECIALISTA}                           xpath=//android.widget.Button[@text='Falar com um especialista']
${RECUPERAR_CARTAO_EXIBIDO}                                   id=${prefixo_qa}/constraintCardsAdapterClickAction
${RECUPERAR_TXT_ALTERAR_SENHA_CARTAO}                         id=${prefixo_qa}/textViewChangePasswordFragmentInfo