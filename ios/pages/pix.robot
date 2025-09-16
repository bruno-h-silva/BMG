*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${PIX_BTN_HOME}                                      xpath=//*[@name="Pix" or @name="Área Pix"]
${PIX_BTN_ENVIAR_PIX}                                xpath=//XCUIElementTypeButton[contains(@name,"Pix") or contains(@name,"pix")]
${PIX_BTN_ENVIAR_PIX_HOME_PIX}                       id=btn_enviar_pix
${PIX_BTN_ENVIAR_PIX_DUDA}                           xpath=//XCUIElementTypeButton[@name="btn_enviar_pix"][@visible="true"]
${PIX_INPUT_DESTIN}                                  id=tf_text_field
${PIX_INPUT_DESTIN_PREENCHIDO}                       xpath=//XCUIElementTypeTextField[contains(@name,"tf_")]
${PIX_BTN_FAZER_PIX_DEST}                            xpath=//XCUIElementTypeButton[contains(@name,"btn_fazer_pix")]
${PIX_BTN_FAZER_PIX_EMAIL}                           id=btn_fazer_pix_para_este_e-mail
${PIX_BTN_FAZER_PIX_CNPJ}                            id=btn_fazer_pix_para_este_cnpj
${PIX_BTN_FAZER_PIX_CPF}                             id=btn_fazer_pix_para_este_cpf
${PIX_BTN_FAZER_PIX_NUMERO}                          id=btn_fazer_pix_para_este_celular
${PIX_BTN_FAZER_PIX_CHAVE_ALEATORIA}                 id=btn_fazer_pix_para_esta_chave_aleatória
${PIX_BTN_VALOR_PIX}                                 id=tf_text_field
${PIX_BTN_CONTINUAR_REVISAO}                         xpath=//*[@name="Escolher forma de pagamento" or @name="Continuar para revisão"]
${PIX_BTN_ENVIAR_REVISAO}                            xpath=//*[contains(@name,"Enviar")][@visible="true"]
${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}                xpath=//XCUIElementTypeStaticText[contains(@name,"Pix foi realizada") and contains(@name,"sucesso!")]
${PIX_BTN_DESCRICAO}                                 id=Digite aqui sua mensagem (opcional)
${PIX_TOGGLE_OFF}                                    xpath=//XCUIElementTypeSwitch[@value="0"]
${PIX_TOGGLE_ON}                                     xpath=//XCUIElementTypeSwitch[@value="1"]
${PIX_CAMPO_DIGITE_SENHA}                            id=//XCUIElementTypeScrollView/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[1]
${PIX_MSG_AGENDADO_SUCESSO}                          id=Seu Pix foi agendado com sucesso!
${PIX_BTN_IR_PIX}                                    id=Ir para Pix
${PIX_BTN_MINHA_CONTA_CONCLUSAO}                     id=Minha Conta
${PIX_BTN_EXTRATO_FUTURO}                            id=Futuro
${PIX_BTN_CANCELAR_AGENDAMENTO}                      id=btn_cancelar_o_agendamento
${PIX_BTN_CADASTRAR_CONTATO}                         xpath=//XCUIElementTypeButton[@name="btn_"]
${PIX_BTN_CONTATO_AGENCIA_CONTA}                     id=btn_agência_e_conta
${PIX_BTN_CONTATO_CHAVE_PIX}                         id=btn_chave_pix
${PIX_BTN_LABEL_BANCO_BMG}                           id=btn_bco_bmg_s.a.
${PIX_BTN_LABEL_VALOR}                               id=btn_valor
${PIX_BTN_LABEL_DESCRICAO}                           id=btn_descrição
${PIX_BTN_BANCO_SANTANDER}                           id=33 - BANCO SANTANDER (BRASIL) S.A.
${PIX_BTN_BANCO_BMG}                                 id=318 - Banco BMG S.A.
${PIX_BTN_CANCELAR_AGENDAMENTO_POPUP}                xpath=//XCUIElementTypeButton[@name="btn_cancelar_o_agendamento"][@visible="true"]
${PIX_BTN_EXTRATO_FUTURO_LABEL1}                     xpath=(//XCUIElementTypeButton[@name="btn_item"])[1]
${PIX_BTN_MEUS_CONTATOS}                             xpath=//XCUIElementTypeButton[contains(@name,"contatos_pix")]
${PIX_BTN_RECEBER_PIX}                               xpath=//XCUIElementTypeButton[contains(@name,"btn_receber_pix")][@visible="true"]
${PIX_BTN_PAGAR_QRCODE}                              xpath=//XCUIElementTypeButton[contains(@name,"qr_code")][@visible="true"]
${PIX_BTN_SAQUE_TROCO}                               xpath=//XCUIElementTypeButton[contains(@name,"btn_pix_saque_e")][@visible="true"]
${PIX_BTN_COPIA_COLA}                                xpath=//XCUIElementTypeButton[contains(@name,"btn_pix_copia")][@visible="true"]
${PIX_BTN_MEUS_LIMITES}                              xpath=//XCUIElementTypeButton[contains(@name,"limites_pix") or contains(@name,"meus_limites")]
${PIX_CAMPO_ESCOLHER_BANCO}                          xpath=//XCUIElementTypeTextField[@value="Pesquise instituição"]
${PIX_CAMPO_TIPO_CONTA}                              id=tipoConta
${PIX_BTN_CONTA_CORRENTE}                            id=Conta corrente
${PIX_BTN_CADASTRAR_CHAVE}                           xpath=//XCUIElementTypeButton[contains(@name,"btn_cadastrar")]
${PIX_CAMPO_AGENCIA}                                 xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[1]
${PIX_CAMPO_CONTA}                                   xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[2]
${PIX_CAMPO_DIGITO}                                  xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[3]
${PIX_CAMPO_NOME}                                    xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[5]
${PIX_CAMPO_CPF}                                     xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[6]
${PIX_BTN_COMPROVANTE_TELA_SUCESSO}                  id=Ver comprovante
${PIX_SELECT_BANCO_BMG}                              xpath=//XCUIElementTypeStaticText[@name="318 - Banco BMG S.A."]
${PIX_INPUT_BANCO_CPF_CNPJ}                          xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[6]
${PIX_BTN_CONTATO_CADASTRADO1}                       id=btn_thales_pavao
${PIX_BTN_CONTATO_THALEZHML}                         id=btn_thalez_hml
${PIX_BTN_AGENCIA_CONTATO}                           xpath=//XCUIElementTypeStaticText[contains(@name,"Agência")]
${PIX_BTN_VER_MEU_EXTRATO}                           xpath=//XCUIElementTypeButton[contains(@name,"btn_extrato")]
${PIX_TXT_PIX_CHAVE_EXTRATO}                         xpath=(//XCUIElementTypeStaticText[@name="Pagamento Pix via chave"])[1]
${PIX_BTN_FORMA_PAGAMENTO}                           xpath=//*[@name="Escolher forma de pagamento" or @name="Continuar para revisão"]
${PIX_BTN_AJUDA_VALOR_PIX}                           id=Ajuda
${PIX_BTN_PROXIMO_TELA_AJUDA}                        id=roundedArrowRightOrange
${PIX_BTN_VALOR_20}                                  id=btn_r$_20
${PIX_BTN_VALOR_40}                                  id=btn_r$_40
${PIX_BTN_VALOR_50}                                  id=btn_r$_50
${PIX_BTN_VALOR_100}                                 id=btn_r$_100
${PIX_BTN_VALOR_150}                                 id=btn_r$_150
${PIX_BTN_VALOR_200}                                 id=btn_r$_200
${PIX_BTN_OUTRO_VALOR}                               id=btn_outro_valor
${PIX_BTN_SALDO_CONTA}                               xpath=//XCUIElementTypeStaticText[contains(@name,'Saldo da conta')]
${PIX_BTN_TELA_COPIA_COLA}                           id=btn_pix_copia_e_cola
${PIX_CAMPO_COPIA_COLA}                              id=tf_text_view
${PIX_BTN_CONTINUAR}                                 id=btn_continuar
${PIX_BTN_CONTINUAR_PARA_VALOR}                      id=btn_continuar_para_valor
${PIX_BTN_LER_NOVAMENTE}                             id=btn_ler_novamente
${PIX_CONTATO_CARLOS}                                xpath=//XCUIElementTypeButton[contains(@name,'carlos')]
${PIX_CONTATO_LEONARDO}                              xpath=//XCUIElementTypeButton[contains(@name,'leonardo')]
${PIX_BTN_QRCODE_ENVIAR_PIX}                         xpath=//XCUIElementTypeApplication[@name="QA"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeButton
${PIX_CAMERA_QRCODE}                                 id=imgMascaraQrCode
${PIX_BTN_EXCLUIR_CHAVE_CONTATO}                     id=icon 7lixeira
${PIX_BTN_EDITAR_CONTATO}                            id=img_filtro
${PIX_BTN_ESCONDER_SALDO}                            xpath=//XCUIElementTypeApplication[@name="QA"]/XCUIElementTypeWindow[1]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[2]/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther/XCUIElementTypeOther[3]/XCUIElementTypeButton
${PIX_BTN_VER_MINHAS_CHAVES}                         id=btn_ver_minhas_chaves
${PIX_BTN_CADASTRAR_NOVA_CHAVE}                      id=btn_cadastrar_nova_chave
${PIX_BTN_CADASTRAR_NOVA_CHAVE_PIX}                  id=Cadastrar nova chave Pix
${PIX_BTN_LABEL_MINHAS_CHAVES}                       xpath=//XCUIElementTypeButton[contains(@name,"btn_chave")]
${PIX_BTN_CHAVE_INFORMACOES_CONTATO}                 xpath=//XCUIElementTypeStaticText[contains(@name,"Chave")]
${PIX_MODAL_TIPO_DE_CHAVE}                           id=Tipo de chave
${PIX_BTN_CADASTRAR_CHAVE_EMAIL}                     id=btn_e-mail
${PIX_BTN_CADASTRAR_CHAVE_CPF}                       id=btn_cpf
${PIX_BTN_CADASTRAR_CHAVE_CNPJ}                      id=btn_cnpj
${PIX_BTN_CADASTRAR_CHAVE_ALEATORIA}                 id=btn_chave_aleatória
${PIX_BTN_CADASTRAR_CHAVE_CELULAR}                   id=btn_número_de_celular
${PIX_BTN_CONTINUAR_PARA_REVISAO}                    id=btn_continuar_para_revisão
${PIX_BTN_CONFIRMAR_CADASTRO}                        id=btn_confirmar_cadastro
${PIX_BTN_AJUDA_PULAR}                               id=Pular
${PIX_BTN_APAGAR_CHAVE_CONTATO}                      id=btn_ok,_apagar_chave_e_contato_pix
${PIX_BTN_APAGAR_CHAVE_PIX}                          id=btn_ok,_apagar_chave_pix
${PIX_TITULO_TELA_REVISAO}                           id=Revisão
${PIX_BTN_CONFIRMAR_CADASTRAR}                       id=btn_confirmar_e_cadastrar
${PIX_BTN_PAGAR_COM_PIX}                             id=btn_pagar_com_pix
${PIX_TXT_CHAVE_SELECIONADA_REVISAO}                 id=Chave selecionada
${PIX_BTN_CHAVE_CONTATO}                             xpath=//XCUIElementTypeStaticText[contains(@name,'Chave')]
${PIX_TXT_CHAVE_CRIADA}                              id=Solicitação de chave Pix enviada com sucesso!
${PIX_BTN_FECHAR_PESQUISA_SATISFACAO}                xpath=//*[contains(@value,"Fechar") or contains(@value,"fechar")]
${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}                  id=white fat close
${PIX_BTN_CHAVE_ALEATORIA_ATIVA}                     id=btn_chave_aleatória_-_ativa
${PIX_BTN_CHAVE_CELULAR_ATIVA}                       xpath=(//XCUIElementTypeButton[@name="btn_número_de_celular_-_ativa"])[1]
${PIX_BTN_CHAVE_EMAIL_ATIVA}                         xpath=(//XCUIElementTypeButton[@name="btn_e-mail_-_ativa"])[1]
${PIX_BTN_EXCLUIR_CHAVE}                             id=Excluir chave
${PIX_BTN_EXCLUIR_CONTATO}                           id=EXCLUIR
${PIX_BTN_OK_EXCLUIR_CONTATO}                        id=btn_ok,_excluir_contato
${PIX_BTN_SIM_QUERO_EXCLUIR}                         id=btn_sim,_quero_excluir
${PIX_BTN_OK_ENTENDI}                                id=btn_ok,_entendi
${PIX_BTN_OK_CONTINUAR}                              id=btn_ok,_continuar
${PIX_BTN_ESSA_E_CHAVE_CPF}                          id=Essa chave é um CPF
${PIX_BTN_ESSA_E_CHAVE_CELULAR}                      id=Essa chave é um celular
${PIX_BTN_SIM_ESTAO_CORRETAS}                        id=btn_sim,_estão_corretas
${PIX_BTN_EDITAR_CHAVE}                              id=Editar
${PIX_TXT_SEUS_CONTATOS}                             id=Selecionar contato
${PIX_BTN_COMPARTILHAR_COMPROVANTE}                  id=Compartilhar comprovante
${PIX_BTN_VER_COMPROVANTE_PIX}                       id=Ver comprovante Pix
${PIX_BTN_EDITAR_CONTATO}                            id=img_filtro
${PIX_BTN_CONTATO_MARIA}                             id=btn_maria_silva_souza
${PIX_TXT_CHAVE_COM_MASCARA_MARIA}                   xpath=//XCUIElementTypeStaticText[@name="Chave: ***.147.242-**"]
${PIX_TXT_CHAVE_COM_MASCARA_MARIA_EXCLUIR}           xpath=//XCUIElementTypeStaticText[@name="Chave: ***.147.242-**"]//preceding-sibling::XCUIElementTypeButton[@name="icon 7lixeira"]
${PIX_TXT_BANCO_CONTATO}                             xpath=//XCUIElementTypeStaticText[@name="BCO BMG S.A."]
${PIX_POPUP_ERRO}                                    xpath=//*[contains(@name,"Ocorreu um erro")]
${ESTORNO_PIX_NAO_ENVIADO}                           xpath=(//XCUIElementTypeStaticText[@name="Est Envio Pix Bmg"])[1]
${PIX_BTN_SELECT_CONTATO}                            xpath=(//XCUIElementTypeButton[contains(@name,"btn_") and @label="-"])[2]
${PIX_BTN_ENVIAR_PIX_VISIBLE}                        id=btn_enviar_o_pix
${PIX_TXT_MINHAS_CHAVES}                             id=Minhas chaves
${PIX_BTN_FECHAR_CONCLUSAO_PIX}                      id=btn_icon
${PIX_TXT_HOJE_ULTIMA_TRANSACAO}                     xpath=//XCUIElementTypeStaticText[contains(@name,"Hoje")]
${PIX_TXT_ULTIMA_TRANSACAO}                          id=Última transação
${PIX_BTN_COPIAR_CODIGO}                             id=Copiar código
${PIX_BTN_QRCODE_DINAMICO}                           id=btn_qr_code_dinâmico
${PIX_BTN_CONTINUAR_PARA_PAGADOR}                    id=btn_continuar_para_pagador
${PIX_BTN_CONTINUAR_MINHAS_CHAVES}                   id=btn_continuar_para_minhas_chaves
${PIX_BTN_GERAR_QRCODE}                              id=btn_gerar_qr_code
${PIX_CAMPO_NOME_PAGADOR_QRCODE}                     id=tf_nome_do_pagador
${PIX_CAMPO_CPF_CNPJ_QRCODE}                         id=tf_cpf/cnpj
${PIX_BTN_QR_CODE_DINAMICO}                          id=btn_qr_code_dinâmico
${PIX_BTN_QR_CODE_ESTATICO}                          id=btn_qr_code_estático
${PIX_BTN_CONTINUAR_PARA_CHAVE}                      id=btn_continuar_para_chave
${PIX_TXT_QR_GERADO_COM_SUCESSO}                     id=QR code gerado com sucesso!  
${PIX_TXT_DATA_AGENDAMENTO}                          xpath=//XCUIElementTypeStaticText[@name="Data do agendamento"]//following-sibling::XCUIElementTypeStaticText
${PIX_BTN_CADASTRAR_CHAVE_PIX}                       id=btn_cadastrar_chave_pix
${PIX_BTN_DEIXAR_PARA_DEPOIS}                        id=Deixar pra depois
${PIX_TXT_CADASTRE_SUA_CHAVE}                        id=Cadastre sua chave Pix!
${PIX_BTN_EDITAR_CHAVE_PIX}                          xpath=(//XCUIElementTypeStaticText[@name="Editar"])[1]
${PIX_HOME_INFORMACOES_CHAVE_ALEATORIA}              xpath=//XCUIElementTypeStaticText[contains(@name,"Chave aleatória")]
${PIX_BTN_HOME_COMPARTILHAR_CHAVE}                   id=Compartilhar chave Pix
${PIX_BTN_CALENDARIO_AGENDAMENTO}                    id=btn_calendario_agendamento
${PIX_BTN_SELECIONAR_ESSA_DATA}                      id=btn_selecionar_esta_data
${PIX_BTN_LIMPAR_CAMPO_VALOR_PIX}                    id=grayClearfield
${PIX_BTN_VOLTAR}                                    xpath=//XCUIElementTypeImage[contains(@name,"back_arrow")]/following-sibling::XCUIElementTypeButton
${PIX_CAMPO_VALOR_PIX_SEM_VALOR}                     xpath=//XCUIElementTypeTextField[@value="R$"]
${PIX_VALOR_QRCODE_FIXO}                             xpath=//XCUIElementTypeStaticText[@name="R$ 2,00"]
${PIX_VALORES_MIN_MAX}                               xpath=//XCUIElementTypeStaticText[@name="(Mínimo R$ 0,01 - Máximo R$ 10.000,00)"]
${PIX_BTN_PULAR_NENHUMA_CHAVE}                       xpath=//XCUIElementTypeStaticText[@name="Pular"]
${PIX_BTN_ESSA_CHAVE_E_UM_CPF}                       id=btn_essa_chave_é_um_cpf
${PIX_NAO_FOI_POSSIVEL_CONTINUAR}                    xpath=//XCUIElementTypeStaticText[@name="Não foi possível continuar com a solicitação"]
${PIX_BTN_CHAVE_CPF_ATIVA}                           xpath=//XCUIElementTypeButton[@name="btn_cpf_-_ativa"]
${PIX_TXT_SENHA_INVALIDA}                            id=Senha inválida. Tente novamente.
${PIX_TXT_SALDO_CONTA_ZERO}                          id=R$ 0,00
${PIX_TXT_CAMPO_OBRIGATORIO}                         xpath=//XCUIElementTypeStaticText[@name="Campo obrigatório"]

*** Keywords ***
Acessar area Pix
    Clicar no botao    ${PIX_BTN_HOME}
    Pular Ir para Pix

Acessar cadastro de contato Pix
    Acessar area Pix
    Swipe para encontrar elemento por coordenadas    320    400    70    400    500    ${PIX_BTN_MEUS_CONTATOS}
    Clicar no botao                                  ${PIX_BTN_CADASTRAR_CONTATO}

Pular Ir para Pix
    FOR    ${INDEX}    IN RANGE    1    21
        Sleep    1s
        ${IR_PIX}=     Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_IR_PIX}
        ${ENVIAR}=     Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_ENVIAR_PIX_HOME_PIX}
        IF    '${IR_PIX}' == '${true}'
            Click Element     ${PIX_BTN_IR_PIX}
        ELSE IF    '${ENVIAR}' == '${true}'
            Exit For Loop
        ELSE IF    ${INDEX}>=20
            Fail    Elemento nao encontrado: ${PIX_BTN_ENVIAR_PIX_HOME_PIX}
        END
    END

Acessar Enviar Pix
    Clicar no botao    ${PIX_BTN_HOME}
    Pular Ir para Pix
    Clicar no botao    ${PIX_BTN_ENVIAR_PIX_HOME_PIX}

Inserir chave pix e continuar
    [Arguments]    ${chave_pix}
    Inserir texto            ${PIX_INPUT_DESTIN}        ${chave_pix}
    ${TIPO_CHAVE}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${PIX_BTN_ESSA_CHAVE_E_UM_CPF}    timeout=2s
    Run Keyword If    ${TIPO_CHAVE} == ${true}    Click Element    ${PIX_BTN_ESSA_CHAVE_E_UM_CPF}
    Swipe para validar elemento    50    50    50    1    500    ${PIX_BTN_FAZER_PIX_DEST}
    ${botao_ativado}=    Run Keyword And Return Status    Element Should Be Enabled    ${PIX_BTN_FAZER_PIX_DEST}
    IF    ${botao_ativado} == ${false}
        Clear Text    ${PIX_INPUT_DESTIN}
        Inserir texto            ${PIX_INPUT_DESTIN}        ${chave_pix}
    END
    Clicar no botao    ${PIX_BTN_FAZER_PIX_DEST}
    Clicar no botao    ${PIX_BTN_SIM_ESTAO_CORRETAS}

Inserir valor pix e continuar
    [Arguments]    ${valor_pix}
    Inserir texto            ${PIX_BTN_VALOR_PIX}       ${valor_pix}
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_CONTINUAR_REVISAO}

Inserir valor pix, agendar o pagamento e continuar
    [Arguments]    ${valor_pix}
    Inserir texto            ${PIX_BTN_VALOR_PIX}       ${valor_pix}
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_TOGGLE_OFF}
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_CONTINUAR_REVISAO}

Clicar em Enviar Pix na tela de revisao final
    Swipe para encontrar elemento    50    50    50    1    500    ${PIX_BTN_ENVIAR_PIX}

Validar mensagem de pix realizado com sucesso
    Verificar se elemento está visível com tempo de espera     ${PIX_TXT_VIEW_PIX_REALIZADO_SUCESSO}    60s

Validar mensagem de pix agendado com sucesso
    Verificar se elemento está visível com tempo de espera     ${PIX_MSG_AGENDADO_SUCESSO}    60s

Fazer pix com chave
    [Arguments]    ${chave_pix}    ${valor_pix}
    Acessar enviar pix
    Inserir chave pix e continuar    ${chave_pix}
    Inserir valor pix e continuar    ${valor_pix}
    Clicar em Enviar Pix na tela de revisao final
    Run Keyword And Ignore Error    Digitar a senha    @{caracteres_senha}
    Validar mensagem de pix realizado com sucesso

Preencher os dados bancários cadastro pix
    [Arguments]    ${banco}    ${banco_lista}    ${agencia}    ${conta}    ${digito}    ${nome}    ${cpf}
    Inserir texto      ${PIX_CAMPO_ESCOLHER_BANCO}    ${banco}
    Clicar no botao    ${banco_lista}
    Inserir texto      ${PIX_CAMPO_AGENCIA}    ${agencia}
    Inserir texto      ${PIX_CAMPO_CONTA}      ${conta}
    Inserir texto      ${PIX_CAMPO_DIGITO}     ${digito}
    Swipe Up
    Inserir texto      ${PIX_CAMPO_NOME}       ${nome}
    Inserir texto      ${PIX_CAMPO_CPF}        ${cpf}

Digitar código email errado
    Wait Until Page Contains    Código E-mail
    Repeat Keyword    6    Click Element    ${TOKEN_BTN_TECLA_1}

Digitar código sms errado
    Wait Until Page Contains    Código SMS
    Repeat Keyword    6    Click Element    ${TOKEN_BTN_TECLA_1}

Selecionar o contato Pix
    [Arguments]    ${nome_contato}
    ${contato}=    Set Variable    //XCUIElementTypeButton[contains(@name,'${nome_contato}')]
    Clicar no botao    ${contato}

Cadastrar chave do usuario
    [Arguments]    ${tipo_chave}
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE}
    Clicar no botao    ${tipo_chave}
    Clicar no botao    ${PIX_BTN_CONFIRMAR_CADASTRAR}
    Digitar a senha    @{caracteres_senha}
    Verificar se elemento está visível    ${PIX_TXT_CHAVE_CRIADA}

Cadastrar chave CPF
    [Arguments]    ${chave}
    Clicar no botao    ${PIX_BTN_CADASTRAR_NOVA_CHAVE_PIX}
    Clicar no botao    ${PIX_BTN_CONTATO_CHAVE_PIX}
    Inserir texto    ${PIX_INPUT_DESTIN}    ${chave}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE}
    Clicar no botao    ${PIX_BTN_OK_CONTINUAR}
    Wait Until Page Contains    ${pix.mensagem.chave_pix_cadastrada}

