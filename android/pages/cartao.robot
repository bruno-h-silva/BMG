*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${CARTAO_BTN_CARTOES}                       xpath=//android.view.View[@content-desc="Cartões"]
${CARTAO_TXT_PLANO_BENEFICIOS}              xpath=//android.view.View[@content-desc="Planos de benefícios"] 
${HOME_BTN_CARTAO}                          xpath=//android.view.View[@content-desc="Cartões"]
${CARTAO_SENHA_CARTAO}                      xpath=//android.widget.Button[@content-desc="Senha do Cartão"]
${TELA_ALTERE_SENHA_CARTAO}                 id=${prefixo_${ENV}}/action_bar_title_text
${CARTAO_BTN_VAMOS_COMECAR}                 id=${prefixo_${ENV}}/buttonChangePasswordFragmentLetsStart
${CARTAO_BTN_OK_ENTENDI_CVV}                id=${prefixo_${ENV}}/buttonCardCvvTutorialConfirmation
${CARTAO_BTN_CONTINUAR}                     id=${prefixo_${ENV}}/buttonChangeCardPasswordCvvInputContinue
${CARTAO_BTN_OK_ENTENDI}                    id=${prefixo_${ENV}}/ok_entendi_button
${CARTAO_INPUT_CVV}                         id=${prefixo_${ENV}}/pinInputTextChangeCardPasswordCvvInput
${CARTAO_QNT_ERROS}                         id=${prefixo_${ENV}}/conteudo
${CARTAO_BTN_OK}                            id=${prefixo_${ENV}}/botao
${CARTAO_BTN_MAIS_OPCOES}                   xpath=//android.widget.Button[contains(@content-desc,"Opções")]
${CARTAO_BTN_PERDA_ROUBO}                   xpath=//android.view.View[@content-desc="Perda ou roubo"]
${CARTAO_ROUBO_PERDA}                       id=${prefixo_${ENV}}/constraintCardsAdapterClickAction
${CARTAO_SWITCH_BLOQUEAR}                   id=${prefixo_${ENV}}/bloqueio_switch
${CARTAO_TXT_BLOQUEAR}                      xpath=//android.widget.TextView[@text='Bloquear']
${CARTAO_TXT_DESBLOQUEAR}                   xpath=//android.widget.TextView[@text='Desbloquear']
${CARTAO_ACIONAMENTO_ROUBO_FURTO}           xpath=//android.widget.TextView[@text='Roubaram / Furtaram']
${CARTAO_CONFIRMAR_BLOQUEIO}                id=${prefixo_${ENV}}/confirmar_button
${CARTAO_NAO_BLOQUEAR}                      id=${prefixo_${ENV}}/nao_button
${CARTAO_BTN_CONTINUAR_BLOQUEIO}            id=${prefixo_${ENV}}/btn_continuar
${CARTAO_BTN_CARTAO_ADICIONAL}              xpath=//android.view.View[@content-desc="Cartão adicional"]
${CARTAO_BTN_SOLIC_CARTAO_ADICIONAL}        id=${prefixo_${ENV}}/buttonExtraCardInitialRequest
${CARTAO_INPUT_NOME_COMPLETO}               id=${prefixo_${ENV}}/fixedTextInputEditExtraCardRegistrationTextName
${CARTAO_INPUT_DATA_NASCIMENTO}             id=${prefixo_${ENV}}/fixedTextInputEditTextExtraCardRegistrationBirthday
${CARTAO_INPUT_CPF}                         id=${prefixo_${ENV}}/fixedTextInputEditTextExtraCardRegistrationCpf
${CARTAO_INPUT_NUMERO_CELULAR}              id=${prefixo_${ENV}}/fixedTextInputEditTextExtraCardRegistrationPhone
${CARTAO_INPUT_EMAIL}                       id=${prefixo_${ENV}}/fixedTextInputEditTextExtraCardRegistrationEmail
${BTN_CONTINUAR_DEFINIR_LIMITE}             id=${prefixo_${ENV}}/buttonExtraCardRegistrationConfirm
${CARTAO_BTN_OK_ENTENDI_CART_ADC}           id=${prefixo_${ENV}}/buttonBottomSheetGenericInfoPrimary
${BTN_CONTINUAR_PERSONALIZACAO}             id=${prefixo_${ENV}}/buttonExtraCardLimitSetupLimitContinue
${CARTAO_INPUT_NOME_GRAV_CARTAO}            xpath=//android.widget.EditText[@text='']
${CARTAO_BTN_CONTINUAR_ENTREGA}             id=${prefixo_${ENV}}/buttonExtraCardNameInputContinueToDelivery
${ENDERECO_CADASTRADO}                      id=${prefixo_${ENV}}/textViewAddressBoxViewSubtitle
${CARTAO_BTN_CONT_SENHA_ELETRONICA}         id=${prefixo_${ENV}}/buttonExtraCardAddressContinue
${CARTAO_SENHA_SEIS_DIGITOS}                id=${prefixo_${ENV}}/clickable_layout
${CARTAO_BANNER_DUDA}                       xpath=//android.widget.ImageView[@content-desc="Dê sua opinião e ajude a gente a melhorar"]
${CARTAO_BANNER_MASTERCARD}                 xpath=//android.widget.ImageView[contains(@content-desc, "Mastercard")]
${CARTAO_BANNER_CASHBACK_BMG}               xpath=//android.widget.ImageView[@content-desc="Cashback Bmg Receba dinheiro de volta a cada compra com seu cartão de crédito. Saiba mais"]
${CARTAO_LOGO_MASTERCARD}                   id=${prefixo_${ENV}}/imageViewModalMastercardSurpreendaLogo
${CARTAO_GERAR_CARTAO_VIRTUAL}              xpath=//android.view.View[@content-desc="Gerar cartão virtual"]
${SELEC_CARTAO_VIRTUAL}                     id=${prefixo_${ENV}}/cartao_imagem_view
${NUMERO_CARTAO_VIRUTAL}                    id=${prefixo_${ENV}}/numero_cartao_virtual_text_view
${CVV_CARTAO_VIRTUAL}                       id=${prefixo_${ENV}}/numero_cvv_text_view
${VALIDADE_CARTAO_VIRTUAL}                  id=${prefixo_${ENV}}/data_validade_text_view
${NOME_CARTAO_VIRTUAL}                      id=${prefixo_${ENV}}/nome_cartao_text_view
${BTN_AGORA_NAO}                            id=${prefixo_${ENV}}/buttonOnboardingProductOfferNotNow
${CARTAO_VIRTUAL}                           xpath=//android.widget.Button[@content-desc="Cartão Virtual"]
${COMPRAS_APROXIMACAO_CARTAO_FISICO}        xpath=//android.view.View[@content-desc="Compras por aproximação"]
${COMPRAS_APROXIMACAO_OK_ENTENDI}           xpath=//android.widget.Button[@content-desc="Ok, entendi"]
${CARTAO_SELEC_ATIVAR_CONTACTLESS}          xpath=//android.widget.ImageView[contains(@content-desc, "Bmg Multi")]
${BTN_CONFIRMAR_ATIV_DESAT_CONTACTLESS}     xpath=//android.widget.Button[contains(@content-desc, "Confirmar")]
${BTN_DESAT_ATIV_CONTACTLESS_CARTAO}        xpath=//android.widget.Switch[@content-desc="Compras por aproximação"]
${CARTAO_BTN_COTACAO_DOLAR}                 xpath=//android.view.View[@content-desc="Cotação dólar"]
${CARTAO_BTN_CONFIRMAR}                     id=${prefixo_${ENV}}/botao
${CARTAO_BTN_PREVIOUS_CALENDAR}             xpath=//android.widget.ImageView[@content-desc="Go to previous"]
${CARTAO_CALENDAR_DEZ_2022}                 xpath=//android.widget.TextView[@text="Dezembro 2022"]
${CARTAO_SELECIONAR_DIA_CALENDAR}           xpath=//android.widget.CheckedTextView[@text="15"]
${CARTAO_TXT_VALOR_COTACAO}                 id=${prefixo_${ENV}}/cotacao_dolar_text_view
${CARTAO_BTN_SOLICITAR_AUMENTO_LIMITE}      xpath=//android.view.View[@content-desc="Solicitar aumento de limite"]
${CARTAO_BTN_OPCAO_ASSALARIADO}             xpath=(//android.widget.RadioButton[@resource-id="br.com.bancobmg.bancodigital.qa:id/radioButtonItemRadioGroup4"])[2]
${CARTAO_BTN_CONTINUAR_RENDA}               id=${prefixo_${ENV}}/buttonTiposRendaContinuar
${CARTAO_INPUT_VALOR_RENDA}                 id=${prefixo_${ENV}}/editTextComponentRendaMensalText
${CARTAO_BTN_CONFIRMAR_RENDA}               id=${prefixo_${ENV}}/buttonRendaMensalContinuar
${CARTAO_BTN_ENVIAR_RENDA}                  id=${prefixo_${ENV}}/buttonConfirmarDadosLimiteCreditoEnviar
${CARTAO_BTN_ALTERAR_VENCIMENTO}            xpath=//android.view.View[@content-desc="Alterar vencimento da fatura"]
${CARTAO_SELECIONAR_CARTAO_ALTERAR_VENC}    id=${prefixo_${ENV}}/constraintCardsAdapterClickAction
${CARTAO_BTN_AJUSTAR_LIMITE}                xpath=//android.view.View[@content-desc="Ajustar limite"]
${SELECIONAR_CARTAO_AJUSTAR_LIMITE}         id=${prefixo_${ENV}}/textViewCreditSliderCardListType
${CARTAO_INPUT_VALOR_ALTERAR_LIMITE}        id=${prefixo_${ENV}}/editTextLimitAdjustBarValue
${BTN_AJUSTAR_MEU_LIMITE}                   id=${prefixo_${ENV}}/buttonCreditSliderFragmentAdjustLimit
${BTN_CONTINUAR_CRIAR_SENHA_CARTAO}         id=${prefixo_${ENV}}/buttonChangeCardPasswordInputConfirmation
${CARTAO_BTN_PULAR}                         id=${prefixo_${ENV}}/pular_text_view
${CARTAO_BTN_MEU_CASHBACK}                  xpath=//android.view.View[@content-desc="Meu Cashback"]
${CARTAO_BTN_CASHBACK_REGULAMENTOS}         xpath=//android.widget.TextView[@text='Regulamentos']
${CARTAO_BTN_ABRIR_REGULAMENTOS}            xpath=//android.widget.TextView[@text='Regulamento']
${CARTAO_MODAL_MEU_CASHBACK}                id=${prefixo_${ENV}}/toolbarStatementCashback
${CARTAO_TXT_PDF_CASHBACK}                  xpath=//android.widget.TextView[@text="Regulamento - Cashback Duplo.pdf"]
${CARTAO_JA_RECEBI_MEU_CARTAO}              xpath=//android.widget.Button[@content-desc="Já recebi meu cartão"]
${CARTAO_COMEÇAR_DESBLOQUEIO}               id=${prefixo_${ENV}}/buttonUnlockCardInstructionFragmentStart
${CARTAO_OK_ENTENDI_DESBLOQUEIO}            id=${prefixo_${ENV}}/buttonCardCvvTutorialConfirmation
${TELA_CASHBACK}                            xpath=//android.widget.TextView[@text='Meu Cashback']
${TXT_CONFIRM_DESAT_COMPRAS_CONTACTLESS}         xpath=//android.view.View[@content-desc="Compras por aproximação foi ativado com sucesso"]
${TXT_CONFIRM_ATIV_COMPRAS_CONTACTLESS}          xpath=//android.view.View[@content-desc="Compras por aproximação foi desativado com sucesso"]
${CARTAO_DIA_10}                            xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/day_text_view" and @text="10"]
${CARTAO_DIA_29}                            xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/day_text_view" and @text="29"]
${CARTAO_DIA_30}                            xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/day_text_view" and @text="30"]
${CARTAO_DIA_31}                            xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/day_text_view" and @text="31"]
${CARTAO_CALENDARIO_DOLAR}                  id=${prefixo_${ENV}}/calendar_view
${CARTAO_PULAR}                             id=${prefixo_${ENV}}/walkthroughSkipTextView 
${CARTAO_BTN_QUERO_ESTE_CARTAO}             xpath=(//android.widget.Button[@resource-id="br.com.bancobmg.bancodigital.qa:id/actionButton"])[1]
${CARTAO_BTN_CONFIRMAR_ESCOLHA}             id=${prefixo_${ENV}}/continueButton
${CARTAO_BTN_DEBITO_AUTOMATICO}             xpath=//android.view.View[@content-desc="Débito automático"]
${CARTAO_BTN_CAD_NOVO_DEBITO_AUT}           id=${prefixo_${ENV}}/btn_cadastrar
${CARTAO_CAD_DEBITO_AUTOMATICO}             id=${prefixo_${ENV}}/cartao_layout
${CARTAO_COMPARTILHAR_COMPROVANTE}          id=${prefixo_${ENV}}/compartilhar_comprovante
${BTN_FECHAR}                               id=${prefixo_${ENV}}/fechar
${CARTAO_BTN_EXCLUIR_DEB_AUT}               id=${prefixo_${ENV}}/btn_excluir_debito_completo
${BTN_CONTINUE_SENHA_PADRAO_CART}           id=${prefixo_${ENV}}/continueButton
${CONTA_DEB_AUT_CADASTRADA}                 id=${prefixo_${ENV}}/conta_layout
${CARTAO_BTN_EXIBIR_CARTOES}                xpath=//android.widget.ImageView[@content-desc="Débito e Crédito Bmg Multi - Final 5631 "]
${CARTAO_BTN_AJUSTAR_LIMITE}                xpath=//android.view.View[@content-desc="Ajustar limite"]
${CARTAO_SELECIONAR_CARTAO_ADICIONAL}       id=${prefixo_${ENV}}/linearLayoutCreditSliderCardList
${CARTAO_INPUT_VALOR_LIMITE}                id=${prefixo_${ENV}}/editTextLimitAdjustBarValue
${CARTAO_BTN_DESBLOQUEAR_MEU_CARTAO}        xpath=//android.view.View[@content-desc="Desbloquear cartão"]
${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}          xpath=//android.widget.Button[@content-desc="Desbloquear o cartão"]
${CARTAO_MODAL_BMG_MULTI}                   xpath=//android.widget.ImageView[contains(@content-desc,"Bmg Multi")]
${CARTAO_MODEL_CARTAO_VIRTUAL}              id=${prefixo_${ENV}}/dados_cartao_constraint_layout
${CARTAO_BLOQUEIO_SWITCH}                   id=${prefixo_${ENV}}/bloqueio_switch
${CARTAO_CONFIRMAR_DESBLOQUEIO}             id=${prefixo_${ENV}}/confirmar_bloq_desb_button
${CARTAO_BTN_BLOQUEAR_CARTAO}               xpath=//android.view.View[@content-desc="Bloquear meu cartão"]
${CARTAO_HOME_FATURAL_ATUAL}                xpath=//android.view.View[@content-desc="FATURA ATUAL"]
${CARTAO_ALTERAR_VENCIMENTO}                id=${prefixo_${ENV}}/alterar_button
${CARTAO_DIA_12}                            xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/day_text_view" and @text="12"]    
${CARTAO_BTN_PERDI}                         xpath=//android.widget.TextView[@text='Perdi']
${CARTAO_BTN_ROUBARAM_FURTARAM}             xpath=//android.widget.TextView[@text='Roubaram / Furtaram']
${CARTAO_MODAL_SENHA_INCORRETA}             xpath=//android.view.View[@content-desc="Atenção senha incorreta!"]
${CARTAO_BTN_CARTAO_BMG_MULTI}              xpath=//android.view.View[@content-desc="Atenção senha incorreta!"]
${CARTAO_SELECT_DEBITO}                     id=${prefixo_${ENV}}/conta_layout              
${CARTAO_CONFIRMAR_ALTERACAO}               id=${prefixo_${ENV}}/btn_confirmar 
${CARTAO_BTN_SAQUE_CARTAO}                  xpath=//android.widget.Button[contains(@content-desc, "Saque do cartão")]
${CARTAO_BTN_SOLICITAR_SAQUE}               xpath=//android.widget.Button[@content-desc="Solicitar o saque"] 
${CARTAO_CAMPO_VALOR_SAQUE}                 xpath=//android.widget.EditText[@text="R$ 0,00"]
${CARTAO_BTN_CONTINUAR_REVISAO}             xpath=//android.widget.Button[@content-desc="Continuar para a revisão"]  
${CARTAO_CONFIRMAR_SAQUE}                   xpath=//android.widget.Button[@content-desc="Confirmar o saque"] 
${CARTAO_TXT_VALOR_MINIMO}                  xpath=//android.view.View[contains(@content-desc,'Faça sua transferência ou depósito na sua conta digital no valor mínimo de R$20,00.')]
${CARTAO_MODAL_CARTAO_PREPARACAO}           xpath=//android.view.View[@content-desc="Cartão em preparação"]
${CARTAO_MODAL_CARTAO_COLETADO}             xpath=//android.view.View[@content-desc="A caminho do seu endereço"]
${CARTAO_MODAL_CARTAO_ENTREGUE}             xpath=//android.view.View[@content-desc="Seu cartão foi entregue"]
${CARTAO_BTN_COPIAR_NUM_CARTAO}             id=${prefixo_${ENV}}/copiar_numero_cartao_button
${CARTAO_MENU_LATERAL}                      xpath=//android.view.View[@content-desc="Meus cartões"]
${CARTAO_MASTERCARD_MENU_LATERA}            xpath=//android.view.View[@content-desc="Mastercard Surpreenda"]
${CARTAO_BTN_TOQUE_PARA_MOSTRAR}            xpath=//android.view.View[@content-desc="Toque para mostrar"]
${CARTAO_TXT_LIMITE_DISPONIVEL}                  xpath=//android.view.View[@content-desc="Limite disponível:"]
${CARTAO_BTN_TOQUE_PARA_ESCONDER}           xpath=//android.view.View[@content-desc="Toque para esconder"]

*** Keywords ***
Acessar menu cartoes
    Clicar no botao    ${CARTAO_BTN_CARTOES}

Validar listagem de opções na tela de cartões
    Verificar se o texto está visível   Gerar cartão virtual
    Verificar se o texto está visível   Recuperar senha
    Verificar se o texto está visível   Débito automático
    Verificar se o texto está visível   Alterar vencimento da fatura
    Verificar se o texto está visível   Compras por aproximação
    Verificar se o texto está visível   Compras online (cartão físico)
    Verificar se o texto está visível   Perda ou roubo
    Verificar se o texto está visível   Bloquear meu cartão
    Verificar se o texto está visível   Ajustar limite
    Verificar se o texto está visível   Solicitar aumento de limite
    Swipe para validar elemento           50    80    50    10    500    ${CARTAO_TXT_PLANO_BENEFICIOS}    
    Verificar se o texto está visível    Cartão adicional
    Verificar se o texto está visível   Cotação dólar
    Verificar se o texto está visível   Avaliar a seção de cartões
    Verificar se o texto está visível   Meu Cashback
    Verificar se o texto está visível   Mastercard Surpreenda
    Verificar se o texto está visível   Planos de benefícios

Validar exibicao da lista de mais opções
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_gerar_cartao_virtual}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_recuperar_senha}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_debito_automatico}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_compras_por_aproximacao}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_compras_online_cartao_fisico}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_perda_ou_roubo}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_bloquear_meu_cartao}
    Verificar se o texto está visível   ${cartao.mensagem.texto_menu_ajustar_limite}

