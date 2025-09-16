*** Settings ***
Resource    ../resources/base.robot

*** Variables ***    
# Elementos PIX
${PIX_CONTAINER}                                               id=${prefixo_${ENV}}/container
${PIX_CONTAINER_TITULO}                                        id=${prefixo_${ENV}}/titulo
${PIX_BTN_WALKTHROUGH}                                         id=${prefixo_${ENV}}/rightButtonImageView
${PIX_BTN_VOLTAR}                                              xpath=//android.widget.ImageButton[@content-desc="Voltar"]
${PIX_TITULO_REVISAO}                                          xpath=//android.view.View[@content-desc="Revisão"]
${PIX_CHAVES_ALERTA_ERRO}                                      id=${prefixo_${ENV}}/botao
${PIX_CHAVE_CELULAR}                                           xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/labelTextView" and @text="Número de celular"]
${PIX_CHAVE_EMAIL}                                             xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/labelTextView" and @text="E-mail"]
${PIX_MAX_TEXT_VIEW}                                           id=${prefixo_${ENV}}/maxTextView
${PIX_MIN_TEXT_VIEW}                                           id=${prefixo_${ENV}}/minTextView    
${PIX_CANCELAR_AGENDAMENTO_ERROR}                              xpath=//android.widget.TextView[@text="Ocorreu um erro ao cancelar o agendamento de Pix"]                                           
${PIX_BTN_ESTAO_CORRETAS}                                      id=${prefixo_${ENV}}/appCompatButtonConfirmPixDataOk
${PIX_CARD_MINHA_CONTA}                                        xpath=//android.widget.TextView[@text='Minha conta']
${PIX_BTN_INFORMAR_SENHA}                                      id=${prefixo_${ENV}}/buttonBaseSecurityAboutFragmentStart
${PIX_BTN_HOME}                                                xpath=//android.widget.Button[@content-desc="Área Pix"]
${PIX_BTN_PAGAR_PIX}                                           xpath=//android.widget.Button[@text="Pagar com Pix"]
${PIX_BTN_IR}                                                  id=${prefixo_${ENV}}/buttonBaseWalkthroughActionPrimary
${PIX_BTN_TOP_FECHAR}                                          id=${prefixo_${ENV}}/fechar_image_view
${PIX_BTN_ENVIAR_PIX}                                          xpath=//android.widget.Button[@content-desc="Enviar Pix"]
${PIX_BTN_RECEBER_PIX}                                         xpath=//android.widget.TextView[@text="Receber Pix"]
${PIX_BTN_PAGAR_COM_QRCODE}                                    xpath=//android.widget.TextView[@text="Pagar com QR code"]
${PIX_TXT_VIEW_COPIA_COLA}                                     xpath=//android.widget.TextView[@text="Pix Copia e Cola"]
${PIX_BTN_FECHAR_CADASTRAR_NOVA_CHAVE}                         id=${prefixo_${ENV}}/close_button_image_view
${PIX_BTN_PULAR_EXPLICACAO}                                    id=${prefixo_${ENV}}/textViewBaseWalkthroughSkip
${PIX_BTN_PIX_SAQUE_E_TROCO}                                   xpath=//android.widget.TextView[@text="Pix saque e Pix troco"]
${PIX_BTN_PIX_COPIA_COLA}                                      xpath=//android.widget.Button[@text="Pix Copia e Cola"]
${PIX_BTN_MEUS_CONTATOS}                                       xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/textView" and @text="Meus contatos Pix"]
${PIX_BTN_MEUS_LIMITES_PIX}                                    xpath=//android.widget.TextView[@text="Meus limites Pix"]
${PIX_INPUT_DESTIN}                                            id=br.com.bancobmg.bancodigital.qa:id/clearableEditTextKeyValue
${PIX_BTN_FAZER_PIX_DEST}                                      id=${prefixo_${ENV}}/buttonSelectPixFavoredContactPerformPix 
${PIX_BTN_FAZER_PIX}                                           xpath=//android.widget.Button[@content-desc="Fazer Pix"]
${PIX_BTN_VALOR_PIX}                                           id=${prefixo_${ENV}}/valorEditText 
${PIX_BTN_FORMA_PGTO}                                          id=${prefixo_${ENV}}/buttonValorPixContinueReview
${PIX_VIEW_FORMA_DE_PAGAMENTO}                                 xpath=//android.widget.Button[@content-desc="Forma de pagamento"]
${PIX_BTN_TRANSFERIR_PARA_NUMERO}                              xpath=//android.widget.Button[contains(@text,'Transferir para este número')]
${PIX_VIEW_PGTO_SALDO_E_CARTAO}                                xpath=//android.view.View[contains(@content-desc,'Complete com o Cartão de Crédito')]
${PIX_VIEW_PGTO_LIMITE_CARTAO_INSUFICIENTE}                    xpath=//android.view.View[contains(@content-desc,'limite do cartão insuficiente')]
${PIX_VIEW_PGTO_SALDO_INSUFICIENTE}                            xpath= //android.view.View[contains(@content-desc,'Saldo insuficiente')]
${PIX_TXTVIEW_NOME_CONTATO}                                    id=${prefixo_${ENV}}/textViewSelectPixFavoredContactFullName
${PIX_TXTVIEW_CHAVE_CONTATO}                                   id=${prefixo_${ENV}}/textViewPixContactDetailsBank
${PIX_VIEW_SALDO_DISPONIVEL}                                   xpath=//android.view.View[contains(@content-desc,'Saldo disponível:')]
${PIX_BTN_SALDO_DA_CONTA}                                      xpath=//android.widget.Button[@content-desc="Saldo da conta"]
${PIX_VIEW_TITULO_USAR_SALDO_DA_CONTA}                         xpath=//android.view.View[@content-desc="Primeiro, quanto você quer usar do saldo da conta?"]
${PIX_VIEW_PGTO_SALDO}                                         xpath=//android.view.View[contains(@content-desc,'Saldo da conta')]
${PIX_BTN_PGTO_SALDO_REVISAO}                                  xpath=//android.widget.Button[@content-desc="Revisão"]
${PIX_TXT_VIEW_LISTA_FAVORECIDOS}                              id=${prefixo_${ENV}}/textViewSelectPixFavoredContactFullName
${PIX_VIEW_SALDO_DA_CONTA}                                     xpath=//android.view.View/android.view.View/android.widget.EditText
${PIX_BTN_SALDO_CONTINUAR}                                     xpath=//android.widget.Button[@content-desc="Continuar"]
${PIX_BTN_CONTINUAR_REVISAO}                                   id=${prefixo_${ENV}}/buttonValorPixContinueReview
${PIX_BTN_CONTINUAR_REVISAO_NEXT}                              id=${prefixo_${ENV}}/nextButton 
${PIX_INPUT_CHAVE_PIX}                                         id=${prefixo_${ENV}}/mailInputEditText
${PIX_BTN_DESISTIR_PEDIDO}                                     xpath=//android.widget.Button[@content-desc="Desistir do pedido"]
${PIX_BTN_REVISAO}                                             xpath=//android.view.View[@content-desc="Revisão"]
${PIX_TXT_VIEW}                                                xpath=//android.view.View[contains(@content-desc,'Agora, o limite do seu cartão será utilizado para fazer um saque de R$ 19,99 para o Pix')]
${PIX_VIEW_PGTO_CARTAO_CREDITO}                                xpath=//android.view.View[contains(@content-desc,'Cartão de crédito')]
${PIX_VIEW_DISPONIVEL_TRANSACAO_CARTAO}                        xpath=//android.view.View[contains(@content-desc,'Valor disponível para a transação:')]
${PIX_TOGGLE_AGENDAR_PAGAMENTO}                                id=${prefixo_${ENV}}/switchCompact
${PIX_TXT_REVISAO_PIX}                                         id=${prefixo_${ENV}}/titleTextView
${PIX_VIEW_MINHAS_CHAVES_PIX}                                  xpath=//androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup/android.view.ViewGroup/android.view.ViewGroup/android.view.ViewGroup
${PIX_TXT_VIEW_VER_MINHAS_CHAVES_PIX}                          xpath=//android.view.ViewGroup[@content-desc="Ver minhas chaves"]/android.view.ViewGroup
${PIX_TXT_VIEW_SAQUE}                                          xpath=//android.view.View[contains(@content-desc,'Agora, o limite do seu cartão será utilizado para fazer um saque de R$ 0,09 para o Pix')]
${PIX_VIEW_PGTO_SEM_CARTAO}                                    xpath=//android.view.View[contains(@content-desc,"Utilize seu limite do cartão")]
${PIX_VIEW_SALDO_SEM_CARTAO}                                   xpath=//android.view.View[contains(@content-desc,"Complete com o Cartão de Crédito")]
${PIX_VIEW_HOME_PIX}                                           xpath=//android.widget.Button[contains(@content-desc,'Pix')]
${PIX_TXT_VIEW_VER_MINHAS_CHAVES}                              xpath=//android.widget.TextView[@text="Ver minhas chaves"]
${PIX_VIEW_SEM_CARTAO}                                         xpath=//android.view.View[contains(@content-desc,'Utilize seu limite do cartão')]
${PIX_VIEW_SALDO_OPCAO_INDISPONIVEL}                           xpath=//android.view.View[contains(@content-desc,"Complete com o Cartão de Crédito')]
${PIX_VIEW_FORMA_DE_PAGAMENTO}                                 xpath=//android.widget.Button[@content-desc="Forma de pagamento"]
${PIX_BTN_DESISTIR_PEDIDO}                                     xpath=//android.widget.Button[@content-desc="Desistir do pedido"]
${PIX_BTN_REVISAO_CARTAO}                                      xpath=//android.widget.Button[@content-desc="Revisão"]
${PIX_BTN_DESISTIR_REVISAO}                                    xpath=//android.widget.Button[@content-desc="Desistir"]
${TXT_VIEW_NOME_CLIENTE}				                       id=${prefixo_${ENV}}/nameTextView
${TXT_VIEW_MINHA_CHAVE}					                       id=${prefixo_${ENV}}/idTextView
${TXT_VIEW_COMPARTILHAR_CHAVE}			                       xpath=//android.widget.TextView[contains(@text, 'Compartilhar chave Pix')]
${PIX_TXT_VIEW_TITULO_ULTIMA_TRANSACAO}		                   id=${prefixo_${ENV}}/titleStatementTextView
${PIX_TXT_VIEW_PAGAMENTO_PIX} 				                   id=${prefixo_${ENV}}/toWhenDoTextView
${PIX_TXT_VIEW_PRECO}						                   id=${prefixo_${ENV}}/priceTextView
${PIX_BTN_CADASTRAR_NOVO_CONTATO_PIX}                          id=${prefixo_${ENV}}/imageButtonAddNewContact
${PIX_TXT_VIEW_CONTATO_PIX}					                   id=${prefixo_${ENV}}/textViewSelectPixFavoredContactFullName
${PIX TXT_VIEW_TIPO_CHAVE_PIX}                                 xpath=//android.view.ViewGroup/android.widget.FrameLayout/android.view.ViewGroup/android.view.ViewGroup[2]/android.widget.TextView[1]
${PIX_TXT_VIEW_CHAVE_PIX}                                      id=${prefixo_${ENV}}/textViewPixKeyTypeAgencyAccount
${PIX_VIEW_SEUS_CONTATOS}                                      id=${prefixo_${ENV}}/textViewSelectPixFavoredContactYourContacts
${PIX_INPUT_CPF_CNPJ_DADOS_BANCARIO}                           id=${prefixo_${ENV}}/fixedTextInputEditTextPixBankDataCPFCNPJ
${PIX_BTN_TIPO_DE_CONTA}                                       id=${prefixo_${ENV}}/fixedTextInputEditTextPixBankDataAccountType
${PIX_INPUT_NOME_DADOS_BANCARIO}                               id=${prefixo_${ENV}}/fixedTextInputEditTextPixBankDataName
${PIX_INPUT_AGENCIA_DADOS_BANCARIO}                            id=${prefixo_${ENV}}/fixedTextInputEditTextPixBankDataAgency
${PIX_INPUT_CONTA_DADOS_BANCARIO}                              id=${prefixo_${ENV}}/fixedTextInputEditTextPixBankDataAccount
${PIX_INPUT_DIGITO_DADOS_BANCARIO}                             id=${prefixo_${ENV}}/fixedTextInputEditTextPixBankDataDigit
${PIX_BTN_CADASTRAR_CHAVE}                                     id=${prefixo_${ENV}}/buttonPixBankDataRegisterKey
${PIX_BTN_CADASTRO_NOVO_CONTATO}                               id=${prefixo_${ENV}}/imageButtonAddNewContact
${PIX_BTN_TIPO_CHAVE_AG_CC}                                    id=${prefixo_${ENV}}/constraintLayoutPixKeyTypeAgencyContainer
${PIX_BTN_TIPO_CHAVE_CHAVE}                                    id=${prefixo_${ENV}}/constraintLayoutPixKeyTypePixKeyContainer
${PIX_INPUT_BANCO}                                             id=${prefixo_${ENV}}/editTextPixInstitutionsListSearch
${PIX_SELECT_1_BANCO}                                          xpath=//android.view.ViewGroup[@content-desc="1 - Banco do Brasil S.A."]
${PIX_VIEW_ERRO_ICON}                                          id=${prefixo_${ENV}}/text_input_error_icon
${PIX_MSG_ERRO_CPF_INVALIDO}                                   id=${prefixo_${ENV}}/textinput_error
${PIX_INPUT_PESQUISA_TIPO_CONTA}                               id=${prefixo_${ENV}}/search_edit_text
${PIX_SELECT_TIPO_CONTA_CORRENTE}                              xpath=//android.widget.TextView[@text="Conta Corrente"]
${PIX_SELECT_TIPO_CONTA_POUPANCA}                              xpath=//android.widget.TextView[@text="Poupança"]
${PIX_SELECT_TIPO_CONTA_PAGAMENTO}                             xpath=//android.widget.TextView[@text="Pagamento"]
${PIX_BTN_CADASTRAR_CHAVE}                                     xpath=${prefixo_${ENV}}/buttonPixBankDataRegisterKey
${PIX_PROGRESSBAR_3_ESTAGIO}                                   id=${prefixo_${ENV}}/progressBarPixBankDataSteps
${PIX_PROGRESSBAR_1_ESTAGIO}                                   id=${prefixo_${ENV}}/progressBarKeyTypeSteps
${PIX_PROGRESSBAR_2_ESTAGIO}                                   id=${prefixo_${ENV}}/progressBarPixInstitutionsListSteps
${PIX_TXT_TIPO_CHAVE_CC}                                       id=${prefixo_${ENV}}/textViewPixContactAgencyAccountDescription
${PIX_TXT_TIPO_CHAVE}                                          id=${prefixo_${ENV}}/textViewPixContactAgencyPixKeyDescription
${PIX_TXT_SEM_CADASTRO}                                        id=${prefixo_${ENV}}/textViewInfoTitlePix
${PIX_TXT_CADASTRAR_NOVA_CHAVE}                                id=${prefixo_${ENV}}/textViewInfoContentPix
${PIX_VIEW_TXT_CARTAO_CREDITO}                                 xpath=//android.view.View[contains(@content-desc,"O valor sacado será transferido do limite de crédito do seu cartão")]
${PIX_VIEW_TXT_IOF}                                            xpath=//android.view.View[contains(@content-desc,"IOF")]
${PIX_VIEW_TXT_JUROS}                                          xpath=//android.view.View[contains(@content-desc,"Juros")]
${PIX_VIEW_TXT_CUSTO_EFETIVO}                                  xpath=//android.view.View[contains(@content-desc,"Custo Efetivo Total (CET)")]
${PIX_VIEW_TXT_TOTAL_DEBITADO}                                 xpath=//android.view.View[contains(@content-desc,"Total a ser lançado na fatura")]
${PIX_TXT_VIEW_SAQUE_CARTAO}                                   xpath=//android.view.View[contains(@content-desc,'Agora, o limite do seu cartão será utilizado para fazer um saque de R$ 0,10 para o Pix')]
${PIX_VIEW_SALDO_CARTAO_INSUFICIENTE}                          xpath=//android.view.View[contains(@content-desc, "Saldo + limite do cartão insuficiente")]
${PIX_VIEW_CARTAO_DESABILITADO}                                xpath=//android.view.View[contains(@content-desc, "Utilize seu limite do cartão") and contains(@content-desc, "Opção indisponível no momento")]
${PIX_VIEW_SALDO_CARTAO_DESABILITADO}                          xpath=//android.view.View[contains(@content-desc, "Saldo + Cartão") and contains(@content-desc, "Opção indisponível no momento")]
${PIX_VIEW_FAIXA_HORARIO_NOTURNO}                              xpath=//android.view.View[@content-desc="Faixa de horário noturno"]
${PIX_BTN_IR_PARA_ENVIAR_PIX}                                  id=${prefixo_${ENV}}/buttonPixLimitsNightTime
${PIX_TXT_VIEW_CONTATO_PIX}                                    id=${prefixo_${ENV}}/textViewSelectPixFavoredContactFullName
${PIX_TXT_VIEW_NOTURNO_22h}                                    xpath=//android.view.View[contains(@content-desc, "Começar às 22h")]
${PIX_TXT_VIEW_NOTURNO_20h}                                    xpath=//android.view.View[contains(@content-desc, "Começar às 20h")]
${PIX_TXT_VIEW_20h_PADRAO}                                     xpath=//android.view.View[contains(@content-desc, "Começar às 20h") and contains (@content-desc, "ATUAL")]
${PIX_TXT_VIEW_ALTERAR_HORARIO_NOTURNO_FAIXA}                  id=${prefixo_${ENV}}/textViewPixLimitsNightTimeRangeChangeNightTiming
${PIX_LBL_SENHA}                                               id=${prefixo_${ENV}}/senha_edit_text
${LOGIN_BTN_SERVICO_INDISPONIVEL}                              id=${prefixo_${ENV}}/botao
${PIX_TXT_VIEW_AGUARDANDO}                                     xpath=//android.widget.FrameLayout/android.widget.FrameLayout/android.widget.LinearLayout/android.widget.TextSwitcher/android.widget.TextView
${PIX_TXT_VIEW_ALTERAR_NOTURNO_20h}                            id=${prefixo_${ENV}}/textViewChangeNightTimeTwentyHour
${PIX_TXT_VIEW_ALTERAR_NOTURNO_22h}                            id=${prefixo_${ENV}}/textViewChangeNightTimeTwentyTwoHour
${PIX_BTN_ALTERAR_HORARIO_NOTURNO}                             xpath=//android.widget.Button[@content-desc="Alterar horário noturno"]
${PIX_TITULO_FAIXA_NOTURNA}                                    xpath=//android.view.View[@content-desc="Início do Horário Noturno"]
${PIX_TXT_VIEW_ESCOLHER_VALOR_ACIMA}                           xpath=//android.view.View[@content-desc="Para continuar, você precisa escolher um valor acima de *R$ 0,01*"]
${PIX_TXT_VIEW_ESCOLHER_VALOR_ABAIXO}                          xpath=//android.view.View[@content-desc="Para continuar, você precisa escolher um valor abaixo de *R$ 0,10*"]
${PIX_VIEW_LIMITE_CARTAO_INSUFICIENTE}                         xpath=//android.view.View[contains(@content-desc,"Limite insuficiente")]
${PIX_TXT_VIEW_VER_MEU_EXTRATO}                                id=${prefixo_${ENV}}/goStatementAction
${PIX_MODAL_DATA_VALOR_TRANSACOES}                             id=${prefixo_${ENV}}/statementRecycler
${PIX_BTN_SALDO_CONTA_CONTINUAR}                               xpath=(//android.widget.Button[@content-desc="Continuar"])[2]
${PIX_VIEW_CALENDARIO_AGENDAR}                                 id=${prefixo_${ENV}}/text_input_end_icon
${PIX_VIEW_SETA_PROXIMO_MES}                                   xpath=//android.widget.ImageView[@content-desc="Go to next"]
${PIX_VIEW_DIA_INVALIDO}                                       xpath=//com.prolificinteractive.materialcalendarview.CalendarPagerView[@content-desc="Calendar"]/android.widget.CheckedTextView[42]
${PIX_CALENDARIO_DIA_14}                                       xpath=//com.prolificinteractive.materialcalendarview.CalendarPagerView[@content-desc="Calendar"]/android.widget.CheckedTextView[17]
${PIX_CALENDARIO_DIA_15}                                       xpath=//com.prolificinteractive.materialcalendarview.CalendarPagerView[@content-desc="Calendar"]/android.widget.CheckedTextView[19]
${PIX_INPUT_PESQUISE_INSTITUICAO}                              id=${prefixo_${ENV}}/editTextPixInstitutionsListSearch
${PIX_VIEW_LANCAMENTOS}                                        xpath=(//android.view.ViewGroup[@content-desc="EXTRATO_Pagamento pix"])[1]
${PIX_VIEW_BANCO_BMG}                                          xpath=//android.widget.TextView[@text="318 - Banco BMG S.A."]
${PIX_BTN_ALTERAR_DATA_AGENDAMENTO}                            id=${prefixo_${ENV}}/textViewSchedule
${PIX_TEXT_VIEW_SALVAR_CONTATOS}                               xpath=//android.widget.Switch[@content-desc="Salvar chave Pix nos contatos"]
${PIX_TXT_VALOR_DO_PIX}                                        xpath=//android.widget.TextView[@text="Valor do Pix"]
${PIX_BTN_CALENDARIO_AGENDAMENTO}                              id=${prefixo_${ENV}}/text_input_end_icon
${PIX_BTN_GERAR_QRCODE_DINAMICO}                               id=${prefixo_${ENV}}/qrCodeDinamicoTituloTextView
${PIX_BTN_GERAR_QRCODE_ESTATICO}                               id=${prefixo_${ENV}}/qrCodeEstaticoTituloTextView
${PIX_INPUT_NOME_PAGADOR}                                      id=${prefixo_${ENV}}/nameEditText
${PIX_INPUT_CPF_PAGADOR}                                       id=${prefixo_${ENV}}/cpfCpnjEditText
${PIX_BTN_CONTINUAR_MINHAS_CHAVE}                              id=${prefixo_${ENV}}/nextButton
${PIX_BTN_CHAVE_CADASTRADA}                                    id=${prefixo_${ENV}}/keyConstraint
${PIX_BTN_CHAVE_CPF}                                           id=${prefixo_${ENV}}/buttonDoneConfirmBottomSheet
${PIX_BTN_CHAVE_CELULAR}                                       id=${prefixo_${ENV}}/buttonNegativeConfirmBottomSheet
${PIX_BTN_FINALIZAR_GERAR_QRCODE}                              id=${prefixo_${ENV}}/actionPixButton
${PIX_BTN_COPIAR_QRCODE}                                       id=${prefixo_${ENV}}/root_view
${PIX_BTN_TOP_VOLTAR}                                          id=${prefixo_${ENV}}/voltar_button
${PIX_BTN_CONFIRMAR_REMOCAO_CHAVE}                             id=${prefixo_${ENV}}/removeKeyButton
${PIX_TEXTVIEW_ID_TRANSACAO}                                   id=${prefixo_${ENV}}/textViewIdTransactionTicketPix
${PIX_BTN_COMPARTILHAR_QRCODE}                                 id=${prefixo_${ENV}}/compartilharComprovanteButton
${PIX_TXT_ESCOLHA_UMA_DAS_CHAVES}                              xpath=//android.widget.TextView[@text="Escolha uma das suas chaves cadastradas pra receber o Pix"]
${PIX_TEXTVIEW_TOQUE_PARA_MOSTRAR}                             id=${prefixo_${ENV}}/toque_text_view
${PIX_TEXTVIEW_SALDO}                                          id=${prefixo_${ENV}}/toque_text_view
${PIX_BTN_ENVIAR_PIX_REVISAO}                                  id=${prefixo_${ENV}}/actionPixButton
${PIX_BTN_CONTINUAR_VALIDACAO_CVV}	                           id=${prefixo_${ENV}}/continueButton
${PIX_TEXT_VIEW_PIX_AGENDADO_SUCESSO}	                       id=${prefixo_${ENV}}/title_text_view
${PIX_BTN_CONTINUAR_PARA_REVISAO}                              xpath=//android.widget.Button[@text="Continuar para revisão"]
${PIX_VIEW_VENCIMENTO_FATURA}                                  xpath=//android.widget.FrameLayout/android.view.View/android.view.View/android.view.View/android.widget.ScrollView
${PIX_TXT_VALOR_QRCODE_GERADO}                                 id=${prefixo_${ENV}}/valorTextView
${PIX_MODAL_QUAL_VALOR_RECEBER}                                id=${prefixo_${ENV}}/tituloPixTextView
${PIX_PULAR_MODAL_QRCODE}                                      id=${prefixo_${ENV}}/textViewBaseWalkthroughSkip
${PIX_PAGAR_QRCODE_COPIA_COLA}                                 id=${prefixo_${ENV}}/copyPasteButton
${PIX_TXT_COLE_CODIGO_PIX}                                     xpath=//android.widget.EditText[@content-desc="Cole o código do Pix que quer pagar"]
${PIX_INPUT_QRCODE_COPIA_COLA}                                 id=${prefixo_${ENV}}/qrCodeEditText
${PIX_TXT_VOCE_LEU_QRCODE}                                     id=${prefixo_${ENV}}/labelTextView
${PIX_TXT_VER_COMPROVANTE}                                     xpath=//android.widget.TextView[@text="Ver comprovante"]
${PIX_VIEW_DADOS_AGENDAMENTO}                                  id=${prefixo_${ENV}}/textViewTransactionTitle
${PIX_BTN_OK_ENTENDI}                                          id=${prefixo_${ENV}}/buttonClose
${PIX_BTN_LER_NOVAMENTE}                                       id=${prefixo_${ENV}}/lerNovamenteButton
${PIX_BTN_DEVOLVER_PIX}                                        xpath=//android.widget.Button[contains(@text,'Devolver')]
${PIX_REVISAO_ENVIAR_PIX}                                      xpath=//android.widget.Button[@content-desc="Enviar Pix"]
${PIX_REVISAO_ENVIAR_O_PIX}                                    xpath=//android.widget.Button[@text="Enviar o pix"]
${PIX_INPUT_DEVOLVER_PIX}                                      id=${prefixo_${ENV}}/valueEditText
${PIX_BTN_ENVIAR_REVISAO}                                      xpath=//android.widget.Button[@content-desc="Enviar o pix"]
${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}                          xpath=//android.view.View[contains(@content-desc,'Solicitação de pagamento')]
${PIX_BTN_SELECIONAR_DATA}                                     id=${prefixo_${ENV}}/buttonSelectDate
${PIX_TXT_VIEW_SUCESSO_AGENDAMENTO}                            xpath=//android.view.ViewGroup[1]/android.view.ViewGroup/android.view.ViewGroup[2]/android.widget.TextView[1]
${PIX_BTN_COMPARTILHAR_AGENDAMENTO}                            id=${prefixo_${ENV}}/compartilharButton
${PIX_BTN_MEU_EXTRATO_AGENDAMENTO} 		                       id=${prefixo_${ENV}}/statementButton
${PIX_BTN_TOKEN_TECLA_4}                                       xpath=//android.view.ViewGroup[@content-desc="4"]/android.widget.TextView
${PIX_BTN_TOKEN_CONTINUAR}                                     id=${prefixo_${ENV}}/buttonFragmentValidateCodeTokenContinue
${PIX_BTN_TOKEN_LOADING}                                       id=${prefixo_${ENV}}/progressBar1
${PIX_TXT_VIEW_COMPROVANTE_DADOS_AGENDAMENTO}                  xpath=//android.widget.TextView[@text="Dados do agendamento"]
${PIX_TXT_VIEW_COMPROVANTE_AGENDADA}                           xpath=//android.widget.TextView[@text="Agendada"]
${PIX_BTN_CANCELAR_AGENDAMENTO}                                id=${prefixo_qa}/cancelTransactionButton
${PIX_BTN_CANCELAR_AGENDAMENTO_CONFIRM}                        id=${prefixo_qa}/positiveButton
${PIX_BTN_EDITAR_CHAVE}                                        xpath=//android.widget.Button[@content-desc="Editar"]
${PIX_BTN_EDITAR_CHAVE_RECEBER}                                xpath=//android.view.ViewGroup/android.widget.FrameLayout[2]/android.view.ViewGroup/android.widget.TextView[2]
${PIX_TXT_LISTA_CONTATOS}                                      xpath=//android.widget.TextView[@text="Para quem você quer fazer um Pix?"]
${PIX_BTN_FECHAR_MODAL_CHAVE}                                  id=${prefixo_${ENV}}/close_button_image_view
${PIX_BTN_FECHAR_FECHAR_JANELA}                                xpath=//android.widget.Button[@content-desc="btn_icon"]
${PIX_BTN_CONTINUE_COLAR_QRCODE}                               id=${prefixo_${ENV}}/continueButton
${PIX_TITLE_TELA_ENVIAR_PIX}                                   id=${prefixo_${ENV}}/textViewSelectPixFavoredContactForWhomTitle
${PIX_TEXT_VIEW_CHAVE_AGENCIA_CONTA}		                   xpath=//android.widget.TextView[contains(@text,'Agência')]
${PIX_BTN_VER_COMPROVANTE}		                               xpath=//android.view.View[@content-desc="Ver comprovante Pix"]
${PIX_TXT_TELA_COMPROVANTE}		                               xpath=//android.view.View[@content-desc="Comprovante"]
${PIX_TXT_COMPROVANTE_DADOS_PAGAMENTO}		                   id=${prefixo_${ENV}}/textViewTransactionTitle
${PIX_BTN_COMPARTILHAR_COMPROVANTE}                            xpath=//android.widget.Button[@content-desc="Compartilhar"] 
${PIX_BTN_OPCAO_COMPARTILHAMENTO_BLUETOOTH}                    xpath=//android.widget.TextView[contains(@text,'Bluetooth')]
${PIX_BTN_CONTINUAR}                                           id=${prefixo_${ENV}}/continueButton
${PIX_AGENDAMENTO_DO_PIX}                                      id=${prefixo_${ENV}}/descricao_text_view
${PIX_LOADING}                                                 id=${prefixo_${ENV}}/progressBar1
${PIX_CALENDARIO_AGENDAMENTO}                                  id=${prefixo_${ENV}}/text_input_end_icon
${PIX_BTN_EXTRATO}                                             xpath=//android.view.ViewGroup[@content-desc="Ver meu extrato"]/android.view.ViewGroup
${PIX_BTN_LANCAM_FUTURO}                                       id=${prefixo_${ENV}}/filtro_futuro_button 
${PIX_TXT_VIEW_LANCEMENTO}                                     xpath=//androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]
${PIX_BTN_MINHA_CONTA}		                                   xpath=//android.widget.TextView[@text="Minha conta"]
${PIX_MODAL_RESUMO_PIX}               		                   xpath=//android.view.View[@content-desc="Resumo do Pix"]
${PIX_TXT_NOME_CHAVE_RESUMO_PIX}     		                   xpath=//android.view.View[contains(@content-desc,'Chave')]
${PIX_BTN_FAZER_SAQUE_ENVIAR_PIX}                              xpath=//android.widget.Button[@content-desc="Fazer saque e enviar Pix"]
${PIX_IMG_VIEW_SAQUE_ANIV_FGTS}                                xpath=//android.widget.ImageView[contains(@content-desc,'Antecipação do Saque-Aniversário FGTS')]
${PIX_BTN_ANTECIPAR_SAQUE_ANIVERSARIO}                         xpath=//android.widget.Button[@content-desc="Antecipar Saque-Aniversário"]
${PIX_VIEW_PGTO_SALDO_MAIS_CARTAO}                             xpath=//android.view.View[@content-desc="Complete com o Cartão de Crédito"]
${PIX_TXT_VALOR_UTILIZADO_CONTA}			                   xpath=//android.widget.EditText[@text="R$ 0,00"]	
${PIX_IMG_VIEW_PRECISA_MAIS_DINHEIRO}                          xpath=//android.widget.ImageView[contains(@content-desc,'Precisa de mais dinheiro?')]
${PIX_VIEW_SAQUE_CARTAO}                                       xpath=//android.view.View[@content-desc="Saque do cartão de crédito"]
${PIX_TXT_DADOS_NOME_PAGADOR}		                           xpath=//android.view.View[@content-desc="Amara Ira"]
${PIX_TXT_DADOS_CPF_FORMATADO}		                           xpath=//android.view.View[@content-desc="***.685.559-**"]
${PIX_TXT_INSTITUICAO}			                               xpath=//android.view.View[@content-desc="318 - Banco BMG S.A"]
${PIX_TXT_VER_COMPROVANTE_SAQUE}			                   xpath=//android.view.View[@content-desc="Ver comprovante do saque"]
${PIX_TXT_COMPROVANTE_SAQUE_DATA_SOLICITACAO}		           xpath=//android.view.View[contains(@content-desc,'/')]
${PIX_TXT_COMPROVANTE_SAQUE_VALOR_SAQUE}		               xpath=//android.view.View[contains(@content-desc,'R$')][1]
${PIX_TXT_COMPROVANTE_SAQUE_IOF}			                   xpath=//android.view.View[contains(@content-desc,'%')][1]
${PIX_TXT_COMPROVANTE_SAQUE_TAXA}			                   xpath=//android.view.View[contains(@content-desc,'a.m')][1]
${PIX_TXT_COMPROVANTE_SAQUE_CET}			                   xpath=//android.view.View[contains(@content-desc,'a.a')]
${PIX_TXT_COMPROVANTE_SAQUE_VALOR_OPERACAO}		               xpath=//android.view.View[contains(@content-desc,'R$')][2]
${PIX_BTN_VOLTAR_PARA_FORMA_PAGAMENTO}                         xpath=//android.widget.Button[@content-desc="Voltar"]
${PIX_MODAL_FORMA_PAGAMENTO}                                   xpath=//android.view.View[@content-desc="Forma de pagamento"]
${PIX_BTN_TELA_SUCESSO_RECEBER_PIX}			                   xpath=//android.widget.Button[@content-desc="Receber Pix"]
${PIX_TXT_TIPO_QR_CODE}					                       id=${prefixo_${ENV}}/action_bar_title_text
${CONTATO_SALVO}                                               xpath=(//android.widget.ImageView[@resource-id="${prefixo_${ENV}}/imageViewSelectPixFavoredContactForward"])[1]
${CHAVE_CONTATO_SALVO}                                         id=${prefixo_${ENV}}/imageViewPixContactDetailsForward
${PIX_CADASTRAR_CHAVE}                                         id=br.com.bancobmg.bancodigital.qa:id/addKeyConstraint
${PIX_CONFIRMAR_CADASTRO}                                      id=br.com.bancobmg.bancodigital.qa:id/nextButton
${PIX_CADASTRAR_NOVA_CHAVE}                                    xpath=//android.widget.TextView[@text='Ver minhas chaves']
${PIX_CADASTRAR_NOVA_CHAVE_EMAIL}                              xpath=(//android.view.ViewGroup[@resource-id="br.com.bancobmg.bancodigital.qa:id/keyConstraint"])[1]/android.view.ViewGroup
${CAPSULA_VALORES_PIX}                                         xpath=//android.view.ViewGroup[@resource-id="${prefixo_${ENV}}/keyboard_virtual_money_view"]/android.view.ViewGroup
${VALOR_CAPSULA_PIX_20}                                        xpath=//android.widget.Button[@content-desc="R$ 20"]
${VALOR_CAPSULA_PIX_40}                                        xpath=//android.widget.Button[@content-desc="R$ 40"]
${VALOR_CAPSULA_PIX_50}                                        xpath=//android.widget.Button[@content-desc="R$ 50"]
${VALOR_CAPSULA_PIX_100}                                       xpath=//android.widget.Button[@content-desc="R$ 100"]
${VALOR_CAPSULA_PIX_150}                                       xpath=//android.widget.Button[@content-desc="R$ 150"]
${VALOR_CAPSULA_PIX_200}                                       xpath=//android.widget.Button[@content-desc="R$ 200"]
${VALOR_CAPSULA_PIX_OUTRO_VALOR}                               xpath=//android.widget.Button[@content-desc="outro valor"]
${LABEL_SELEC_CHAVE_ENVIAR}                                    xpath=//android.widget.TextView[@text='Selecione a chave para enviar']
${CHAVE_PIX_VINCULADA_CONTATO}                                 id=${prefixo_${ENV}}/constraintLayoutPixContactDetailsContainer
${INPUT_INSERIR_PIX_DESTINATARIO}                              id=${prefixo_${ENV}}/clearableEditTextKeyValue
${INPUT_COPIA_COLA}                                            xpath=//android.widget.EditText[@content-desc="Cole o código do Pix que quer pagar"] 
${CONTATO_ENCONTRADO_BUSCA}                                    xpath=//android.widget.TextView[@text='Kailyn Patience']
${TOQUE_MOSTRAR_SALDO_CONTA}                                   xpath=//android.widget.TextView[@text='Toque para mostrar']
${SALD0_CONTA_TELA_VALOR_PIX}                                  id=${prefixo_${ENV}}/saldo_text_view
${BTN_AJUDA_TELA_VALOR_PIX}                                    xpath=//android.widget.TextView[@text='AJUDA']
${AJUDA_TELA_VALOR_PIX_PASSO_1}                                xpath=//android.widget.TextView[@text='Um novo jeito de pagar e transferir']
${TXT_TELA_AJUDA_PIX_PASSO_01}                                 id=${prefixo_${ENV}}/descriptionTextView
${AJUDA_TELA_VALOR_PIX_PASSO_2}                                xpath=//android.widget.TextView[@text='É pra todo mundo!']
${TXT_TELA_AJUDA_PIX_PASSO_02}                                 id=${prefixo_${ENV}}/descriptionTextView
${AJUDA_TELA_VALOR_PIX_PASSO_3}                                xpath=//android.widget.TextView[@text='Como eu faço um Pix?']
${TXT_TELA_AJUDA_PIX_PASSO_03}                                 id=${prefixo_${ENV}}/descriptionTextView
${BTN_PROXIMA_TELA_AJUDA}                                      id=${prefixo_${ENV}}/nextImageView
${BTN_CADASTRAR_NOVA_CHAVE_PIX}                                id=${prefixo_${ENV}}/buttonPixContactDetailsNewPixKey
${TELA_TIPO_CHAVE_PIX}                                         xpath=//android.widget.TextView[@text='Tipo de chave']
${TELA_ENVIAR_PIX}                                             xpath=//android.widget.TextView[@text='Enviar Pix']
${TXT_NAO_POSSUI_CHAVE_PIX}                                    id=${prefixo_${ENV}}/textViewInfoTitlePix
${TXT_ADC_CONTATO_MANUALMENTE}                                 id=${prefixo_${ENV}}/textViewInfoContentPix
${BTN_QR_CODE_TELA_ENVIAR_PARA}                                id=${prefixo_${ENV}}/imageButtonPayWithQrCode
${TXT_QR_CODE_CAM_LIGADA}                                      xpath=//android.widget.TextView[@text='Direcione o celular para o QR Code para efetuar o pagamento']
${BTN_ICONE_LAPIS}                                             id=${prefixo_${ENV}}/button_toolbar
${BTN_ICONE_LIXEIRA}                                           id=${prefixo_${ENV}}/imageViewPixContactDetailsDelete
${TXT_CONTATO_SERA_EXCLUIDO}                                   xpath=//android.widget.TextView[@text='Contato será excluído']
${TOQUE_MOSTRAR_SALDO_CONTA}                                   xpath=//android.widget.TextView[@text='Toque para mostrar']
${SALD0_CONTA_TELA_VALOR_PIX}                                  id=${prefixo_${ENV}}/saldo_text_view
${CAD_NOVA_CHAVE_PIX}                                          xpath=//android.view.ViewGroup[@content-desc="Cadastrar nova chave"]
${BTN_CAD_CHAVE_EMAIL}                                         xpath=//android.view.ViewGroup[@content-desc="E-mail"]
${BTN_CAD_CHAVE_CPF}                                           xpath=//android.view.ViewGroup[@content-desc="CPF"]/android.view.ViewGroup
${BTN_CAD_CHAVE_CELULAR}                                       xpath=(//android.view.ViewGroup[@resource-id="br.com.bancobmg.bancodigital.qa:id/keyConstraint"])[2]/android.view.ViewGroup
${BTN_CAD_CHAVE_CELULAR_CONTA_PJ}                              xpath=//android.widget.TextView[@text='Número de celular']
${BTN_CAD_CHAVE_CNPJ_CONTA_PJ}                                 xpath=//android.widget.TextView[@text='CNPJ']
${BTN_CAD_CHAVE_ALEATORIA}                                     xpath=//android.view.ViewGroup[@content-desc="Chave aleatória"]
${BTN_CAD_CNPJ}                                                xpath=//android.view.ViewGroup[@content-desc="CNPJ"]
${BTN_AJUDA_TELA_VALOR_PIX}                                    xpath=//android.widget.TextView[@text='AJUDA']
${AJUDA_TELA_VALOR_PIX_PASSO_1}                                xpath=//android.widget.TextView[@text='Um novo jeito de pagar e transferir']
${TXT_TELA_AJUDA_PIX_PASSO_01}                                 id=${prefixo_${ENV}}/descriptionTextView
${AJUDA_TELA_VALOR_PIX_PASSO_2}                                xpath=//android.widget.TextView[@text='É pra todo mundo!']
${TXT_TELA_AJUDA_PIX_PASSO_02}                                 id=${prefixo_${ENV}}/descriptionTextView
${AJUDA_TELA_VALOR_PIX_PASSO_3}                                xpath=//android.widget.TextView[@text='Como eu faço um Pix?']
${TXT_TELA_AJUDA_PIX_PASSO_03}                                 id=${prefixo_${ENV}}/descriptionTextView
${BTN_PROXIMA_TELA_AJUDA}                                      id=${prefixo_${ENV}}/nextImageView
${BTN_CADASTRAR_NOVA_CHAVE_PIX}                                xpath=//android.widget.Button[@text='Cadastrar nova chave Pix']
${TELA_TIPO_CHAVE_PIX}                                         xpath=//android.widget.TextView[@text='Tipo de chave']
${TELA_ENVIAR_PIX}                                             xpath=//android.widget.TextView[@text='Enviar Pix']
${TXT_NAO_POSSUI_CHAVE_PIX}                                    id=${prefixo_${ENV}}/textViewInfoTitlePix
${TXT_ADC_CONTATO_MANUALMENTE}                                 id=${prefixo_${ENV}}/textViewInfoContentPix
${BTN_QR_CODE_TELA_ENVIAR_PARA}                                id=${prefixo_${ENV}}/imageButtonPayWithQrCode
${TXT_QR_CODE_CAM_LIGADA}                                      xpath=//android.widget.TextView[@text='Direcione o celular para o QR Code para efetuar o pagamento']
${BTN_ICONE_LAPIS}                                             id=${prefixo_${ENV}}/button_toolbar
${BTN_ICONE_LIXEIRA}                                           id=${prefixo_${ENV}}/imageViewPixContactDetailsDelete
${TXT_CONTATO_SERA_EXCLUIDO}                                   xpath=//android.widget.TextView[@text='Contato será excluído']
${BTN_VER_MINHAS_CHAVES}                                       xpath=//android.widget.TextView[@text='Ver minhas chaves']
${TELA_MINHAS_CHAVES_VAZIA}                                    xpath=//androidx.recyclerview.widget.RecyclerView[@resource-id="${prefixo_${ENV}}/keysRecycler"]
${CADASTRAR_NOVA_CHAVE_MINHAS_CHAVES}                          xpath=//android.widget.TextView[@text="Cadastrar nova chave"]
${BANCO_APRESENTADO_CONTATO_CHAVE_PIX}                         xpath=//android.widget.TextView[@text='Banco BMG S.A.']
${TXT_NAO_ENCONTROU_CHAVE_PIX}                                 id=${prefixo_${ENV}}/textinput_error
${TXT_TIT_MINHAS_CHAVES}                                       id=${prefixo_${ENV}}/action_bar_title_text               
${BTN_OCULTAR_SALDO}                                           id=${prefixo_${ENV}}/hideImageView
${PIX_VIEWGROUP_CHAVE_PIX}                                     xpath=//androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]/android.view.ViewGroup
${PIX_VIEWGROUP_EXCLUIR_CHAVE}                                 xpath=//android.view.ViewGroup[@content-desc="Excluir chave"]/android.view.ViewGroup/android.widget.TextView
${PIX_VIEWGROUP_CADASTRAR_NOVA_CHAVE}                          xpath=//android.widget.TextView[contains(@text,"Cadastrar nova chave")]
${PIX_BTN_PCONFIRMAR_EXCLUSAO}                                 id=${prefixo_${ENV}}/positiveButton
${PIX_BTN_PCONFIRMAR_CADASTRO}                                 id=${prefixo_${ENV}}/positiveButton
${BTN_PULAR_AJUDA}                                             id=${prefixo_${ENV}}/jumpTextView
${DATA_AGENDAMENTO}                                            id=br.com.bancobmg.bancodigital.qa:id/dateEditText
${INPUT_INSERIR_VALOR}                                         id=br.com.bancobmg.bancodigital.qa:id/valorEditText
${VALOR_INSERIDO_SUP_10DIGITOS}                                xpath=//android.widget.EditText[@text='R$ 12.345.678,90']
${SOMA_VALORES_CAPSULAS}                                       xpath=//android.widget.EditText[@text='R$ 5.600,01']
${DATA_QUANDO_SERA_ENVIADO_PIX}                                id=br.com.bancobmg.bancodigital.qa:id/textViewSendDate
${INPUT_CAD_CHAVE_CELULAR}                                     id=${prefixo_${ENV}}/celInputEditText
${MODAL_PIX_TOKEN_INVALIDO}                                    xpath=//android.widget.TextView[contains(@text,'Token digitado não é válido')]
${BTN_CONTINUAR}                                               xpath=//android.widget.Button[@text='Continuar']
${BTN_MINHA_CHAVE_CPF}                                         xpath=//android.view.ViewGroup[@content-desc="760.702.069-16"]/android.view.ViewGroup
${BTN_MINHA_CHAVE_ALEATORIA}                                   xpath=//android.view.ViewGroup[@content-desc="926cb881-fb31-4e33-aba8-841aaf763549"]/android.view.ViewGroup
${BTN_CADASTRAR_NOVA_CHAVE}                                    id=br.com.bancobmg.bancodigital.qa:id/addKeyConstraint
${BTN_COMPARTILHAR_COMPROVANTE}                                id=br.com.bancobmg.bancodigital.qa:id/compartilharButton
${EXTRATO_PAGAMENTO_PIX}                                       xpath=//android.view.ViewGroup[@content-desc="EXTRATO_Pagamento pix"][1]
${BTN_CADASTRAR_CHAVE_PIX}                                     id=${prefixo_${ENV}}/continuarButton
${BTN_DEIXAR_PRA_DEPOIS}                                       id=${prefixo_${ENV}}/deixarParaDepoisButton
${BTN_FAVORECIDO_FAZER_PIX}                                    xpath=//android.widget.Button[@content-desc="Fazer Pix"]
${BTN_VOLTAR_MODAL_CADASTRO_CHAVE}                             id=${prefixo_${ENV}}/back_image_view
${TXT_CAMPO_MINHAS_INFORMACOES}                                xpath=//android.widget.TextView[@text='Minhas informações']
${TXT_CAMPO_CHAVE_NAO_CADASTRADA}                              xpath=//android.widget.TextView[@text='Chave não cadastrada']
${SERVICO_INDISPONIVEL}                                        xpath=//android.widget.TextView[@text='Serviço indisponível']
${BTN_FECHAR_ENVIO_PIX}                                        xpath=//android.view.ViewGroup/android.view.ViewGroup/android.widget.ImageView[2]
${BTN_FECHAR_UNICO_ENVIO_PIX}                                  xpath=//android.view.View/android.widget.ScrollView/android.widget.Button
${ESTORNO_PIX_NAO_ENVIADO}                                     xpath=//android.widget.TextView[@text='Estorno envio pix']
${EXTRATO_ENVIO_PIX}                                           xpath=//androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]
${BTN_PULAR_TUTORIAL_PIX_SAQUE_TROCO}                          xpath=//android.widget.TextView[@text='Pular']
${BTN_CONTINUAR_PARA_ESSE_VALOR}                               xpath=//android.widget.Button[@text='Continuar para valor']
${BTN_FECHAR_PIX_REALIZADO}                                    xpath=//android.widget.Button[@content-desc="btn_icon"]
${TRANS_VALOR_PIX}                                             id=${prefixo_${ENV}}/textViewValueCommomPix
${TRANS_DATA_PIX}                                              id=${prefixo_${ENV}}/dateHoursText
${BTN_CAD_CHAVE_PIX}                                           xpath=//android.widget.Button[@text='Cadastrar chave']
${INPUT_CHAVE_PIX}                                             id=br.com.bancobmg.bancodigital.qa:id/clearableEditTextRegisterPixKey
${BTN_CHAVE_PIX}                                               id=br.com.bancobmg.bancodigital.qa:id/constraintLayoutPixKeyTypePixKeyContainer
${BTN_APAGAR_CHAVE_CONTATO_PIX}                                xpath=//android.widget.Button[@text='Ok, apagar chave e contato Pix']
${CONTATO_PARA_QUEM_FAZER_PIX}                                 id=${prefixo_${ENV}}/textViewSelectPixFavoredContactFullName
${PIX_TXT_VIEW_MINHA_CONTA}                                    xpath=//android.widget.TextView[@text='Minha conta']
${PIX_IMG_VIEW_FECHAR_TECLADO}                                 xpath=//android.widget.ImageView[@content-desc="Voltar"]
${BTN_TXT_VIEW_COPIAR_CODIGO}                                  xpath=//android.widget.TextView[contains(@text,'Copiar código')]
${BTN_CONFIRMAR_DADOS}                                         xpath=//android.widget.Button[@text='Sim, estão corretas']
${MINHAS_CHAVES_CHAVE_ALEATORIA_ATIVA}                         xpath=//android.widget.TextView[@text='Chave aleatória - ']
${MINHAS_CHAVES_CHAVE_CELULAR_ATIVA}                           xpath=//android.widget.TextView[@text='Celular - ']
${MINHAS_CHAVES_CHAVE_CPF_ATIVA}                               xpath=//android.widget.TextView[@text='CPF - ']
${MINHAS_CHAVES_CHAVE_EMAIL_ATIVA}                             xpath=//android.widget.TextView[@text='E-mail - ']
${BTN_ACESSAR_CONTA_PJ}                                        xpath=//(//android.widget.ImageView[@resource-id="br.com.bancobmg.bancodigital.qa:id/imageViewItemLoginAccountArrowRight"])[1]
${MINHAS_CHAVES_SIM_QUERO_EXCLUIR}                             xpath=//android.widget.Button[@text='Sim, quero excluir']
${BTN_OK_ENTENDI_MINHAS_CHAVES}                                xpath=//android.widget.Button[@text='Ok, Entendi']
${BTN_CONFIR_CAD_CHAVE_ALEATORIA}                              xpath=//android.widget.Button[@text='Confirmar e cadastrar']
${MINHAS_CHAVES_CHAVE_ALEATORIA}                               xpath=//android.widget.TextView[@text='Chave aleatória']
${MINHAS_CHAVES_CHAVE_CELULAR}                                 xpath=//android.widget.TextView[@text='Celular']
${BTN_FECHAR_SOLIC_CHAVE_PIX_SUCESSO}                          id=${prefixo_${ENV}}/closeImageView
${BTN_CAD_NOVO_CONTATO_PIX}                                    xpath=//android.widget.TextView[@text='Cadastrar novo contato Pix']
${BTN_EXCLUIR_CONTATO_PIX}                                     xpath=//android.widget.TextView[@text='EXCLUIR']
${CONTATO_CHAVE_DUPLA}                                         xpath=//android.widget.TextView[@text='JAYLA BRYNN']
${BTN_APAGAR_CHAVE_PIX}                                        xpath=//android.widget.Button[@text='Ok, apagar chave Pix']
${BTN_OK_CONTINUAR}                                            xpath=//android.widget.Button[@text='OK, continuar']
${EXCLUIR_CHAVE_PIX_SECUNDARIA}                                xpath=//android.view.ViewGroup[2]/android.widget.ImageView[2]
${CHAVE_ALEATORIA}                                             id=${prefixo_${ENV}}/keyTextView
${SUAS_INFORMACOES}                                            id=${prefixo_${ENV}}/nameTextView
${INFORMACOES_BANCO}                                           id=${prefixo_${ENV}}/bankInfoTextView
${EXCLUIR_PRIMEIRO_NUMERO_CELULAR}                             xpath=//android.widget.TextView[@text='Número de celular - '][1]
${EXCLUIR_PRIMEIRO_EMAIL}                                      xpath=//android.widget.TextView[@text='E-mail - '][1]
${CONSULTA_RECEB_TRANSF_EXTRATO}                               xpath=//android.view.ViewGroup[@content-desc="EXTRATO_Recebimento pix"][1]
${ICONE_MENU_TELA_INICAL_HAMBURGUER}                           xpath=//android.widget.Button[@content-desc="Ícone de menu"]
${SAIR_DO_APLICATIVO}                                          xpath=//android.widget.Button[@content-desc="Sair do aplicativo"]
${PIX_SOLICITACAO_PAG_SUCESSO}                                 xpath=//android.view.View[contains(@content-desc, "sucesso!")]
${PIX_REVISAO_MINHA_CONTA}                                     xpath=//android.widget.Button[@content-desc="Minha Conta"]
${PULAR_WALKTHROUGHT_SEM_CHAVES}                               id=${prefixo_${ENV}}/textViewBaseWalkthroughSkip
${AJUDA_VALOR_PIX}                                             xpath=//android.widget.TextView[@text='AJUDA']
${VOLTAR_AJUDA_PIX}                                            xpath=//android.view.ViewGroup/android.widget.ImageView[1]
${PIX_CONTATO_VALIDO_1}                                        xpath=//android.view.ViewGroup[@content-desc="Ag"]
${ESTAMOS_ENVIANDO_SEU_PIX}                                    xpath=//android.widget.TextView[@text='Estamos enviando o seu Pix...']
${PIX_EXTRATO_MENUS}                                           xpath=//android.widget.TextView[contains(@text,'Extrato')]
${RECEBIMENTO_CHAVE_PIX_EXTRATO_PIX}                           xpath=//android.view.ViewGroup[1]/android.widget.TextView[2]

*** Keywords ***
Ir para home do pix 
    Verificar se elemento está visível        ${PIX_BTN_HOME}
    Clicar no botao                           ${PIX_BTN_HOME}

Pagar com Pix
    Verificar se elemento está visível         ${PIX_BTN_ENVIAR_PIX}
    clicar no botao                            ${PIX_BTN_ENVIAR_PIX} 
   
Adicionar a chave pix
    clicar no botao                             ${PIX_TXTVIEW_NOME_CONTATO}         

Clicar na chave pix
    clicar no botao                             ${PIX_TXTVIEW_CHAVE_CONTATO}

Validar favorecidos
    clicar no botao                             ${PIX_TXT_VIEW_LISTA_FAVORECIDOS} 

Abrir a tela de pagamento pix
    [Arguments]     ${valor}    
    Adicionar a chave pix
    Clicar na chave pix
    Adicionar valor pix                        ${valor}
    Swipe para baixo
    Clicar no botao                            ${PIX_BTN_FORMA_PGTO}

Informar o valor para usar o saldo da conta
    [Arguments]   ${valor_pix}
    Clicar no botao                             ${PIX_VIEW_SALDO_DA_CONTA} 
    Inserir texto                               ${PIX_VIEW_SALDO_DA_CONTA}         ${valor_pix}

Clicar em Saldo e cartão
    clicar no botao                            ${PIX_VIEW_PGTO_SALDO_E_CARTAO} 

Seguir para o token
    clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR}
    clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}

Inserir token SMS resumido
    Sleep    5s
    Verificar se o texto está visível    Código por mensagem
    Inserir token SMS                          4
    Clicar no botao                            ${PIX_BTN_CONTINUAR}

Inserir token SMS inválido
    Wait Until Element Is Visible              ${LOGIN_INPUT_SMS1}
    Inserir token SMS                          3

Inserir token CVV   
    [Arguments]    ${cvv}
    Wait Until Element Is Visible              ${TOKEN_INPUT_cvv}               ${TIMEOUT}   
    Input Text                                 ${TOKEN_INPUT_cvv}               ${cvv}
    ${BUTTON_BY_TEXT}                          BUTTON_BY_TEXT                   Continuar
    Clicar no botao                            ${BUTTON_BY_TEXT} 
    clicar no botao                            ${LOGIN_BTN_SENHA_CARTAO}      
    clicar no botao                            ${LOGIN_BTN_INFORMAR_SENHA}
    Inserir senha cartão
    clicar no botao                            ${LOGIN_BTN_SENHA_CARTAO}

Inserir token somente CVV   
    [Arguments]    ${cvv}
    Wait Until Element Is Visible              ${TOKEN_INPUT_cvv}               ${TIMEOUT}   
    Input Text                                 ${TOKEN_INPUT_cvv}               ${cvv}
    Click Text 		        	               Continuar    

Ver a tela de pagamento
    Verificar se elemento está visível         ${PIX_VIEW_PGTO_SALDO_E_CARTAO}  
    Page Should Not Contain Element            ${ONBOARDING_BTN_OK_TOKEN} 

Clicar para voltar 
    Wait Until Element Is Visible              ${PIX} 
    
Inserir senha cartão  
    Input Text    ${TOKEN_DIGITAR_SENHA_CARTAO}    1593
    Press Keycode     66

Adicionar valor pix
    [Arguments]     ${valor}
    Wait Until Element Is Visible              ${PIX_BTN_VALOR_PIX}             ${TIMEOUT} 
    Input Text                                 ${PIX_BTN_VALOR_PIX}             ${valor}

Ver Saldo disponível
    Verificar se elemento está visível         ${PIX_TEXTVIEW_SALDO}  
    Clicar no botao                            ${PIX_TEXTVIEW_SALDO}
Ver saldo da Conta
    Verificar se elemento está visível         ${PIX_BTN_SALDO_DA_CONTA} 

Fazer login e ir para a home
    [Arguments]      ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login     ${cpf}      ${senha} 
    Seguir para a home

Fazer login e ir para a home sem duda
    [Arguments]      ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login     ${cpf}      ${senha}
    Seguir para a home sem duda

Fazer login e ir para a home CNPJ
    [Arguments]      ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login     ${cpf}      ${senha}
    Seguir para a home CNPJ
    Pular duda

Seguir para a home CNPJ
    clicar no botao              ${LOGIN_BTN_FECHAR_MODAL}
    Clicar no botao              ${ESCOLHER_CONTA_CNPJ_CT_166_PIX}

Fazer login e ir para a home conta bloqueada
    [Arguments]      ${cpf}      ${senha}
    Abrir a tela de login
    Fazer login     ${cpf}      ${senha}
    Seguir para minha conta

Clicar no cartão de crédito
    Clicar no elemento                          ${PIX_VIEW_PGTO_CARTAO_CREDITO}
 
E estou na tela Forma de pagamento
    [Arguments]
    Pagar com Pix
    Adicionar a chave pix
    Clicar na chave pix

E clico no botão “Continuar para revisão”
    clicar no botao    ${PIX_BTN_FORMA_PGTO}

Abrir a tela de extrato Pix
    # Swipe Up to element    ${PIX_BTN_EXTRATO}
    # Clicar no botao        ${PIX_BTN_EXTRATO}
    Swipe rigth to element     ${PIX_EXTRATO_MENUS}
    Clicar no botao            ${PIX_EXTRATO_MENUS}

Abrir o card minhas informações
    Clicar no botao                            ${PIX_VIEW_HOME_PIX}
    Clicar no botao                            ${PIX_BTN_IR}

Ver o card Última transação              
    Abrir a tela de extrato Pix

Abrir a home do pix
    Clicar no botao                            ${PIX_VIEW_HOME_PIX}
    Clicar no botao                            ${PIX_BTN_IR}   

Clicar em Meus contatos Pix
    Clicar no elemento                        ${PIX_BTN_MEUS_CONTATOS} 

Clicar para alterar horario noturno
    Clicar no botao                           ${PIX_VIEW_FAIXA_HORARIO_NOTURNO}  
    Clicar no botao                           ${PIX_TXT_VIEW_ALTERAR_HORARIO_NOTURNO_FAIXA}

Adicionar senha Token
    Verificar se elemento está visível        ${PIX_LBL_SENHA}    
    Input Text                                ${PIX_LBL_SENHA}        ${pix.senha}

Seguir para alterar horario noturno 
    Swipe rigth to element         ${PIX_BTN_MEUS_LIMITES_PIX}
    Clicar no botao                ${PIX_BTN_MEUS_LIMITES_PIX}

Alterar horário para as 22h
    Clicar no botao        ${PIX_TXT_VIEW_ALTERAR_HORARIO_NOTURNO_FAIXA}    
    Clicar no botao        ${PIX_TXT_VIEW_NOTURNO_22h}

Abrir home do pix após exclusão de chave
    Swipe up to element    ${PIX_BTN_MINHA_CONTA} 
    Clicar no botao        ${PIX_BTN_MINHA_CONTA}
    Clicar no botao        ${PIX_VIEW_HOME_PIX}

Alterar horario noturno pix
    [Arguments]        ${elemento}
    ${STATUS}   ${condition}=    Run Keyword And Ignore Error    Wait Until Page Contains Element     ${elemento}   timeout=15   error=false
    Run Keyword If     '${STATUS}' == 'PASS'
    ...     Alterar para 22h
    ...     ELSE IF    '${STATUS}' == 'FAIL'
    ...     Alterar para 20h

Alterar para 22h
    Clicar no botao        ${PIX_TXT_VIEW_ALTERAR_HORARIO_NOTURNO_FAIXA}
    Clicar no botao        ${PIX_TXT_VIEW_ALTERAR_NOTURNO_22h}

Alterar para 20h
    Clicar no botao        ${PIX_TXT_VIEW_ALTERAR_HORARIO_NOTURNO_FAIXA}
    Clicar no botao        ${PIX_TXT_VIEW_ALTERAR_NOTURNO_20h}

Validar saldo da conta
    Wait Until Page Does Not Contain Element    ${PIX_BTN_TOKEN_LOADING}    timeout=${TIMEOUT}
    Wait Until Element Is Visible    ${PIX_TEXTVIEW_TOQUE_PARA_MOSTRAR}
    Clicar no botao        ${PIX_TEXTVIEW_TOQUE_PARA_MOSTRAR}
    Wait Until Element Is Visible    ${PIX_TEXTVIEW_SALDO}
    ${valor_saldo}=        Get Text     ${PIX_TEXTVIEW_SALDO}
    ${valor_saldo_convertido}=     Convert To Number   ${valor_saldo.split()[1].replace(',', '')}
    ${somatoria}=     Set Variable    200.000
    ${valor_acima_saldo}=   Evaluate      ${valor_saldo_convertido} + ${somatoria }
    Set Global Variable    ${valor_acima_saldo}
    Log                    ${valor_acima_saldo}

Validar token pix
    [Arguments]    ${cvv}        
    Adicionar senha Token
    Clicar no botao                           ${LOGIN_BTN_VAMOS_COMECAR}  
    Clicar no botao                           ${LOGIN_BTN_ENVIAR_CODIGO}
    Inserir token CVV                         ${cvv}
    Clicar no botao                           ${LOGIN_BTN_SENHA_CARTAO}
       
Incluir dados pagador pix
    [Arguments]            ${nome_pagador}    ${cpf_pagador}
    Inserir texto          ${PIX_INPUT_NOME_PAGADOR}           ${nome_pagador}
    Inserir texto          ${PIX_INPUT_CPF_PAGADOR}            ${cpf_pagador}
    Clicar no botao        ${PIX_BTN_CONTINUAR_MINHAS_CHAVE}

Pular modal QR code
    ${STATUS}   ${condition}=    Run Keyword And Ignore Error    Wait Until Page Contains Element     ${PIX_PULAR_MODAL_QRCODE}     timeout=5
    Run Keyword If     '${STATUS}' == 'PASS'
    ...     Clicar no botao    ${PIX_PULAR_MODAL_QRCODE}
    ...     ELSE IF    '${STATUS}' == 'FAIL' 
    ...     Clicar no botao                       ${PIX_PAGAR_QRCODE_COPIA_COLA}

Inserir senha eletrônica
    Inserir senha cartão
     clicar no botao                             ${INPUT_ELEM_TOKEN5}
     clicar no botao                             ${INPUT_ELEM_TOKEN7}

Ir para a tela de Revisão
    E clico no toggle Agendar pagamento
    E clico no botão Continuar
    Então sou direcionado para tela de Revisão

Validar data menor que atual desabilitada
    ${data_atual} =      Get Current Date    result_format=%Y-%m-%d
    ${data_menor_que_atual} =        Subtract Time From Date    ${data_atual}    1 days
    ${dia_anterior} =     Convert Date    ${data_menor_que_atual}    result_format=%d
    ${dia_anterior}       Evaluate            "${dia_anterior}".lstrip("0")
    ${data_anterior}    Set Variable    xpath=//android.widget.CheckedTextView[@text="${dia_anterior}"]
    Log to Console  ${data_anterior}
    Element Should Be Disabled    ${data_anterior}

Pular modal Cadastro de chave
    ${MODAL_VISIVEL}    Run Keyword And Return Status      Wait Until Element Is Visible     ${PIX_BTN_FECHAR_MODAL_CHAVE}     timeout=5
    ${SEM_MODAL}        Run Keyword And Return Status      Page Should Not Contain Element   ${PIX_BTN_FECHAR_MODAL_CHAVE}     timeout=5
    IF                  ${MODAL_VISIVEL}
    Clicar no botao     ${PIX_BTN_FECHAR_MODAL_CHAVE}
    Clicar no botao     ${PIX_VIEW_HOME_PIX}
    ELSE IF             ${SEM_MODAL} 
    Page Should Not Contain Element   ${PIX_BTN_FECHAR_MODAL_CHAVE}
    END

Fazer pix com chave
    [Arguments]    ${chave_pix}     
    Clicar no botao          ${PIX_BTN_ENVIAR_PIX}
    Inserir texto            ${PIX_INPUT_DESTIN}        ${chave_pix}
    Clicar no botao          ${PIX_BTN_FAZER_PIX_DEST}
    Inserir texto            ${PIX_BTN_VALOR_PIX}       ${valor_pix}
    Clicar no elemento       ${PIX_BTN_FORMA_PGTO}
    Sleep    3s
    Swipe Up to element      ${PIX_REVISAO_ENVIAR_PIX}
    Clicar no botao          ${PIX_REVISAO_ENVIAR_PIX}

Fazer pix passo a partir da insercao de valor
   [Arguments]		        ${valor_pix}
   Inserir texto            ${PIX_BTN_VALOR_PIX}       ${valor_pix}
   Clicar no elemento       ${PIX_BTN_FORMA_PGTO}
   Swipe Up to element    ${PIX_REVISAO_ENVIAR_PIX} 
   Clicar no botao        ${PIX_REVISAO_ENVIAR_PIX} 
   
Validar token agendamento
    Adicionar senha Token
   Clicar no elemento       ${PIX_VIEW_PGTO_SALDO}
   Swipe para encontrar elemento     50    90    50    20     1000       ${PIX_BTN_ENVIAR_REVISAO}
   clicar no botao          ${LOGIN_BTN_ENVIAR_CODIGO}
   Inserir token SMS    4
   Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
   Clicar no botao          ${TOKEN_BTN_CONTINUAR_SUCESSO}
   Verificar se elemento está visível com tempo de espera     ${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}    60s

Seguir para o codigo SMS
    Clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR} 
    Clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}
    Wait Until Element Is Visible              ${TOKEN_LABEL_SENHA}

Validar agendamento
    Adicionar senha Token
    Seguir para o codigo SMS
    Repeat Keyword                             6    Input Text Into Current Element            4
    Press Keycode    66
    Sleep    6
    Clicar no botao    ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Clicar no botao    ${TRANSFERIR_BTN_TOKEN_CONTINUAR}
    Sleep    5 
    Adicionar senha Token

#Alguns fluxos solicitam a senha 2x
Validar token pix - SMS
    Adicionar senha Token
    Seguir para o codigo SMS
    Repeat Keyword                             6    Input Text Into Current Element            4
    Press Keycode    66
    Sleep    6
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Adicionar senha Token

#Alguns fluxos solicitam a senha apenas 1x
Validar Token - SMS 
    Adicionar senha Token
    Clicar no botao                            ${LOGIN_BTN_VAMOS_COMECAR} 
    Clicar no botao                            ${LOGIN_BTN_ENVIAR_CODIGO}
    Wait Until Element Is Visible              ${TOKEN_LABEL_SENHA}
    Repeat Keyword                             6    Input Text Into Current Element            4
    Sleep    6
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR}