Cadastrar novo contato PIX
    [Arguments]    ${chave}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CONTATO}
    Clicar no botao    ${PIX_BTN_CONTATO_CHAVE_PIX}
    Inserir texto    ${PIX_INPUT_DESTIN}    ${chave}
    Clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE}
    Wait Until Page Contains    ${pix.mensagem.chave_pix_cadastrada}

Continuar para revisão PIX
    Swipe para validar elemento      50    50    50    1    500    ${PIX_BTN_FORMA_PAGAMENTO}
    Clicar no botão até ele não estar mais visível    ${PIX_BTN_FORMA_PAGAMENTO}

Inserir chave pix
    [Arguments]    ${chave_pix}
    Inserir texto            ${PIX_INPUT_DESTIN}        ${chave_pix}

Validar valor do campo "Valor PIX" da tela Valor do Pix    #Exemplo formato do valor: 20,00 - 560,00
    [Arguments]    ${valor}
    ${valor_campo}=    Set Variable       //XCUIElementTypeTextField[contains(@value,"R$\xA0${valor}")]
    Verificar se elemento está visível    ${valor_campo}

Fechar pesquisa de satisfacao
    FOR    ${INDEX}    IN RANGE    1    5
        Sleep    1s
        ${elemento}    Set Variable    ${PIX_BTN_FECHAR_PESQUISA_SATISFACAO}
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            Clicar no botao     ${elemento}
            Exit For Loop
        END
    END

