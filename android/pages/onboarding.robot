*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
# Variáveis de caminho QA.yaml - onboarding
${mensagem}    ${onboarding.mensagem}
${preencher_cadastro}    ${onboarding.preencher_cadastro}

# Elementos do Onboarding
${TXT_ESTADO_QUE_NASCEU}                     xpath=//android.widget.TextView[contains(@text, "E em qual estado você nasceu?")] 
${ONBOARDING_TXT_DADOS_PESSOAIS}             id=${prefixo_${ENV}}/cabecalho_text_view
${ONBOARDING_BTN_EDITAR_NOME}                xpath=(//android.widget.ImageButton[@content-desc="Editar"])[1]
${ONBOARDING_BTN_EDITAR_NOME_MAE}            xpath=(//android.widget.ImageButton[@content-desc="Editar"])[2]
${ONBOARDING_BTN_EDITAR_CNH}                 xpath=(//android.widget.ImageButton[@content-desc="Editar"])[3]
${ONBOARDING_BTN_EDITAR_DATA_NASC}           xpath=(//android.widget.ImageButton[@content-desc="Editar"])[4]
${HOME_BTN_ABRA_SUA_CONTA}                   id=${prefixo_${ENV}}/button_fragment_logar_abra_sua_conta
${ONBOARDING_BTN_E-MAIL}                     xpath=//android.widget.TextView[@text='E-mail']
${CAD_INPUT_EMAIL}                           id=${prefixo_${ENV}}/clearableEditTextCreateAccountEmail
${CAD_INPUT_EMAIL_CONFIRMACAO}               id=${prefixo_${ENV}}/clearableEditTextCreateAccountEmailValidation
${CAD_BTN_EMAIL_CONTINUAR}                   id=${prefixo_${ENV}}/buttonContinue
${CAD_BTN_CONTINUAR}                         id=${prefixo_${ENV}}/buttonLoginEmailTokenContinue 
${CAD_TEXT_FONE}                             id=${prefixo_${ENV}}/textViewLoginCelularFragmentBodyText
${ONBOARDING_BTN_?}                          id=${prefixo_${ENV}}/info_image_button
${ONBOARDING_BTN_ENTENDI}                    id=${prefixo_${ENV}}/entendi_button
${ONBOARDING_TXT_PQ_INF_DADOS}               id=${prefixo_${ENV}}/titulo_text_view
${ONBOARDING_TXT_CEP_NÃO_ENCONTRADO}         xpath=//*[contains(@text, "Seu cep não foi encontrado")]
${ONBOARDING_TXT_PENDENDICIAS}               xpath=//*[contains(@text, "O documento de identificação está fora da validade")] 
${ONBOARDING_BTN_BANCO_CENTRAL}              id=${prefixo_${ENV}}/button
${ONBOARDING_BTN_FECHAR_PQ_INF_DADOS}        id=${prefixo_${ENV}}/btn_fechar_modal
${URL_BANCO_CENTRAL_BRASIL}                  id=com.android.chrome:id/url_bar
${ONBOARDING_BTN_SELECIONAR_CHROME}          id=android:id/text1
${ONBOARDING_BTN_SEMPRE_USAR_CHROME}         id=android:id/button_always
${ONBOARDING_TXT_DICAS_SEGURANCA}            Tenho dicas para você criar uma senha segura
${ONBOARDING_BTN_REENVIAR_TOKEN}             id=${prefixo_${ENV}}/buttonLoginEmailTokenResendToken
${ONBOARDING_BTN_OK_TOKEN}                   id=${prefixo_${ENV}}/botao
${ONBOARDING_BTN_ALTERAR_EMAIL}              id=${prefixo_${ENV}}/buttonLoginEmailTokenChangeEmail
${ONBOARDING_BTN_ALTERAR_CELULAR}            id=${prefixo_${ENV}}/buttonLoginPhoneTokenChangePhone
${ONBOARDING_TXT_INVALIDO}                   id=${prefixo_${ENV}}/conteudo
${ONBOARDING_INPUT_CELULAR}                  id=${prefixo_${ENV}}/celular_value_edittext
${ONBOARDING_CHECKBOX_POLITICA_PRIV}         id=${prefixo_${ENV}}/check_politica_privacidade_check
${ONBOARDING_BTN_ABRIR_POLITICA_PRIV}        id=${prefixo_${ENV}}/text_legal
${ONBOARDING_BTN_CONTINUAR_CELULAR}          id=${prefixo_${ENV}}/continuar_button
${ONBOARDING_TXT_SEGURANCA}                  id=${prefixo_${ENV}}/textViewLoginValidationOptionsTitle
${ONBOARDING_TITULO_DUDA}                    id=${prefixo_${ENV}}/action_bar_title_text
${ONBOARDING_BTN_CONT_TOKEN_CELULAR}         id=${prefixo_${ENV}}/buttonLoginPhoneTokenContinue
${ONBOARDING_BTN_CONTINUAR_PRIVACID}         id=${prefixo_${ENV}}/btn_continuar
${ONBOARDING_TXT_TITULO}                     id=${prefixo_${ENV}}/titulo
${ONBOARDING_BTN_CONFIRMAR_BUTTON}           id=${prefixo_${ENV}}/confirmar_button
${ONBOARDING_BTN_CONFIRMAR_SELECT_BOX}       id=${prefixo_${ENV}}/confirmar
${ONBOARDING_TXT_SUBTITULO}                  id=${prefixo_${ENV}}/subtitulo
${ONBOARDING_BTN_FECHAR}                     id=${prefixo_${ENV}}/fechar
${ONBOARDING_TXT_FALA_P_MIM}                 xpath=(//android.widget.TextView[@resource-id="${prefixo_${ENV}}/texto"])[2]
${ONBOARDING_INPUT_DUDA}                     id=${prefixo_${ENV}}/input
${ONBOARDING_BTN_ENVIAR}                     id=${prefixo_${ENV}}/action_image_view
${ONBOARDING_BTN_OK_ESTOU_PRONTO}            id=${prefixo_${ENV}}/btn_quick_reply
${ONBOARDING_BTN_COMECAR}                    id=${prefixo_${ENV}}/btn_aceito_termos
${ONBOARDING_TXT_MODAL_DICAS}                id=${prefixo_${ENV}}/text_titulo
${ONBOARDING_BTN_ACESSAR_CONTA}              id=${prefixo_${ENV}}/btnAcessar
${ONBOARDING_BTN_VOLTAR}                     id=${prefixo_${ENV}}/btnVoltar
${ONBOARDING_TXT_JA_E_CLIENTE}               id=${prefixo_${ENV}}/titulo_text_view
${ONBOARDING_TXT_JA_E_CLIENTE_BMG}           id=${prefixo_${ENV}}/conteudo_text_view
${ONBOARDING_BTN_REINCIAR_CAD}               id=${prefixo_${ENV}}/buttonLoginValidationOptionsResetRegister
${ONBOARDING_BTN_CONTINUAR_CAD}              id=${prefixo_${ENV}}/buttonLoginValidationOptionsContinue
${ONBOARDING_BTN_TIRAR_FOTO}                 id=${prefixo_${ENV}}/take_button
${ONBOARDING_TXT_VOCE_PAROU_AQUI}            id=${prefixo_${ENV}}/descricao_text
${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}           id=${prefixo_${ENV}}/cabecalho
${ONBOARDING_BTN_TIRAR_FOTO}                 id=${prefixo_${ENV}}/take_button
${ONBOARDING_BTN_ENVIAR_FOTO}                id=${prefixo_${ENV}}/gostei_button
${ONBOARDING_BTN_ESCOLHER_CARTAO_1}          xpath=(//android.widget.ImageView[@resource-id="br.com.bancobmg.bancodigital.qa:id/cardImageView"])[1]
${ONBOARDING_BTN_QUERO_ESTE_CARTAO}          id=${prefixo_${ENV}}/queroEsteButton
${ONBOARDING_BTN_INICIAR_CADASTRO}           id=${prefixo_${ENV}}/btn_quick_reply
${ONBIARDING_TXT_MEU_ENDERECO}               id=${prefixo_${ENV}}/cabecalho_text_view 
${ONBOARDING_BTN_SIM}                        xpath=//android.widget.Button[@content-desc="Sim"]
${ONBOARDING_BTN_NAO}                        xpath=//android.widget.Button[@content-desc="Não"]
${ONBOARDING_BTN_CONFIGURAR_CONTA}           xpath=//android.widget.Button[contains(@text,'Configurar conta')]
${ONBOARDING_BTN_SETA_PROSSEGUIR}            id=${prefixo_${ENV}}/rightButtonImageView
${ONBOARDING_BTN_VIA_CHAVE_PIX}              id=${prefixo_${ENV}}/constraintOnboardingProductOfferCashInPixClick
${ONBOARDING_BTN_GERAR_CHAVE_PIX}            xpath=//android.widget.Button[contains(@text,'Gerar chave')]
${ONBOARDING_TXT_ESCOLHA_TIPO_CHAVE}         xpath=//android.widget.TextView[contains(@text,'Escolha qual tipo de chave você quer criar')]
${ONBOARDING_TXT_TEM_LIMITE}                 xpath=//android.widget.TextView[contains(@text,'Você tem limite de')]
${ONBOARDING_BTN_ACEITAR_R_CAD}              id=${prefixo_${ENV}}/positiveButton
${ONBOARDING_INPUT_R_CAD_CELULAR}            id=${prefixo_${ENV}}/clearableEditTextLoginPhoneRestartRegistrationPhoneValue
${ONBOARDING_INPUT_R_CAD_EMAIL}              id=${prefixo_${ENV}}/email_value_edittext
${ONBOARDING_BTN_CONT_R_CAD}                 id=${prefixo_${ENV}}/buttonLoginPhoneRestartRegistrationContinue
${ONBOARDING_BTN_FOTO}                       id=${prefixo_${ENV}}/take_button
${ONBOARDING_BTN_S_ENVIAR}                   id=${prefixo_${ENV}}/gostei_button
${ONBOARDING_BTN_CANCEL_GOOGLE_PHONE}        id=${prefixo_${ENV}}/cancel
${ONBOARDING_BTN_CONTINUAR}                  id=${prefixo_${ENV}}/btn_quick_reply
${ONBOARDING_LAYOUT_INFO_BENEFICIOS}         id=${prefixo_${ENV}}/duda_beneficios_plano_basico_v3
${ONBOARDING_INPUT_CPF_CAD}                  id=${prefixo_${ENV}}/cpf_value_edittext
${ONBOARDING_RADIO_CARD_BMG}                 xpath=(//android.widget.RadioButton[@resource-id="br.com.bancobmg.bancodigital.qa:id/radioButton"])[1]
${ONBOARDING_BOLHA_LAYOUT}                   id=${prefixo_${ENV}}/bolha_constraint_layout
${ONBOARDING_OPTION_AUTONOMO}                xpath=//android.view.ViewGroup[@content-desc="Autônomo"]
${ONBOARDING_OPTION_ACRE}                    xpath=//android.view.ViewGroup[@content-desc="Acre"]
${ONBOARDING_OPTION_CAMPINAS}                xpath=//android.view.ViewGroup[@content-desc="Campinas"]
${ONBOARDING_OPTION_AERONAUTICA}             xpath=//android.view.ViewGroup[@content-desc="Aeronáutica"]
${ONBOARDING_BTN_QUICKREPLY}                 id=${prefixo_${ENV}}/btn_quick_reply
${ONBOARDING_TXT_AGORA_ESCOLHA_CARTAO}       xpath=(//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/texto"])[2] 
${ONBOARDING_LAYOUT_TERMO_CC}                id=${prefixo_${ENV}}/constraint_layout_termos_duda_contrato_abertura_conta_corrente
${ONBOARDING_LAYOUT_TERMO_BENEFICIOS}        id=${prefixo_${ENV}}/constraint_layout_termos_duda_contrato_plano_beneficio
${ONBOARDING_LAYOUT_USO_IMAGEM}              id=${prefixo_${ENV}}/constraint_layout_termos_duda_termo_onboarding_aceite_uso_imagem
${ONBOARDING_LAYOUT_INSS}                    id=${prefixo_${ENV}}/constraint_layout_termos_duda_onboarding_termos_aceite_inss
${ONBOARDING_ACEITO_OS_TERMOS}               xpath=//android.widget.Button[@content-desc="Aceito os termos"]
${ONBOARDING_TERMOS_WHATSAPP}                id= ${prefixo_${ENV}}/txtTermosComunicacaoWhatsapp
${ONBOARDING_SENHA_DIGITO_1}                 xpath=//android.widget.TextView[@content-desc="1"]
${ONBOARDING_SENHA_DIGITO_2}                 xpath=//android.widget.TextView[@content-desc="2"]
${ONBOARDING_SENHA_DIGITO_3}                 xpath=//android.widget.TextView[@content-desc="3"]
${ONBOARDING_SENHA_DIGITO_4}                 xpath=//android.widget.TextView[@content-desc="4"]
${ONBOARDING_SENHA_DIGITO_5}                 xpath=//android.widget.TextView[@content-desc="5"]
${ONBOARDING_SENHA_DIGITO_6}                 xpath=//android.widget.TextView[@content-desc="6"]
${ONBOARDING_SENHA_DIGITO_7}                 xpath=//android.widget.TextView[@content-desc="7"]
${ONBOARDING_SENHA_DIGITO_8}                 xpath=//android.widget.TextView[@content-desc="8"]
${ONBOARDING_SENHA_DIGITO_9}                 xpath=//android.widget.TextView[@content-desc="9"]
${ONBOARDING_SENHA_DIGITO_0}                 xpath=//android.widget.TextView[@content-desc="0"]
${ONBOARDING_TXT_MSG_SENHA_INVALIDA}         Preciso que insira uma senha válida de acordo com os padrões de segurança
${ONBOARDING_BTN_IR_PARA_INICIO}             id=${prefixo_${ENV}}/plano_escolhido_button
${ONBOARDING_TERMINAMOS}                     id=${prefixo_${ENV}}/text_parabens
${ONBOARING_TXT_CEP}                         xpath=//android.widget.TextView[contains(@text, "CEP")]
${ONBOARDING_BTN_EDT_LOGRADOURO}             xpath=(//android.widget.ImageButton[@content-desc="Editar"])[2]
${ONBOARDING_BTN_TUDO_CERTO}                 id=${prefixo_${ENV}}/btn_quick_reply
${ONBOARDING_BTN_SAIBA_MAIS_CARTAO}          xpath=(//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/saibaMaisTextView"])[1]
${ONBOARDING_TXT_DESC_CARTAO}                xpath=//*[contains(@text, "Sem cobrança de anuidade")]
${ONBOARDING_TXT_CEP}                        xpath=//*[contains(@text, "CEP")]
${ONBOARDING_PDF_VIEW}                       id=com.google.android.apps.docs:id/pdf_view
${ONBOARDING_BTN_SELECIONAR_DRIVE_PDF_VIEW}  id=android:id/text2
${ONBOARDING_LER_REGULAMENTO}                id=${prefixo_${ENV}}/regulamento_text_view
${ONBOADING_TXT_SENHA_INVALIDA}              xpath=//android.widget.TextView[@resource-id="br.com.bancobmg.bancodigital.qa:id/texto" and @text="Preciso que insira uma senha válida de acordo com os padrões de segurança."]
${ONBOADING_OPCAO_SAIBA_MAIS_CARTAO}         xpath=//android.view.ViewGroup[@content-desc="Bmg Digital"]/android.view.ViewGroup[1]/android.widget.TextView[3]

*** Keywords ***
preenche cadastro cpf
    [Arguments]    ${cpf}
    Verificar se elemento está visível        ${LOGIN_INPUT_CPF}
    Input Text                                ${LOGIN_INPUT_CPF}            ${cpf}
    clicar no botao                           ${LOGIN_BTN_CONTINUAR}

preencher cadastro E-mail
    [Arguments]    ${email}
    Verificar se elemento está visível        ${CAD_INPUT_EMAIL} 
    Page Should Contain Text             Informe seu e-mail
    Input Text                           ${CAD_INPUT_EMAIL}             ${email}
    Input Text                           ${CAD_INPUT_EMAIL_CONFIRMACAO}             ${email}
    clicar no botao                      ${CAD_BTN_EMAIL_CONTINUAR}

preencher cadastro celular validando token SMS
    [Arguments]    ${celular_valido}
    Inserir texto    ${ONBOARDING_INPUT_CELULAR}    ${celular_valido}
    Clicar no botao    ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
    Clicar no botao    ${ONBOARDING_BTN_CONTINUAR_CELULAR}
    token SMS    ${onboarding.token_valido}
    Clicar no botao    ${ONBOARDING_BTN_INICIAR_CADASTRO}
        
digitar a senha '123456' 2x
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_1}
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_2}
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_3}
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_4}
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_5}
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_6} 

validar elemento e texto
    [Arguments]    ${elemento}    ${telefone}    ${email}
    Verificar se elemento está visível    ${elemento}
    Element Should Be Visible             ${elemento}
    Page Should Contain Text              ${telefone}
    Page Should Contain Text              ${email}

alterar email 
    clicar no botao                      ${ONBOARDING_BTN_ALTERAR_EMAIL}

clicar em abrir conta
    clicar no botao                      ${HOME_BTN_ABRA_SUA_CONTA}

clicar em reenviar codigo e-mail
    clicar no botao                      ${ONBOARDING_BTN_REENVIAR_TOKEN}

clicar iniciar cadastro
    clicar no botao                      ${ONBOARDING_BTN_INICIAR_CADASTRO}   

escolher receber token sms
    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR_CAD}

botao fechar dados
    clicar no botao                      ${ONBOARDING_BTN_FECHAR_PQ_INF_DADOS}    

botao entendi 
     clicar no botao                      ${ONBOARDING_BTN_ENTENDI}  

verifica botao "Ok, estou pronto"
    Verificar se elemento está visível    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}  

token e-mail 
    [Arguments]    ${token}
    Inserir token SMS                    ${token}
    clicar no botao                      ${CAD_BTN_CONTINUAR}

token SMS
    [Arguments]    ${token}
    Sleep    3
    Inserir token SMS                    4
    clicar no botao                      ${ONBOARDING_BTN_CONT_TOKEN_CELULAR}
    
token SMS Confirmar
    Sleep    3
    Inserir token SMS                    4
    clicar no botao                      ${ONBOARDING_BTN_CONFIRMAR_BUTTON} 
   
digito um nome
    [Arguments]    ${nome}    ${mensagem}
    E o campo de texto aberto para digitação (“Escreva aqui sua mensagem”)              ${mensagem}
    Input Text                       ${ONBOARDING_INPUT_DUDA}    ${nome}
    clicar no botao                  ${ONBOARDING_BTN_ENVIAR}

aceitar termos de privacidade
   clicar no botao    ${ONBOARDING_BTN_ABRIR_POLITICA_PRIV}
        FOR    ${INDEX}    IN RANGE    1    15
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
            IF    '${STATUS}' == '${true}'
                clicar no botao         ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
                clicar no botao         ${ONBOARDING_BTN_CONTINUAR_PRIVACID}
                Exit For Loop
            ELSE 
                Do Swipe By Percent     50  100  50  10    duration=100
            END
        END
    Run Keyword If    ${INDEX}>=15    Fail    Elemento Não encontrado.     #MUDAR PRA STATUS=FALSE
 
nao aceitar termos de privacidade
    clicar no botao    ${ONBOARDING_BTN_ABRIR_POLITICA_PRIV}
        FOR    ${INDEX}    IN RANGE    1    50
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
            IF    '${STATUS}' == '${true}'
                clicar no botao     ${ONBOARDING_BTN_CONTINUAR_PRIVACID}
                Exit For Loop
            ELSE 
                Do Swipe By Percent     50  100  50  10    duration=100
            END
        END
    Run Keyword If    ${INDEX}>=50    Fail    Elemento Não encontrado.     #MUDAR PRA STATUS=FALSE
texto aberto para digitação
    [Arguments]    ${input}
    Wait Until Element Is Visible    ${ONBOARDING_INPUT_DUDA}
    Element Text Should Be           ${ONBOARDING_INPUT_DUDA}    ${input} 

validar textos exibidos no modal
    [Arguments]    ${documento}    ${local}    ${dedo}    ${validade}   ${ordem}
    Page Should Contain Text    ${documento}
    Page Should Contain Text    ${local}
    Page Should Contain Text    ${dedo}
    Page Should Contain Text    ${validade}
    Page Should Contain Text    ${ordem}

como gostaria de ser chamado
    [Arguments]    ${mensagem}
    Wait Until Element Is Visible    ${ONBOARDING_TXT_FALA_P_MIM}
    Element Text Should Be           ${ONBOARDING_TXT_FALA_P_MIM}    ${mensagem}

chat é exibido do mesmo ponto que parei
     [Arguments]    ${parou_aqui}    ${onde_voce_estava}
    Verificar se elemento está visível    ${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}
    Element Should Contain Text           ${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}   ${parou_aqui}
    Element Should Contain Text           ${ONBOARDING_TXT_VOCE_PAROU_AQUI}    ${onde_voce_estava}

prosseguir com mensagens sem interação
    [Arguments]    ${mensagem}
    E visualizo a mensagem    ${mensagem}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}

selecionar modelo de cartão
    Clicar no botao    ${ONBOARDING_RADIO_CARD_BMG}
    Clicar no botao    ${ONBOARDING_BTN_QUERO_ESTE_CARTAO}
    E visualizo a mensagem    ${onboarding.mensagem.otima_escolha}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}

