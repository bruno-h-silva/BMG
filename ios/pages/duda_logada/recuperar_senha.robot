*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${RECUPERAR_BTN_ALTERAR_SENHA}                                xpath=(//XCUIElementTypeStaticText[@name='Alterar senha'][@visible="true"])
${RECUPERAR_BTN_FALAR_DUDA}                                   xpath=(//XCUIElementTypeStaticText[@name='Falar com a Duda'][@visible="true"])
${RECUPERAR_BTN_FALAR_ESPECIALISTA}                           xpath=(//XCUIElementTypeStaticText[@name="Falar com um especialista"][@visible="true"])
${RECUPERAR_CARTAO_EXIBIDO}                                   id=${prefixo_${ENV}}/constraintCardsAdapterClickAction
${RECUPERAR_TXT_ALTERAR_SENHA_CARTAO}                         id=${prefixo_${ENV}}/textViewChangePasswordFragmentInfo