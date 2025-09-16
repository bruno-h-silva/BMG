*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
# Elementos do Onboarding
${ONBOARDING_BTN_ABRA_SUA_CONTA}                   id=btn_abra_sua_conta
${CAD_INPUT_EMAIL}                                 xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[1]
${CAD_INPUT_CONFIRM_EMAIL}                         xpath=(//XCUIElementTypeTextField[@name="tf_text_field"])[2]
${CAD_ELEM_TOKEN1}                                 id=digito_1
${CAD_ELEM_TOKEN2}                                 id=digito_2
${CAD_ELEM_TOKEN3}                                 id=digito_3
${CAD_ELEM_TOKEN4}                                 id=digito_4
${CAD_ELEM_TOKEN5}                                 id=digito_5
${CAD_ELEM_TOKEN6}                                 id=digito_6    
${CAD_TEXT_FONE}                                   id=titulo
${ONBOARDING_BTN_?}                                id=icon help
${ONBOARDING_BTN_ENTENDI}                          id=Entendi
${ONBOARDING_BTN_CONTINUAR}                        xpath=//*[@value='Continuar' or @value='continuar']
${ONBOARDING_TXT_PQ_INF_DADOS}                     id=Por que informar o CPF, número de celular, CEP, enviar foto de documento e selfie?
${ONBOARDING_BTN_BANCO_CENTRAL}                    id=Banco Central do Brasil
${ONBOARDING_BTN_FECHAR_PQ_INF_DADOS}              accessibility_id=btn_fechar              #xpath=//XCUIElementTypeButton[@name="btn_fechar"]
${URL_BANCO_CENTRAL_BRASIL}                        id=TabBarItemTitle
${ONBOARDING_BTN_REENVIAR_TOKEN}                   id=Reenviar código
${ONBOARDING_BTN_OK_TOKEN}                         id=OK
${ONBOARDING_BTN_ALTERAR_EMAIL}                    id=Alterar e-mail
${ONBOARDING_BTN_ALTERAR_CELULAR}                  id=Alterar celular
${ONBOARDING_TXT_INVALIDO}                         id=Token inserido inválido
${ONBOARDING_INPUT_CELULAR}                        xpath=//XCUIElementTypeOther[@name="textfield_cadastro_celular"]
${ONBOARDING_CHECKBOX_POLITICA_PRIV}               id=check off
${ONBOARDING_BTN_ABRIR_POLITICA_PRIV}              id=Li e aceito a Política de Privacidade e Uso do Banco Bmg.
${ONBOARDING_TITULO_DUDA}                          id=Duda
${ONBOARDING_AUDIO_ATIVO}                          id=icon audio ativo
${ONBOARDING_BTN_INICIAR_CADASTRO}                 id=Iniciar cadastro
${ONBOARDING_BTN_CONT_TOKEN_CELULAR}               id=Continuar
${ONBOARDING_TXT_REENVIO_CODIGO}                   id=Reenvio do código
${ONBOARDING_BTN_OK}                               id=Done
${ONBOARDING_BTN_FECHAR}                           id=btn_fechar
${ONBOARDING_TXT_FALA_P_MIM}                       id=Fala pra mim, como você gostaria que eu te chamasse?
${ONBOARDING_INPUT_DUDA}                           id=btn_message
${ONBOARDING_BTN_ENVIAR}                           id=btn_send
${ONBOARDING_BTN_OK_ESTOU_PRONTO}                  id=Ok, estou pronto
${ONBOARDING_BTN_ESTOU_PRONTO}                     id=btn_estou_pronto
${ONBOARDING_BTN_COMECAR}                          id=Começar
${ONBOARDING_TXT_MODAL_DICAS}                      xpath=//XCUIElementTypeStaticText[@name="Ah, tenho umas dicas importantes:"]
${ONBOARDING_BTN_ACESSAR_CONTA}                    id=ACESSAR MINHA CONTA
${ONBOARDING_BTN_VOLTAR}                           id=VOLTAR
${ONBOARDING_TXT_JA_E_CLIENTE}                     id=Você já é um cliente :)
${ONBOARDING_TXT_JA_E_CLIENTE_BMG}                 id=Verificamos que você já é um cliente BMG. Deseja acessar sua conta?
${ONBOARDING_BTN_REINCIAR_CAD}                     id=Reiniciar cadastro
${ONBOARDING_TXT_VOCE_PAROU_COMO_SER_CHAMADO}      id=Você parou aqui: Dizer como prefere ser chamado.
${ONBOARDING_TXT_VOCE_PAROU_ENVIAR_DOC}            id=Você parou aqui: Enviar documentos de identificação.
${ONBOARDING_TXT_ONDE_VOCE_ESTAVA}                 id=Onde você estava
${ONBOARDING_TXT_NAO_E_POSSIVEL_SEGUIR}            id=Não é possível prosseguir
${ONBOARDING_TXT_CPF_INVALIDO}                     xpath=//*[contains(@value,'CPF Inválido') or contains(@value,'CPF inválido')]
${ONBOARDING_BTN_TIRAR_FOTO}                       xpath=//XCUIElementTypeButton[@name="btn_"]
${ONBOARDING_SIM_ENVIAR}                           xpath=//XCUIElementTypeStaticText[@name="Sim, enviar"]
${ONBOARDING_OK_ESTOU_PRONTO}                      xpath=//XCUIElementTypeStaticText[@name="Ok, estou pronto"]
${ONBOARDING_VAMOS_LA}                             xpath=//XCUIElementTypeStaticText[@name="Ok, vamos lá"]
${ONBOARDING_SELECT_CARTAO_DIGITAL}                xpath=//XCUIElementTypeButton[@name="btn_bmg_digital"]
${ONBOARDING_BTN_QUERO_ESTE_CARTAO}                xpath=//XCUIElementTypeStaticText[@name="Quero este cartão"]
${ONBOARDING_BTN_OK_ENTENDI}                       xpath=//XCUIElementTypeStaticText[@name="Ok, entendi"]
${ONBOARDING_BTN_OK_ENTENDI_FLUXO_TERMOS}          xpath=//XCUIElementTypeStaticText[@name="Ok, Entendi"]
${ONBOARDING_BTN_SIM}                              id=btn_sim
${ONBOARDING_BTN_NAO}                              id=btn_não
${ONBOARDING_MODAL_MEU_ENDERECO}                   xpath=//XCUIElementTypeStaticText[@name="Meu endereço:"]
${ONBOARDING_MSG_VOCE_NASCEU_NO_BRASIL}            id=Me conta mais sobre você! Você nasceu no Brasil?
${TIMEOUT_120}                                     120
${ONBOARDING_BTN_ALTERAR_NUMERO}                   xpath=(//XCUIElementTypeButton[@name="-"])[2]
${ONBOARDING_BTN_ALTERAR_CEP}                      xpath=(//XCUIElementTypeButton[@name="-"])[5]
${ONBOARDING_BTN_COMPLEMENTO}                      xpath=(//XCUIElementTypeButton[@name="-"])[3]
${ONBOARDING_BTN_ALTERAR_LOGRADOURO}               xpath=(//XCUIElementTypeButton[@name="-"])[1]
${ONBOARDING_BTN_ALTERAR_BAIRRO}                   xpath=(//XCUIElementTypeButton[@name="-"])[4]
${ONBOARDING_BTN_TUDO_CERTO}                       id=btn_tudo_certo
${ONBOARDING_BTN_ESCOLHA_UMA_OPCAO}                id=btn_escolha_uma_opção
${ONBOARDING_BTN_ASSALARIADO}                      xpath=//XCUIElementTypeStaticText[@name="Assalariado"]
${ONBOARDING_SELECT_ALAGOAS}                       xpath=//XCUIElementTypeStaticText[@name="Alagoas"]
${ONBOARDING_SELECT_ALAZAO}                        xpath=//XCUIElementTypeStaticText[@name="Alazao"]
${ONBOARDING_SELECT_AMAZONAS}                      id=Amazonas
${ONBOARDING_BTN_ACEITAR_R_CAD}                    id=Sim, reiniciar cadastro
${ONBOARDING_BTN_CONTINUAR_REINICIAR}              id=Continuar
${ONBOARDING_INPUT_R_CAD_EMAIL}                    id=tf_text_field
${ONBOARDING_SELECT_CBMERJ}                        xpath=//XCUIElementTypeStaticText[@name="CBMERJ"]
${ONBOARDING_BTN_OK_VOU_LER}                       id=Ok, vou ler
${ONBOARDING_BTN_LI_CONCORDO}                      id=Li e concordo com os termos
${ONBOARDING_BTN_VISUALIZAR_TERMO}                 id=btn_visualizar
${ONBOARDING_BTN_CONTINUAR_CAD}                    id=btn_continuar
${ONBOARDING_BTN_LER_REGULAMENTO}                  id=btn_ler_regulamento
${ONBOARDING_TXT_REGULAMENTO_DO_PLANO}             id=Regulamento do plano de benefícios, Menu de Ações
${ONBOARDING_TXT_ESCOLHA_UMA_SENHA}                xpath=//*[contains(@id,'Senha eletrônica com seis números') or contains(@name,'senha com 6 números')]
${ONBOARDING_TXT_REPITA_SENHA_ESCOLHIDA}           id=Repita a senha escolhida
${ONBOARDING_BNT_ACEITO_OS_TERMOS}                 xpath=//XCUIElementTypeButton[@name="btn_aceito_os_termos"]
${ONBOARDING_BNT_ESTOU_PRONTO}                     xpath=//XCUIElementTypeButton[@name="btn_estou_pronto"]
${ONBOARDING_BTN_EMAIL_TELA_IDENTIFICACAO}         id=btn_e-mail
${ONBOARDING_TXT_CADASTRO_EM_ANALISE}              xpath=//XCUIElementTypeStaticText[@value="Você parou aqui: O cadastro está em análise."][@visible="true"]

*** Keywords ***
preenche cadastro cpf
    [Arguments]    ${cpf}
    Verificar se elemento está visível        ${LOGIN_INPUT_CPF}
    Input Text                                ${LOGIN_INPUT_CPF}            ${cpf}
    clicar no botao                           ${LOGIN_BTN_CONTINUAR}

preencher cadastro E-mail
    [Arguments]    ${email}
    Inserir texto    ${CAD_INPUT_EMAIL}            ${email}
    Inserir texto    ${CAD_INPUT_CONFIRM_EMAIL}    ${email}
    clicar no botao                                ${LOGIN_BTN_CONTINUAR}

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
    clicar no botao                      ${ONBOARDING_BTN_CONTINUAR}

botao fechar dados
    clicar no botao                      ${ONBOARDING_BTN_FECHAR_PQ_INF_DADOS}    

botao entendi 
     clicar no botao                      ${ONBOARDING_BTN_ENTENDI}   
verifica botao "Ok, estou pronto"
    Verificar se elemento está visível    ${ONBOARDING_BTN_OK_ESTOU_PRONTO}    

token e-mail 
    Wait Until Element Is Visible        ${CAD_ELEM_TOKEN1}
    hooks.Inserir token SMS              4  4  4  4  4  4

token SMS
    Wait Until Element Is Visible        ${CAD_ELEM_TOKEN1}             ${TIMEOUT}
    hooks.Inserir token SMS              4  4  4  4  4  4

digito um nome
    [Arguments]    ${nome}    ${mensagem}
    E o campo de texto aberto para digitação (“Escreva aqui sua mensagem”)              ${mensagem}
    Input Text                       ${ONBOARDING_INPUT_DUDA}    ${nome}
    clicar no botao                  ${ONBOARDING_BTN_ENVIAR}

aceitar termos de privacidade
    clicar no botao    ${ONBOARDING_BTN_ABRIR_POLITICA_PRIV}
        FOR    ${INDEX}    IN RANGE    1    120
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
            IF    '${STATUS}' == '${true}'
                clicar no botao         ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
                clicar no botao         ${ONBOARDING_BTN_CONTINUAR}
                Exit For Loop
            ELSE 
                Swipe    178    700    100    178    duration=500
            END
        END
    Run Keyword If    ${INDEX}>=120    Fail    Elemento Não encontrado.     #MUDAR PRA STATUS=FALSE
 
nao aceitar termos de privacidade
    clicar no botao    ${ONBOARDING_BTN_ABRIR_POLITICA_PRIV}
        FOR    ${INDEX}    IN RANGE    1    120
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${ONBOARDING_CHECKBOX_POLITICA_PRIV}
            IF    '${STATUS}' == '${true}'
                Click Element    ${ONBOARDING_BTN_CONTINUAR}
                Exit For Loop
            ELSE 
                Swipe    178    700    100    178    duration=500
            END
        END
    Run Keyword If    ${INDEX}>=120    Fail    Elemento Não encontrado.     #MUDAR PRA STATUS=FALSE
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
    Wait Until Element Is Visible    ${ONBOARDING_TXT_FALA_P_MIM}    ${TIMEOUT}
    Element Text Should Be           ${ONBOARDING_TXT_FALA_P_MIM}    ${mensagem}

Enviar mensagem na Duda
    [Arguments]                            ${text} 
    Wait Until Element Is Visible          ${ONBOARDING_INPUT_DUDA}   ${TIMEOUT} 
    Input Text                             ${ONBOARDING_INPUT_DUDA}   ${text}
    Clicar no botao                        ${ONBOARDING_BTN_ENVIAR}

Clicar no elemento se presente na tela
    [Arguments]    ${elemento}
        FOR    ${INDEX}    IN RANGE    1    5
            Sleep    500ms
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Click Element         ${elemento}
                Exit For Loop
            ELSE 
                Swipe    178    700    100    178    duration=500
            END
        END
        Run Keyword If    ${INDEX}>=5    Fail    Elemento Não encontrado.