Inserir a senha cartão virtual
    Verificar se o texto está visível    Digite a senha
    Press Keycode    8
    Press Keycode    12
    Press Keycode    16
    Sleep    2
    Press Keycode    10
    Press Keycode    12
    Press Keycode    14
    Sleep    2

excluir debito automatico
    Clicar no botao    ${CONTA_DEB_AUT_CADASTRADA}
    Clicar no botao   ${CARTAO_BTN_EXCLUIR_DEB_AUT}
    Clicar no botao   ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
    Inserir senha    ${cartao.senha}
    Wait Until Page Contains    ${mensagem.debito_aut_excluido_sucesso}    60s
    Clicar no botao    ${BTN_FECHAR}
    Wait Until Page Contains    ${mensagem.voce_nao_possui_debitos_automaticos}    timeout=40s
Bloquear cartão
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
    Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
    Clicar no botao    ${CARTAO_ROUBO_PERDA}
    Clicar no botao    ${CARTAO_SWITCH_BLOQUEAR}
    Wait Until Page Contains Element    ${CARTAO_TXT_BLOQUEAR}
    Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
    Inserir senha    ${cartao.senha}
    Wait Until Page Contains    ${cartao.mensagem.cartao_bloqueado_sucesso}    60s

Bloquear cartão ativando Token
    [Arguments]        ${cvv}
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
    Clicar no botao    ${CARTAO_BTN_BLOQUEAR_CARTAO}
    Clicar no botao    ${CARTAO_ROUBO_PERDA}
    Clicar no botao    ${CARTAO_SWITCH_BLOQUEAR}
    Wait Until Page Contains Element    ${CARTAO_TXT_BLOQUEAR}
    Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
    Inserir senha    ${cartao.senha}
    Seguir para o token
    Inserir token somente CVV    ${cvv}
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao    ${LOGIN_BTN_INFORMAR_SENHA}
    Inserir senha      ${cartao.senha_cartao}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Sleep    5
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Inserir senha      ${cartao.senha}
    Wait Until Page Contains    ${cartao.mensagem.cartao_bloqueado_sucesso}    60s

