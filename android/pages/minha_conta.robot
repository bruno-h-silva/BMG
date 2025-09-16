*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${MENU_ICONE_TELA_INICAL_HAMBURGUER}                                           xpath=//android.widget.Button[@content-desc="Ícone de menu"]
${MENU_BTN_MINHA_CONTA}                                                        xpath=//android.view.View[@content-desc="Minha Conta"]
${MENU_BTN_RECEBER_SALARIO_BMG}                                                xpath=//android.view.View[@content-desc="Receber salário no Bmg"]
${MENU_BTN_ACESSO_RAPIDO}                                                      xpath=//android.widget.ImageView[@content-desc="Acesso Rápido"]
${PORTABILIDADE_BTN_SOLICITAR_NOVA_PORTABILIDADE}                              id=${prefixo_${ENV}}/new_request_button
${PORTABILIDADE_BTN_SOLICITAR_PORTABILIDADE}                                   id=${prefixo_${ENV}}/request_button
${PORTABILIDADE_INPUT_CNPJ}                                                    id=${prefixo_${ENV}}/input_cnpj_input_edit_text
${PORTABILIDADE_INPUT_NOME_EMPRESA}                                            id=${prefixo_${ENV}}/name_input_edit_text
${PORTABILIDADE_SELECT_BANCO}                                                  id=${prefixo_${ENV}}/text_input_end_icon
${PORTABILIDADE_BTN_AGIBANK}                                                   xpath=//android.view.ViewGroup[contains(@content-desc,"Agibank")]
${PORTABILIDADE_BTN_CONTINUAR}                                                 id=${prefixo_${ENV}}/confirmar_button 
${PORTABILIDADE_BTN_TERMOS}                                                    id=${prefixo_${ENV}}/termos_check_box_false
${PORTBAILIDADE_BTN_CONFIRMA_PORTABILIDADE}                                    id=${prefixo_${ENV}}/confirmar_button
${PORTABILIDADE_TXT_CPNJ_INVALIDO}                                             id=${prefixo_${ENV}}/textinput_error

*** Keywords ***