Realizar um pix utilizando forma de pagamento Saldo + Cartao
    [Arguments]					${valor}		${valor_retirar_conta}
    Inserir texto               ${PIX_BTN_VALOR_PIX}     ${valor}
    Clicar no elemento          ${PIX_BTN_FORMA_PGTO}  
    Clicar no elemento          ${PIX_VIEW_PGTO_SALDO_MAIS_CARTAO}  
    Clicar no elemento          ${PIX_TXT_VALOR_UTILIZADO_CONTA}               
    Inserir texto               ${PIX_TXT_VALOR_UTILIZADO_CONTA}     ${valor_retirar_conta}
    Clicar no botao             ${PIX_BTN_SALDO_CONTINUAR}
    Swipe para encontrar elemento     50    80    50    20     1000       ${PIX_BTN_CONTINUAR_PARA_REVISAO}
    Swipe para encontrar elemento     50    80    50    20     1000       ${PIX_BTN_FAZER_SAQUE_ENVIAR_PIX}
    Swipe para baixo
    Clicar no botao             ${LOGIN_BTN_ENVIAR_CODIGO}
    Inserir token SMS           4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao             ${TOKEN_BTN_CONTINUAR_SUCESSO}

Ir para a home PIX
   sleep    5
   Clicar no botao             ${PIX_VIEW_HOME_PIX}

