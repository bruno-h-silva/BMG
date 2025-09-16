*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${HOME_BTN_TRANSFERIR_DINHEIRO}                xpath=//android.widget.Button[@content-desc="Transferir dinheiro"]
${HOME_BTN_FAZER_DEPOSITO}                     xpath=//android.widget.Button[@content-desc="Fazer depósito"]
${HOME_TXT_TELA_TRAZER_DINHEIRO}               xpath=//android.view.View[@content-desc="Escolha sua forma de trazer dinheiro para sua conta Bmg:"]
${HOME_BTN_MENU}                         xpath=//android.widget.Button[@content-desc="Ícone de menu"]
${HOME_BTN_ACESSO_RAPIDO}                xpath=//android.widget.ImageView[@content-desc="Acesso Rápido"]
${HOME_BTN_RECARGA_CELULAR}              xpath=//android.view.View[@content-desc="Recarregar celular"]
${HOME_BTN_FACA_UM_PIX}                  xpath=//android.view.View[@content-desc="Faça um Pix"]
${HOME_BTN_VER_EXTRATO}                  xpath=//android.view.View[@content-desc="ver extrato"]
${MENU_LATERAL_VER_EXTRATO}              xpath=//android.view.View[@content-desc="Ver extrato"]
${HOME_BTN_PAGAR}                        xpath=//android.widget.Button[@content-desc="Pagar"]
${MENU_LATERAL_BTN_PAGAR}                xpath=//android.view.View[@content-desc="Pagar"]
${HOME_LATERAL_TRANSFERIR_DINHEIRO}      xpath=//android.view.View[@content-desc="Transferir dinheiro"]
${HOME_BTN_FAZER_DEPOSITO}               xpath=//android.view.View[@content-desc="Fazer depósito"]
${HOME_BTN_DEBITO_AUTOMATICO}            xpath=//android.view.View[@content-desc="Débito automático"]
${HOME_BTN_SACAR_DINHEIRO}               xpath=//android.view.View[@content-desc="Sacar dinheiro"]
${HOME_BTN_VER_COMPROVANTES}             xpath=//android.view.View[@content-desc="Ver comprovantes"]
${HOME_BTN_OPEN_FINANCE}                 xpath=//android.view.View[@content-desc="Open Finance"]
${HOME_BTN_TRAZER_DINHEIRO}              xpath=//android.view.View[@content-desc="Trazer Dinheiro"]
${HOME_BTN_ABRA_SUA_CONTA_BMG_EMP}       xpath=//android.view.View[@content-desc="Abra sua conta Bmg Empresas"]
${HOME_BTN_É_PARA_MIM}                   xpath=//android.widget.ImageView[@content-desc="É pra mim"]
${HOME_BTN_MINHA_CONTA_LATERAL}          xpath=//android.view.View[@content-desc="Minha Conta"]
${HOME_BTN_CARTAO_DE_CREDITO_CONSIG}     xpath=//android.view.View[contains(@content-desc, 'Cartão de Crédito consignado')]
${HOME_BTN_EMPRESTIMO}                   xpath=//android.view.View[contains(@content-desc, 'Empréstimos')]
${HOME_BTN_POUPA_PARA_MIM}               xpath=//android.view.View[@content-desc="Poupa pra Mim"]
${HOME_BTN_MEU_CASHBACK}                 xpath=//android.view.View[@content-desc="Meu Cashback"]
${HOME_BTN_PLANO_BENEFICIOS}             xpath=//android.view.View[@content-desc="Planos de benefícios"]
${HOME_BTN_LOJA_VIRTUAL}                 xpath=//android.view.View[@content-desc="Loja Virtual Bmg"]
${HOME_BTN_RECOMPENSA}                   xpath=//android.view.View[@content-desc="Bmg Recompensa"]
${HOME_BTN_MINHA_CONFIG}                 xpath=//android.widget.ImageView[@content-desc="Minhas configurações"]
${HOME_BTN_AJUDA}                        xpath=//android.widget.ImageView[@content-desc="Ajuda"]
${HOME_BTN_SEGURANCA}                    xpath=//android.widget.ImageView[@content-desc="Segurança"]
${HOME_BTN_FALE_COM_BMG}                 xpath=//android.widget.ImageView[@content-desc="Fale com o Bmg"]
${HOME_BTN_INFORMES}                     xpath=//android.widget.ImageView[@content-desc="Informes"]
${HOME_BTN_AVALIE_NOSSO_APP}             xpath=//android.widget.Button[@content-desc="Avalie nosso app"]
${HOME_BTN_SAIR_DO_APP}                  xpath=//android.widget.Button[@content-desc="Sair do aplicativo"]
${HOME_TEXTVIEW_RECARGA_CELULAR}         id=${prefixo_${ENV}}/tituloRecargaIntroducaoSlide
${HOME_TEXTVIEW_SALDO}                   id=${prefixo_${ENV}}/saldo_text_view
${HOME_TEXTVIEW_PAGAR_CONTA}             xpath=//android.view.View[@content-desc="Pagar conta"]
${HOME_TEXTVIEW_TRANSFERENCIA}           id=${prefixo_${ENV}}/action_bar_title_text
${HOME_BTN_CADASTRAR_NOVO_DEBITO}        id=${prefixo_${ENV}}/btn_cadastrar
${HOME_TEXTVIEW_SAQUE_PELO_APP}          xpath=//android.widget.TextView[@text="Saque pelo app"]
${HOME_TEXTVIEW_COMPROVANTES}            xpath=//android.widget.TextView[@text="Comprovantes e documentos"]
${HOME_TEXTVIEW_MELHORE_ANALISE}         xpath=//android.widget.TextView[@text="Melhore sua análise de crédito"]
${HOME_TEXTVIEW_ABERTURA_CONTA_PJ}       xpath=//android.view.View[@content-desc="Abertura de conta"]
${ABRA_SUA_CONTA_QUE_BOM_TER_VOCE}       xpath=//android.view.View[@content-desc="Que bom ter você aqui!"]
${HOME_TEXTVIEW_CARTAO}                  xpath=//android.widget.Button[@content-desc="Bmg Card"]
${HOME_TELA_DADOS_PESSOAIS}              xpath=//android.view.View[@content-desc="Dados pessoais"]
${HOME_BTN_ALTERAR_DADOS_PESSOAIS}       xpath=//android.view.View[contains(@content-desc,'Alterar dados pessoais')]
${HOME_TEXTVIEW_ENDERECO_USUARIO}        xpath=//android.view.View[contains(@content-desc,'CEP: 30315-010')]
${HOME_TEXTVIEW_TELEFONE_USUARIO}        xpath=//android.view.View[@content-desc="(31) 98237-9487"]
${HOME_TEXTVIEW_WPP_USUARIO}             xpath=//android.view.View[@content-desc="Whatsapp"]
${HOME_BTN_ALTERAR_EMAIL}                xpath=(//android.widget.Button[@content-desc="Alterar"])[4]
${HOME_INPUT_ALTERAR_EMAIL}              xpath=//android.view.View/android.view.View[2]/android.view.View/android.widget.EditText[1]
${HOME_INPUT_CONFIRMAR_EMAIL}            xpath=//android.view.View/android.view.View[2]/android.view.View/android.widget.EditText[2]
${HOME_BTN_SALVAR_ALTERACOES}            xpath=//android.widget.Button[@content-desc="Confirmar alteração"]
${HOME_TEXTVIEW_ALTERAR_TELEFONE}        xpath=(//android.widget.Button[@content-desc="Alterar"])[2]
${HOME_INPUT_ALTERAR_TELEFONE}           xpath=//android.view.View[2]/android.view.View/android.widget.EditText[1]
${HOME_INPUT_CONFIRMAR_TELEFONE}         xpath=//android.view.View[2]/android.view.View/android.widget.EditText[2]
${HOME_TEXTVIEW_ALTERAR_ENDERECO}        xpath=(//android.widget.Button[@content-desc="Alterar"])[1]
${HOME_INPUT_CEP}                        xpath=//android.widget.ScrollView/android.widget.EditText[1]/android.widget.EditText
${HOME_INPUT_NUMERO_ENDERECO}            xpath=//android.widget.ScrollView/android.widget.EditText[3]/android.widget.EditText
${HOME_ENTRAR_ALTERAR_WHATSAPP}              xpath=(//android.widget.Button[@content-desc="Alterar"])[3]
${HOME_ENTRAR_CADASTRAR_WHATSAPP}              xpath=(//android.widget.Button[@content-desc="Cadastrar"])
${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}       xpath=//android.view.View[2]/android.view.View/android.widget.EditText[1]
${HOME_INPUT_TEXT_CONFIRMAR_WHATSAPP}       xpath=//android.view.View[2]/android.view.View/android.widget.EditText[2]
${HOME_BTN_CADASTRAR_WHATSAPP}            id=${prefixo_${ENV}}/cadastrar_wpp_button
${HOME_BTN_OK_ACEITO}                     id=${prefixo_${ENV}}/aceito_button
${HOME_BTN_CONTINUAR}                     id=${prefixo_${ENV}}/continuar_button
${HOME_MODAL_WHATSAPP_SUCESSO}            id=${prefixo_${ENV}}/title_text_view
${HOME_BTN_CONFIGURACOES_CONTA}           xpath=//android.view.View[@content-desc="Configurações da Conta"]
${HOME_BTN_DUVIDAS_FREQUENTES}            xpath=//android.view.View[@content-desc="Dúvidas frequentes"]
${HOME_TEXTVIEW_PLANO_BENEFICIOS}         id=${prefixo_${ENV}}/benefitPlansTextView
${HOME_TEXTVIEW_LOJA_VIRTUAL}             id=${prefixo_${ENV}}/textViewWalkthroughTitle
${HOME_TEXTVIEW_BMG_CHIP}                 xpath=//android.view.View[@content-desc="BMG Chip"]
${HOME_TEXTVIEW_SEGURANCA}                xpath=//android.widget.ImageView[@content-desc="Segurança"]
${HOME_BTN_DICAS_DE_SEGURANCA}	          xpath=//android.view.View[@content-desc="Dicas de Segurança"]
${HOME_TEXT_TITULO}                       id=${prefixo_${ENV}}/action_bar_title_text
${HOME_BTN_EXTRATO_CONSOLIDADO}           xpath=//android.view.View[@content-desc="Extratos consolidados"]
${HOME_TEXT_VIEW_IMPOSTO_RENDA}	          xpath=//android.view.View[@content-desc="Imposto de Renda"]
${HOME_TEXTVIEW_MINHA_CONTA}              xpath=//android.view.View[@content-desc="Minha Conta"]
${HOME_BTN_CONF_BIOMETRIA}                xpath=//android.view.View[@content-desc="Configurar biometria"]
${HOME_BTN_CONF_LIMITES}                  xpath=//android.view.View[@content-desc="Configurações de limites"]
${HOME_BTN_CONF_LIMITES_PIX}              xpath=//android.view.View[@content-desc="Meus limites de Pix"]
${HOME_BTN_CONF_REVISAR_MEUS_DADOS}       xpath=//android.view.View[@content-desc="Revisar meus dados"]
${HOME_IMG_REVISAR_MEUS_DADOS}            id=${prefixo_${ENV}}/imageView2
${HOME_TEXTVIEW_EMPRESTIMO}               xpath=//android.view.View[@content-desc="Empréstimos"]
${HOME_BTN_FALE_COM_BMG}                  xpath=//android.widget.ImageView[@content-desc="Fale com o Bmg"]
${HOME_BTN_FALE_DUDA}                     xpath=//android.view.View[@content-desc="Fale com a Duda"]
${HOME_BTN_VIA_WHATSAPP}                  xpath=//android.view.View[@content-desc="Via Whatsapp"]
${HOME_BTN_POR_TELEFONE}                  xpath=//android.view.View[@content-desc="Por telefone"]
${HOME_BTN_INFORMES}                      xpath=//android.widget.ImageView[@content-desc="Informes"]
${HOME_TEXTVIEW_WHATSAPP}                 xpath=//android.widget.TextView[@text="Atendimento via WhatsApp"]
${VIA_WHATSAPP_O_QUE_PODE}                id=br.com.bancobmg.bancodigital.qa:id/o_que_pode_text_view
${HOME_TEXTVIEW_CENTRAL_RELACIONAMENTO}   xpath=//android.widget.TextView[@text="Central de Relacionamento BMG"]
${HOME_BTN_ADERIR}                        xpath=//android.view.View[@content-desc="Aderir"]
${HOME_BTN_CONFIG_NOTIFICACOES}           xpath=//android.view.View[@content-desc="Configurar notificações"]
${HOME_BTN_ENCERRAMENTO_CONTA}            xpath=//android.view.View[@content-desc="Encerramento da Conta"]
${HOME_TEXTVIEW_CONFIG_CONTA}             xpath=//android.view.View[@content-desc="Configurações da Conta"]
${HOME_BTN_ALTERAR_DADOS_PESSOAIS}        xpath=//android.widget.Button[@content-desc="Alterar dados pessoais"]
${HOME_BTN_ATUALIZACAO_CADASTRAL}         xpath=//android.widget.Button[@content-desc="Atualização cadastral"]
${HOME_TEXTVIEW_MGS_TRANSACIONAIS}        xpath=//android.widget.TextView[@text="Mensagens Transacionais"]
${HOME_TEXTVIEW_CANCELAMENTO_CONTA}       xpath=//android.widget.TextView[@text="Cancelamento de conta"]
${HOME_TEXTVIEW_DUVIDAS_FREQUENTES}       id=${prefixo_${ENV}}/text_info
${HOME_TEXTVIEW_NOME_USUARIO}             xpath=//android.view.View[@content-desc="LUCCA MOREIRA"]
${HOME_TEXTVIEW_CPF_CLIENTE}              id=${prefixo_${ENV}}/textViewIdCustomer
${HOME_TEXTVIEW_ATUALIZACAO_CADASTRAL}    xpath=//android.widget.TextView[@text="Atualização cadastral"]
${HOME_TEXTVIEW_MEU_CASHBACK}             id=${prefixo_${ENV}}/textViewTitleCashbackWalkthroughSlide
${HOME_TXT_DIGITE_A_SENHA}                id=${prefixo_${ENV}}/digite_senha_text_view
${HOME_LAYOUT_INSERIR_SENHA}              id=${prefixo_${ENV}}/senha_linear_layout
${HOME_MENU_BAR_CARTOES}                  xpath=//android.view.View[@content-desc="Cartões"]
${HOME_MENU_COMPARTILHAR}                 xpath=//android.widget.Button[@content-desc="Compartilhar"]
${HOME_ALTERAR_DADOS_PESSOAIS}             xpath=//android.view.View[@content-desc="Alterar dados pessoais"]
${HOME_ATUALIZACAO_CADASTRAL}             xpath=//android.view.View[@content-desc="Atualização cadastral"]
${MENU_LATERAL_PAGAMENTO_COD_BARRA}       xpath=//android.widget.TextView[@text='Código de Barras']
${TELA_MEUS_EMPRESTIMOS}                  xpath=//android.widget.Button[@content-desc="Meus Empréstimos"]
${TELA_BMG_CARD}                          xpath=//android.widget.Button[@content-desc="Pedir meu Bmg Card"]

*** Keywords ***
Validar token home
    [Arguments]    ${mensagem}
    Adicionar senha Token
    Clicar no botao                           ${LOGIN_BTN_VAMOS_COMECAR}   
    Clicar no botao                           ${LOGIN_BTN_ENVIAR_CODIGO}      
    Inserir token CVV                         ${pix.token_cvv_com_token_ativo}
    clicar no botao                           ${LOGIN_BTN_SENHA_CARTAO}  
    Adicionar senha Token
    Validar mensagem                          ${mensagem}
    
Validar fluxo cadastrar/alterar whatsapp
    [Arguments]            ${telefone}
    ${valor_btn_cadastrar_alterar}=    Run Keyword And Return Status    Verificar se elemento está visível    ${HOME_ENTRAR_ALTERAR_WHATSAPP}
    IF    '${valor_btn_cadastrar_alterar}' == '${true}'
        Clicar no botao    ${HOME_ENTRAR_ALTERAR_WHATSAPP}
        Wait Until Element Is Visible     ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}    10s
        Clear Text    ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}
        Clicar no botao    ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP} 
        Inserir texto    ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}    ${telefone}
        Clicar no botao    ${HOME_INPUT_TEXT_CONFIRMAR_WHATSAPP}
        Inserir texto    ${HOME_INPUT_TEXT_CONFIRMAR_WHATSAPP}    ${telefone}
        Press Keycode     66
        Clicar no botao    ${HOME_BTN_SALVAR_ALTERACOES}                 
    ELSE
        Clicar no botao    ${HOME_ENTRAR_CADASTRAR_WHATSAPP}
        Wait Until Element Is Visible    ${HOME_BTN_CADASTRAR_WHATSAPP}        10s
        Clicar no botao    ${HOME_BTN_CADASTRAR_WHATSAPP}
        Clicar no botao    ${HOME_BTN_OK_ACEITO}
        Inserir texto      ${HOME_INPUT_TEXT_CADASTRAR_ALTERAR_WHATSAPP}    ${telefone} 
        Press Keycode     66
        Clicar no botao    ${HOME_BTN_CONTINUAR} 
    END

Acessar transferir dinheiro homepage
    Verificar se elemento está visível       ${HOME_BTN_TRANSFERIR_DINHEIRO}
    Swipe para encontrar elemento            50     50     50    10  1000    ${HOME_BTN_TRANSFERIR_DINHEIRO}
    Clicar no botao                          ${HOME_BTN_TRANSFERIR_DINHEIRO}

Acessar tela pagar contas com Código de Barras
    Quando o cliente acessa o menu lateral
	Quando o cliente clica em "minha conta"
    E clico no botão Pagar no Menu Lateral
    E clico no botão Pagar Conta no Menu Lateral
    Sleep    5s
    Clicar no botao    ${HOME_PAGAMENTO_COD_BARRA}
    Clicar no botao    ${BOLETO_BTN_DIGITAR_COD_BARRA}