Swipe calerendário agendamento
    [Arguments]    ${repetir}
    Repeat Keyword    ${repetir}    Do Swipe By Percent     80    35    20    35    500

Apagar chave apos criacao
    [Arguments]    ${chave_ativa}
    Swipe para encontrar elemento    50    20    50    80    500    ${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}
    Swipe para encontrar elemento    50    70    50    10    500    ${PIX_BTN_VER_MINHAS_CHAVES}
    Clicar no botao    ${chave_ativa}
    Clicar no botao    ${PIX_BTN_EXCLUIR_CHAVE}
    Clicar no botao    ${PIX_BTN_SIM_QUERO_EXCLUIR}
    Digitar a senha    @{caracteres_senha}
    Wait Until Page Contains    ${pix.mensagem.chave_pix_excluida}

Pular tela "Nenhuma chave Pix cadastrada"
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    1s
        ${PULAR}=      Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_PULAR_NENHUMA_CHAVE}
        ${CHAVES}=     Run Keyword And Return Status    Element Should Be Visible    ${PIX_TXT_MINHAS_CHAVES}
        IF    '${PULAR}' == '${true}'
            Click Element     ${PIX_BTN_PULAR_NENHUMA_CHAVE}
        ELSE IF    '${CHAVES}' == '${true}'
            Exit For Loop
        ELSE IF    ${INDEX}>=15
            Fail    Elemento nao encontrado: ${PIX_TXT_MINHAS_CHAVES}
        END
    END