Realizar tentativa de pagamento de QR code sem valor
    [Arguments]    ${qr_code}    ${valor}
    Clicar no botao                       ${PIX_BTN_PAGAR_COM_QRCODE}
    Clicar no botao                       ${PIX_BTN_PULAR_EXPLICACAO}
    Clicar no botao                       ${PIX_BTN_FECHAR_CADASTRAR_NOVA_CHAVE}
    Clicar no botao                       ${PIX_VIEW_HOME_PIX}
    Clicar no botao                       ${PIX_BTN_PAGAR_COM_QRCODE}
    Clicar no botao                       ${PIX_PAGAR_QRCODE_COPIA_COLA}
    Inserir texto    ${PIX_INPUT_QRCODE_COPIA_COLA}    ${qr_code}
    Hide Keyboard
    Clicar no botao                        ${PIX_BTN_CONTINUE_COLAR_QRCODE}
    Clicar no botao                        ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    Inserir texto                          ${PIX_BTN_VALOR_PIX}    ${valor}
    Clicar no botao                        ${PIX_BTN_CONTINUAR_REVISAO}
    
Concluir pagamento de QR code sem valor e refazer a transação
    [Arguments]    ${qr_code}    ${valor}
    Wait Until Element Is Visible    ${PIX_SOLICITACAO_PAG_SUCESSO}    120
    Swipe para encontrar elemento    50    70    50    10    1000    ${BTN_MINHA_CONTA}
    Clicar no botao    ${PIX_VIEW_HOME_PIX}
    Realizar tentativa de pagamento de QR code sem valor    ${qr_code}    ${valor}

Verifica a aparicao do walkthrough minhas chaves
    FOR    ${INDEX}    IN RANGE    1    21
        Sleep    1s
        ${walktrough_chaves}=     Run Keyword And Return Status    Element Should Be Visible    ${PULAR_WALKTHROUGHT_SEM_CHAVES}
        ${criar_chave}=     Run Keyword And Return Status    Element Should Be Visible    ${PIX_CADASTRAR_CHAVE}
        IF    '${walktrough_chaves}' == '${true}'
            Click Element     ${PULAR_WALKTHROUGHT_SEM_CHAVES}
        ELSE IF    '${criar_chave}' == '${true}'
            Exit For Loop
        ELSE IF    ${INDEX}>=20
            Fail    Elemento nao encontrado: ${PIX_CADASTRAR_CHAVE}
        END
    END