responder cadastro
    [Arguments]    ${mensagem}    ${resposta}
    E visualizo a mensagem    ${mensagem}
    Sleep    2
    Inserir texto    ${ONBOARDING_INPUT_DUDA}    ${resposta}
    Clicar no botao    ${ONBOARDING_BTN_ENVIAR}    

responder cadastro selecionando opção
    [Arguments]    ${mensagem}    ${opção}
    E visualizo a mensagem    ${mensagem}
    Sleep    2
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}
    Clicar no botao    ${opção}

responder 'sim' na etapa de Cadastro
    [Arguments]    ${mensagem}
    E visualizo a mensagem    ${mensagem}
    Sleep    2
    Clicar no botao    ${ONBOARDING_BTN_SIM}

responder 'não' na etapa de Cadastro
    [Arguments]    ${mensagem}
    E visualizo a mensagem    ${mensagem}
    Sleep    2
    Clicar no botao    ${ONBOARDING_BTN_NAO}    

verificar se os termos são exibidos
    Verificar se elemento está visível    ${ONBOARDING_LAYOUT_TERMO_CC}
    Verificar se elemento está visível    ${ONBOARDING_LAYOUT_TERMO_BENEFICIOS}
    Verificar se elemento está visível    ${ONBOARDING_LAYOUT_USO_IMAGEM}
    Verificar se elemento está visível    ${ONBOARDING_LAYOUT_INSS}
    Clicar no botao    ${ONBOARDING_BTN_CONTINUAR_CELULAR}

cadastrar/confirmar senha
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_1}
    Sleep    0.5
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_5}
    Sleep    0.5
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_9}
    Sleep    0.5
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_3}
    Sleep    0.5
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_5}
    Sleep    0.5
    Clicar no botao    ${ONBOARDING_SENHA_DIGITO_7}
    Sleep    0.5

continuar cadastro validando token via email
    [Arguments]    ${cpf}
    Sleep    3
    Terminate Application    ${PACKAGE}
    Activate Application     ${PACKAGE}
    Abrir a tela de login
    clicar no botao                        ${HOME_BTN_ABRA_SUA_CONTA}
    preenche cadastro cpf    ${cpf}
    Verificar se o texto está visível    ${onboarding.etapa_seguranca_email}
    Clicar no botao    ${ONBOARDING_BTN_E-MAIL}
    Clicar no botao    ${ONBOARDING_BTN_CONTINUAR_CAD}
    token e-mail    ${onboarding.token_valido}
    Clicar no botao    ${ONBOARDING_BTN_QUICKREPLY}