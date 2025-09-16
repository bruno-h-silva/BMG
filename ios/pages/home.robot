*** Settings ***
Resource    ../resources/base.robot
                    
*** Variables ***                    
${HOME_BTN_MENU}                                         id=Ícone de menu
${HOME_BTN_ACESSO_RAPIDO}                                id=Acesso Rápido
${HOME_BTN_FACA_UM_PIX}                                  id=Faça um Pix
${HOME_BTN_VER_EXTRATO}                                  xpath=//XCUIElementTypeStaticText[@name="ver extrato"][@visible="true"]
${HOME_BTN_VER_EXTRATO_LATERAL}                          id=Ver extrato
${HOME_BTN_OPEN_FINANCE}                                 id=Open Finance
${HOME_BTN_TRAZER_DINHEIRO}                              id=Trazer Dinheiro
${HOME_BTN_ABRA_SUA_CONTA_BMG_EMP}                       id=Abra sua conta Bmg Empresas
${HOME_BTN_É_PARA_MIM}                                   id=É pra mim
${HOME_BTN_MINHA_CONTA}                                  id=Minha Conta
${HOME_TEXTVIEW_VOLTAR}                                  id=Voltar
${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}                     xpath=//XCUIElementTypeStaticText[contains(@name,"Cartão de Crédito consignado")]
${HOME_BTN_EMPRESTIMO}                                   xpath=//XCUIElementTypeStaticText[contains(@name,"Empréstimos")]
${HOME_BTN_POUPA_PARA_MIM}                               id=Poupa pra Mim
${HOME_BTN_MEU_CASHBACK}                                 id=Meu Cashback
${HOME_TXT_CASHBACK_A_RECEBER}                                 id=Cashback a receber
${HOME_BTN_PLANO_BENEFICIOS}                             id=Planos de benefícios
${HOME_BTN_LOJA_VIRTUAL}                                 id=Loja Virtual Bmg
${HOME_BTN_BMG_CHIP}                                     id=Bmg Chip
${HOME_BTN_RECOMPENSA}                                   id=Bmg Recompensa
${HOME_BTN_MINHA_CONFIG}                                 id=Minhas configurações
${HOME_BTN_CONFIGURAR_NOTIFICACOES}                      id=Configurar notificações
${HOME_BTN_ENCERRAMENTO_CONTA}                           id=Encerramento da Conta
${HOME_TXT_MINHAS_INFORMACOES}                           xpath=//XCUIElementTypeStaticText[@name="Minhas informações"]
${HOME_TXT_MSG_TRANSACIONAIS}                            id=Mensagens Transacionais
${HOME_TEXT_TITULO_LIMITES_PIX}                          id=Meus limites Pix
${HOME_BTN_AJUDA}                                        id=Ajuda
${HOME_BTN_SEGURANCA}                                    id=Segurança
${HOME_BTN_FALE_COM_BMG}                                 id=Fale com o Bmg
${HOME_BTN_INFORMES}                                     id=Informes
${HOME_BTN_AVALIE_NOSSO_APP}                             id=Avalie nosso app
${HOME_BTN_SAIR_DO_APP}                                  id=Sair do aplicativo
${HOME_TEXTVIEW_RECARGA_CELULAR}                         id=Recarga de Celular
${HOME_TEXTVIEW_RECARREGAR_CELULAR}                      id=Recarregar celular
${HOME_TEXTVIEW_PIX}                                     id=Pix
${HOME_TEXTVIEW_EXTRATO}                                 id=Extrato
${HOME_TEXTVIEW_PAGAR_CONTA}                             id=Pagar
${HOME_BTN_BOLETOS_DDA}                                  id=Boletos DDA
${HOME_BTN_PAGAR_CONTA}                                  id=Pagar conta
${HOME_BTN_DIVIDIR_CONTA}                                id=Dividir conta
${HOME_TEXTVIEW_TRANSFERENCIA}                           id=Transferências
${HOME_TEXTVIEW_TRANSFERIR_DINHEIRO}                     id=Transferir dinheiro
${HOME_TEXTVIEW_DEBITO_AUTOMATICO}                       id=Débito Automático
${HOME_TEXTVIEW_SACAR_DINHEIRO}                          id=Sacar dinheiro
${HOME_TEXTVIEW_VER_COMPROVANTES}                        id=Ver comprovantes
${HOME_TEXTVIEW_CODIGO_TOKEN}                            id=Código Token
${HOME_TEXTVIEW_GALO_NA_VEIA}                            id=Galo na Veia (Sócio-torcedor)
${HOME_TEXTVIEW_MEUS_SEGUROS}                            id=Meus Seguros
${HOME_TEXTVIEW_FIEL_TORCEDOR}                           id=Fiel Torcedor
${HOME_TEXTVIEW_SAQUE_PELO_APP}                          id=Saque pelo APP
${HOME_TEXTVIEW_COMPROVANTES}                            id=Comprovantes e documentos
${HOME_TEXTVIEW_MELHORE_ANALISE}                         id=Melhore sua análise de crédito
${HOME_TEXTVIEW_ABERTURA_CONTA_PJ}                       id=Abertura de conta
${HOME_TEXTVIEW_CARTAO}                                  xpath=//*[contains(@id,'Bmg Card') or starts-with(@name,"Cartão Consignado")]
${HOME_BTN_ALTERAR_DADOS_PESSOAIS}                       id=Alterar dados pessoais
${HOME_TEXTVIEW_NOME_USUARIO}                            id=${prefixo_${ENV}}/nome_usuario_text_view
${HOME_TEXTVIEW_ENDERECO_USUARIO}                        id=${prefixo_${ENV}}/textViewAddressCustomerProfile
${HOME_TEXTVIEW_EMAIL_USUARIO}                           id=${prefixo_${ENV}}/email_value_textview
${HOME_TEXTVIEW_TELEFONE_USUARIO}                        id=${prefixo_${ENV}}/telefone_value_text_view
${HOME_TEXTVIEW_WPP_USUARIO}                             id=${prefixo_${ENV}}/wpp_value_text_view
${HOME_BTN_ALTERAR_EMAIL}                                id=${prefixo_${ENV}}/alterar_dados_email
${HOME_INPUT_ALTERAR_EMAIL}                              id=${prefixo_${ENV}}/email_text_input_edit_text
${HOME_INPUT_CONFIRMAR_EMAIL}                            id=${prefixo_${ENV}}/confirmar_email_text_input_edit_text
${HOME_BTN_SALVAR_ALTERACOES}                            id=${prefixo_${ENV}}/salvar_alteracoes_button
${HOME_TEXTVIEW_ALTERAR_TELEFONE}                        id=${prefixo_${ENV}}/alterar_dados_telefone
${HOME_INPUT_ALTERAR_TELEFONE}                           id=${prefixo_${ENV}}/telefone_text_input_edit_text
${HOME_INPUT_CONFIRMAR_TELEFONE}                         id=${prefixo_${ENV}}/confirmar_telefone_text_input_edit_text
${HOME_TEXTVIEW_ALTERAR_ENDERECO}                        id=${prefixo_${ENV}}/alterar_dados_endereco
${HOME_INPUT_CEP}                                        id=${prefixo_${ENV}}/cep_text_input_text
${HOME_INPUT_NUMERO_ENDERECO}                            id=${prefixo_${ENV}}/numero_text_input_edit_text
${HOME_BTN_CADASTRAR_ALTERAR_WHATSAPP}                   id=${prefixo_${ENV}}/alterar_dados_wpp
${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}            id=${prefixo_${ENV}}/celular_value_edittext
${HOME_BTN_CADASTRAR_WHATSAPP}                           id=${prefixo_${ENV}}/cadastrar_wpp_button
${HOME_BTN_OK_ACEITO}                                    id=${prefixo_${ENV}}/aceito_button
${HOME_BTN_CONTINUAR}                                    id=${prefixo_${ENV}}/continuar_button
${HOME_MODAL_WHATSAPP_SUCESSO}                           id=${prefixo_${ENV}}/title_text_view
${HOME_BTN_CONFIGURACOES_CONTA}                          id=Configurações da Conta
${HOME_BTN_DUVIDAS_FREQUENTES}                           id=Dúvidas frequentes
${HOME_TEXTVIEW_PLANO_BENEFICIOS}                        id=${prefixo_${ENV}}/benefitPlansTextView
${HOME_TEXTVIEW_LOJA_VIRTUAL}                            id=${prefixo_${ENV}}/textViewWalkthroughTitle
${HOME_TEXTVIEW_BMG_CHIP}                                id=//android.view.ViewBMG Chip
${HOME_TEXTVIEW_SEGURANCA}                               id=Segurança
${HOME_BTN_DICAS_DE_SEGURANCA}	                         id=Dicas de Segurança
${HOME_TEXT_CONFIG_BIOMETRIA}                            id=Configurar biometria
${HOME_TEXT_IMPOSTO_DE_RENDA}                            id=Imposto de Renda
${HOME_BTN_EXTRATO_CONSOLIDADO}                          xpath=//*[contains(@id,'Extratos consolidados') or contains(@value,'Extratos consolidados')]
${HOME_TEXT_TITULO_EXTRATO_CONSOLIDADO}                  id=Extrato Consolidado
${HOME_TEXT_VIEW_IMPOSTO_RENDA}	                         id=Imposto de Renda
${HOME_TEXTVIEW_MINHA_CONTA}                             id=//android.view.ViewMinha Conta
${HOME_BTN_CONF_BIOMETRIA}                               id=Configurar biometria
${HOME_BTN_CONF_LIMITES}                                 id=Configurações de limites
${HOME_BTN_CONF_LIMITES_PIX}                             id=Meus limites de Pix
${HOME_BTN_CONF_REVISAR_MEUS_DADOS}                      id=Revisar meus dados
${HOME_IMG_REVISAR_MEUS_DADOS}                           id=${prefixo_${ENV}}/imageView2
${HOME_TEXTVIEW_EMPRESTIMO}                              id=Empréstimos
${HOME_BTN_FALE_COM_BMG}                                 id=Fale com o Bmg
${HOME_BTN_FALE_DUDA}                                    id=Fale com a Duda
${HOME_BTN_VIA_WHATSAPP}                                 id=Via Whatsapp
${HOME_BTN_POR_TELEFONE}                                 id=Por telefone
${HOME_BTN_INFORMES}                                     id=Informes
${HOME_BTN_FALE_COM_BMG}                                 id=Fale com o Bmg
${HOME_BTN_FALE_DUDA}                                    id=Fale com a Duda
${HOME_BTN_VIA_WHATSAPP}                                 id=Via Whatsapp
${HOME_BTN_POR_TELEFONE}                                 id=Por telefone
${HOME_TEXTVIEW_WHATSAPP}                                xpath=//XCUIElementTypeStaticText[@name="Atendimento via WhatsApp"]
${HOME_TEXTVIEW_CENTRAL_RELACIONAMENTO}                  id=Central de Relacionamento BMG
${HOME_BTN_ADERIR}                                       id=Aderir
${HOME_BTN_TOKEN_VAMOS_COMECAR}                          xpath=//XCUIElementTypeButton[@name="btn_vamos_começar!"]
${HOME_BTN_TOKEN_ENVIAR_CODIGO}                          xpath=//XCUIElementTypeButton[@name="btn_enviar_código"]
${HOME_BTN_TOKEN_ATIVAR_TOKEN}                           xpath=//XCUIElementTypeButton[@name="btn_ativar_token"]
${HOME_BTN_TOKEN_IR_MINHA_CONTA}                         xpath=//XCUIElementTypeButton[@name="btn_ir_para_minha_conta"]
${HOME_BTN_IR_PARA_PIX}                                  xpath=//XCUIElementTypeButton[@name="btn_ir_para_pix"]
${HOME_BTN_ATUALIZACAO_CADASTRAL}                        id=Atualização cadastral
${HOME_TXT_DADOS_PESSOAIS}                               id=Dados pessoais
${HOME_BTN_ENCERRAMENTO_CONTA}                           id=Encerramento da Conta
${HOME_TELA_CANCELAMENTO_CONTA}                          id=Cancelamento de conta
${HOME_BTN_COMPARTILHAR_CONTA}                           id=Compartilhar
${HOME_TXT_TELA_COMPARTILHAMENTO}                        xpath=(//XCUIElementTypeStaticText[contains(@name,"Aqui estão minhas informações da conta")])[1]
${HOME_CASHBACK_BTN_REGULAMENTOS}                        id=Regulamentos
${HOME_CASHBACK_BTN_REGULAMENTO_PDF}                     id=btn_meu_cashback
${HOME_CASHBACK_PDF_REGULAMENTO}                         xpath=//XCUIElementTypeButton[@name="Regulamento, Menu de Ações"]
${HOME_CASHBACK_TXT_A_RECEBER}                           xpath=//XCUIElementTypeStaticText[@name="Cashback a receber"]//following-sibling::XCUIElementTypeStaticText[contains(@name,"R$")][1]

*** Keywords ***
Validar token sms
    clicar no botao    ${HOME_BTN_TOKEN_VAMOS_COMECAR}
    clicar no botao    ${HOME_BTN_TOKEN_ENVIAR_CODIGO}
    Inserir token SMS
    clicar no botao    ${HOME_BTN_TOKEN_ATIVAR_TOKEN}
    Clicar no botao    ${HOME_BTN_TOKEN_IR_MINHA_CONTA}
    
Validar fluxo cadastrar/alterar whatsapp
    [Arguments]            ${telefone}
    Verificar se elemento está visível    ${HOME_BTN_CADASTRAR_ALTERAR_WHATSAPP}
    ${valor_btn_cadastrar_alterar}=     Get Text    ${HOME_BTN_CADASTRAR_ALTERAR_WHATSAPP}
    Clicar no botao    ${HOME_BTN_CADASTRAR_ALTERAR_WHATSAPP}
    IF  '${valor_btn_cadastrar_alterar}' == 'ALTERAR'
        Wait Until Element Is Visible     ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}    10s
        Clear Text    ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}
        Inserir texto    ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}    ${telefone}
        Clicar no botao    ${HOME_BTN_CONTINUAR} 
        Verificar se elemento está visível      ${HOME_MODAL_WHATSAPP_SUCESSO}                   
    ELSE
        Wait Until Element Is Visible    ${HOME_BTN_CADASTRAR_WHATSAPP}        10s
        Clicar no botao    ${HOME_BTN_CADASTRAR_WHATSAPP}
        Clicar no botao    ${HOME_BTN_OK_ACEITO}
        Inserir texto      ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}    ${telefone} 
        Clicar no botao    ${HOME_BTN_CONTINUAR} 
        Verificar se elemento está visível      ${HOME_MODAL_WHATSAPP_SUCESSO}
    END
Adicionar senha Token
    Verificar se elemento está visível        senha_edit_text    
    Input Text                                senha_edit_text        ${pix.senha}

Pular walkthrough e validar o elemento
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    31
        Sleep    1s
        ${proximo}=     Run Keyword And Return Status    Element Should Be Visible    ${PIX_BTN_PROXIMO_TELA_AJUDA}
        ${pular}=       Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_PULAR_DUDA}
        ${validar}=     Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${pular}' == '${true}'
            Click Element     ${HOME_BTN_PULAR_DUDA}
        ELSE IF    '${proximo}' == '${true}'
            Click Element     ${PIX_BTN_PROXIMO_TELA_AJUDA}
        ELSE IF    '${validar}' == '${true}'
            Exit For Loop
        ELSE IF    ${INDEX}>=10
            Fail    Elemento Não encontrado.
        END
    END