Desbloquear cartão pela Home Cartões
    Clicar no botao    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
    Clicar no botao    ${CARTAO_ROUBO_PERDA}
    Clicar no botao    ${CARTAO_SWITCH_BLOQUEAR}
    Wait Until Element Is Visible    ${CARTAO_TXT_DESBLOQUEAR}
    Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
    Inserir senha    ${cartao.senha}
    Wait Until Page Contains    ${cartao.mensagem.cartao_desbloqueado_sucesso}    60s

Validação home cartões
    FOR    ${INDEX}    IN RANGE    1    70
        # Sleep          0.5s
            ${CARTAO_ATIVO}=     Run Keyword And Return Status    Page Should Contain Element      ${CARTAO_BTN_MAIS_OPCOES}
            ${CARTAO_OFF}=       Run Keyword And Return Status    Page Should Contain Element      ${CARTAO_TXT_VALOR_MINIMO}
            IF    '${CARTAO_ATIVO}' == '${true}'
                Exit For Loop
            ELSE IF    '${CARTAO_OFF}' == '${true}'
                Exit For Loop
            ELSE
                Run Keyword If    ${INDEX}>=70    Fail    Elemento Não encontrado.
            END
        END
    
Desbloquear cartão pela Home Cartões ativando Token
    [Arguments]        ${cvv}
    Clicar no botao    ${CARTAO_BTN_DESBLOQUEAR_O_CARTAO}
    Clicar no botao    ${CARTAO_ROUBO_PERDA}
    Clicar no botao    ${CARTAO_SWITCH_BLOQUEAR}
    Wait Until Element Is Visible    ${CARTAO_TXT_DESBLOQUEAR}
    Clicar no botao    ${CARTAO_CONFIRMAR_DESBLOQUEIO}
    Inserir senha    ${cartao.senha}
    Seguir para o token
    Inserir token somente CVV    ${cvv}
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${BTN_CONTINUAR_VALIDACAO_CVV}
    Clicar no botao    ${LOGIN_BTN_INFORMAR_SENHA}
    Inserir senha      ${cartao.senha_cartao}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Sleep    5
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Inserir senha      ${cartao.senha}
    Wait Until Page Contains    ${cartao.mensagem.cartao_desbloqueado_sucesso}    60s