Cadastrar chave pix utilizando token via base de dados
    [Arguments]    ${chave_pix}
    Verificar se elemento está visível    ${CAD_ELEM_TOKEN1}
    ${token_valido}=    Execute Query    ${Chave_Pix}
    ${token_string}=    Set Variable    ${token_valido[0]}
    ${token_final}=    Remove String    ${token_string}    [    (    '    ,    )    ]
    ${digito_1}=    Set Variable    ${token_final}[0]
    ${digito_2}=    Set Variable    ${token_final}[1]
    ${digito_3}=    Set Variable    ${token_final}[2]
    ${digito_4}=    Set Variable    ${token_final}[3]
    ${digito_5}=    Set Variable    ${token_final}[4]
    ${digito_6}=    Set Variable    ${token_final}[5]
    Input Text    ${CAD_ELEM_TOKEN1}    ${digito_1}
    Input Text    ${CAD_ELEM_TOKEN2}    ${digito_2}
    Input Text    ${CAD_ELEM_TOKEN3}    ${digito_3}
    Input Text    ${CAD_ELEM_TOKEN4}    ${digito_4}
    Input Text    ${CAD_ELEM_TOKEN5}    ${digito_5}
    Input Text    ${CAD_ELEM_TOKEN6}    ${digito_6}
