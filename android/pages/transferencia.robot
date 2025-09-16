*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${TRANSFERIR_VIEW_HOME}                               xpath=//android.widget.Button[@content-desc="Transferir dinheiro"]
${TRANSFERIR_VIEW_HOME_TITLE}                         xpath=//android.widget.TextView[@text="Transferências"]
${TRANSFERIR_BTN_OUTRA_CONTA}                         id=${prefixo_${ENV}}/outra_conta_button
${TRANSFERIR_CAMPO_BANCO}                             id=${prefixo_${ENV}}/banco_text_input_edit_text
${TRANSFERIR_BANCO_DO_BRASIL}                         xpath=//android.widget.TextView[contains(@text,"Banco do Brasil S.A.")]
${TRANSFERIR_CAMPO_PESQUISAR}                         id=${prefixo_${ENV}}/search_edit_text
${TRANSFERIR_CAMPO_TIPO_CONTA}                        id=${prefixo_${ENV}}/tipo_de_conta_text_input_edit_text
${TRANSFERIR_CAMPO_AGENCIA}                           id=${prefixo_${ENV}}/agencia_text_input_edit_text
${TRANSFERIR_CAMPO_CONTA}                             xpath=//android.widget.EditText[@text="Conta"]
${TRANSFERIR_CAMPO_DIGITO}                            xpath=//android.widget.EditText[@text="Dígito"]
${TRANSFERIR_CAMPO_TITULARIDADE}                      id=${prefixo_${ENV}}/titularidade_text_input_edit_text
${TRANSFERIR_CAMPO_NOME}                              xpath=//android.widget.EditText[@text="Nome"]
${TRANSFERIR_CAMPO_CPF_CNPJ}                          id=${prefixo_${ENV}}/cpfcnpj_text_input_edit_text
${TRANSFERIR_CAMPO_EMAIL}                             xpath=//android.widget.EditText[@text="E-mail (Opcional)"]
${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA}         xpath=//android.widget.TextView[@text="Continuar via Transferência"]
${TRANSFERIR_TEXT_BANCOBMG}                           xpath=//android.view.ViewGroup[@content-desc="318 - Banco BMG S.A."]
${TRANSFERIR_BTN_TOP_VOLTAR}                          id=${prefixo_${ENV}}/voltar_button
${TRANSFERIR_BTN_FAVORECIDO}                          xpath=(//android.view.ViewGroup[@resource-id='${prefixo_${ENV}}/transferItemFavoredConstraint'])[1]
${TRANSFERIR_SWITCH_SALVAR_FAVORECIDO}                id=${prefixo_${ENV}}/salvar_conta_switch
${TRANSFERIR_BTN_EDITAR_FAVORECIDO}                   id=${prefixo_${ENV}}/editar_button
${TRANSFERIR_BTN_EXCLUIR_FAVORECIDO}                  id=${prefixo_${ENV}}/excluir_favorecido_button
${TRANSFERIR_BTN_CONTINUAR}                           xpath=//android.widget.Button[@resource-id="br.com.bancobmg.bancodigital.qa:id/continuar_button"]
${TRANSFERIR_BTN_FAVORECIDOS}                         id=${prefixo_${ENV}}/meus_favorecidos_button
${TRANSFERIR_BTN_NOME_BANCO}                          id=${prefixo_${ENV}}/nome_banco_text
${TRANSFERIR_TITULO_PIX}                              id=${prefixo_${ENV}}/tituloPixTextView
${TRANSFERIR_FAVORECIDO}                              id=${prefixo_${ENV}}/transferItemFavoredConstraint
${TRANSFERIR_SWITCH_RECORRÊNCIS}                      id=${prefixo_${ENV}}/recorrencia_switch
${TRANSFERIR_TEXTO_RECORRENCIA}                       id=${prefixo_${ENV}}/desc_recorrencia_text_view
${TRANSFERIR_BTN_LISTA_DE_PERIODOS}                   id=${prefixo_${ENV}}/periodo_transferencia
${TRANSFERIR_BTN_2_MESES}                             xpath=//android.widget.TextView[@text="2 meses"]                                                             
${TRANSFERIR_BTN_CONTINUAR_COM_PIX}                   xpath=//android.widget.Button[@text='Continuar via Pix']
${TRANSFERIR_BTN_CONTINUAR_COM_TRANSFERENCIA}         xpath=//android.widget.TextView[@text='Continuar via Transferência']
${TRANSFERIR_BTN_AGENDAR_TRANSFERENCIA}               id=${prefixo_${ENV}}/agendar_button
${TRANSFERIR_BTN_TOKEN_CONTINUAR}                     xpath=//android.widget.Button[@text='Continuar']
${TRANSFERIR_CAMPO_VALOR}                             id=${prefixo_${ENV}}/valor_aplicar_inputedittext
${TRANSFERIR_BTN_CONFIRMAR_TRANSF}                    id=${prefixo_${ENV}}/confirmar_transferencia_button
${TRANSFERIR_FAVORECIDO_THALES}                       xpath=//android.widget.TextView[@text='Thalez Novo' and @resource-id='${prefixo_${ENV}}/transferItemFavoredNameTextView']
${TRANSFERIR_BTN_PROXIMO}                             id=${prefixo_${ENV}}/transferItemFavoredNextImageView 
${TRANSFERIR_FAVORECIDO_OUTRA_TITU}                   xpath=//android.widget.TextView[@text='Outra Titularidade' and @resource-id='${prefixo_${ENV}}/transferItemFavoredNameTextView']
${TRANSFERIR_FAVORECIDO_CONTA_PAG}                    xpath=//android.widget.TextView[@text='Conta Pagamento' and @resource-id='${prefixo_${ENV}}/transferItemFavoredNameTextView']
${TRANSFERIR_LABEL_BANCO1}                            xpath=(//android.widget.TextView[@resource-id='${prefixo_qa}/nome_banco_text'])[1]
${TRANSFERIR_TXT_DIGITE_SENHA}                        xpath=//android.widget.TextView[@text='Digite a senha']
${TRANSFERIR_TXT_TRANSF_SUCESSO}                      xpath=//android.widget.TextView[contains(@text,'Transferência realizada com sucesso')]
${TRANSFERIR_TXT_AGENDAMENTO_SUCESSO}                 xpath=//android.widget.TextView[contains(@text,'Agendamento realizado com sucesso')]
${TRANSFERIR_TXT_HORA_TRANSF}                         xpath=(//android.widget.TextView[contains(@text,"Data e hora"])//following-sibling::android.widget.TextView)
${TRANSFERIR_DATA_FUTURA}                             xpath=(//android.widget.CheckedTextView[@enabled='true'])[1]
${TRANSFERIR_TXT_VIEW_FAVORECIDO}                     xpath=//android.widget.LinearLayout/androidx.recyclerview.widget.RecyclerView/android.view.ViewGroup[1]/android.widget.TextView
${TRANSFERIR_BTN_TOP_FECHAR}                          id=${prefixo_${ENV}}/fechar_image_view
${TRANSFERIR_BTN_TRANSFERIR_HOJE}                     id=${prefixo_${ENV}}/hoje_button
${TRANSFERIR_BTN_AGENDAR_TRANSF}                      id=${prefixo_${ENV}}/agendar_button
${TRANSFERIR_TXT_FAVORECIDO_DADOS_CONTA}              id=${prefixo_${ENV}}/constraint_layout_item_conta
${TRANSFERIR_TXT_VIEW_DE_FAVORECIDO}                  id=${prefixo_${ENV}}/nome_de_text_view
${TRANSFERIR_TXT_VIEW_PARA_FAVORECIDO}                id=${prefixo_${ENV}}/nome_para_text_view
${TRANSFERIR_BTN_NOVA_TRANSF}                         id=${prefixo_${ENV}}/realizar_nova_transferencia_button
${TRANSFERIR_BTN_CONTINUAR_TRANF}                     xpath=//android.widget.Button[@resource-id="br.com.bancobmg.bancodigital.qa:id/continuar_button"]
${TRANSFERIR_TXT_COMPROVANTE_TRANSFERENCIA}           id=${prefixo_${ENV}}/acessar_conta_text_view
${TRANSFERIR_INPUT_EDITAR_EMAIL}	                  id=${prefixo_${ENV}}/fixed_text_input_edit_text_alterar_favorecido_email
${TRANSFERIR_BTN_SALVAR}		                      id=${prefixo_${ENV}}/salvar_button
${TRANSFERIR_TXT_SUCESSO_EDICAO}	                  id=${prefixo_${ENV}}/titulo
${TRANSFERIR_TXT_CADASTRO_DUPLICADO}                  xpath=(//android.widget.TextView[contains(@text,'Diego Monteiro')])[3]
${TRANSFERENCIA_SETA_PROXIMO_MES}                     xpath=//android.widget.ImageView[@content-desc="Go to next"]
${TRANSFERENCIA_TXT_REPETIDA}                         id=br.com.bancobmg.bancodigital.qa:id/conteudo
${TRANSFERIR_BTN_HOJE}                                id=br.com.bancobmg.bancodigital.qa:id/continuar_button
${TRANSFERIR_SELECIONAR_FAVORITO}                     xpath=//android.view.ViewGroup[@content-desc="FAVORITO_Ana Alves"]
${TRANSFERIR_CLICAR_CONTATO}                          id=${prefixo_${ENV}}/constraint_layout_item_conta  
${TRANSFERIR_CONTINUAR_TRANSFERENCIA}                 id=${prefixo_${ENV}}/negativeButtonTextView
*** Keywords ***
Acessar Transferências da tela Home
    Clicar no botao                       ${TRANSFERIR_VIEW_HOME}
    Verificar se elemento está visível    ${TRANSFERIR_VIEW_HOME_TITLE}

Preencher dados bancários    #Tipo: Conta Corrente, Poupança, Pagamento    Titularidade: Mesma titularidade, Outra titularidade
    [Arguments]            ${tipo_conta}    ${agencia}    ${conta}    ${digito}    ${titularidade}
    Clicar no botao        ${TRANSFERIR_CAMPO_BANCO}
    Clicar no botao        ${TRANSFERIR_BANCO_DO_BRASIL}
    Inserir texto          ${TRANSFERIR_CAMPO_AGENCIA}           ${agencia}
    Inserir texto          ${TRANSFERIR_CAMPO_CONTA}             ${conta}
    Inserir texto          ${TRANSFERIR_CAMPO_DIGITO}            ${digito}
    Clicar no botao        ${TRANSFERIR_CAMPO_TITULARIDADE}
    Clicar no botao        xpath=//android.widget.TextView[@text="${titularidade}"]

Preencher dados bancários BMG   #Tipo: Conta Corrente, Poupança, Pagamento    Titularidade: Mesma titularidade, Outra titularidade
    [Arguments]            ${tipo_conta}    ${agencia}    ${conta}    ${digito}    ${titularidade}
    Clicar no botao        ${TRANSFERIR_CAMPO_BANCO}
    Clicar no botao        ${TRANSFERIR_CAMPO_PESQUISAR}
    Input Text             ${TRANSFERIR_CAMPO_PESQUISAR}    Banco BMG
    Clicar no botao        ${TRANSFERIR_TEXT_BANCOBMG}
    Inserir texto          ${TRANSFERIR_CAMPO_AGENCIA}           ${agencia}
    Inserir texto          ${TRANSFERIR_CAMPO_CONTA}             ${conta}
    Inserir texto          ${TRANSFERIR_CAMPO_DIGITO}            ${digito}
    Clicar no botao        ${TRANSFERIR_CAMPO_TIPO_CONTA}
    Clicar no botao        xpath=//android.widget.TextView[@text="${tipo_conta}"]

Preencher dados bancários outra conta
    [Arguments]            ${banco}    ${agencia}    ${conta}    ${digito}
    Clicar no botao        ${TRANSFERIR_CAMPO_BANCO}
    Sleep    1s
    Inserir texto          ${TRANSFERIR_CAMPO_PESQUISAR}         ${banco}
    Wait Until Element Is Visible              //android.widget.TextView[contains(@text,'${banco}')]    ${TIMEOUT} 
    Click Element          //android.widget.TextView[contains(@text,'${banco}')]
    Inserir texto          ${TRANSFERIR_CAMPO_AGENCIA}           ${agencia}
    Inserir texto          ${TRANSFERIR_CAMPO_CONTA}             ${conta}
    Inserir texto          ${TRANSFERIR_CAMPO_DIGITO}            ${digito}
    Swipe para baixo
    Clicar no botao        ${TRANSFERIR_BTN_CONTINUAR}

Selecionar o favorecido 
    [Arguments]    ${favorecido}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDOS}
    Verificar se elemento está visível    ${TRANSFERIR_BTN_FAVORECIDO}
    Swipe para validar elemento   50      80      50      20      1000    ${favorecido}
    Clicar no botao    ${favorecido}
    Clicar no botao    ${TRANSFERIR_LABEL_BANCO1}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_COM_TRANSFERENCIA}
    Clicar no botao    ${TRANSFERIR_BTN_HOJE}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}

Preencher dados outra titularidade
    [Arguments]            ${nome}          ${cpf_cnpj}          ${email}
    Inserir texto          ${TRANSFERIR_CAMPO_NOME}              ${nome}
    Inserir texto          ${TRANSFERIR_CAMPO_CPF_CNPJ}          ${cpf_cnpj}

Salva conta para futuras transferências
    Clicar no botao    ${TRANSFERIR_SWITCH_SALVAR_FAVORECIDO}

Continuar transferência
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    
Continuar via transferência
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA}

Procurar por favorecido
    [Arguments]            ${favorecido}
    Inserir texto          ${TRANSFERIR_CAMPO_PESQUISAR}              ${favorecido}
    Sleep                  3
    Clicar no botao        ${TRANSFERIR_BTN_FAVORECIDO}

Ver favorecido
    [Arguments]             ${nome}    ${cpf_cnpj}    ${agencia}    ${conta}    ${digito}    
    Validar mensagem        ${nome}
    Validar mensagem        ${cpf_cnpj}
    Validar mensagem        Ag: ${agencia}
    Validar mensagem        C/c ${conta}-${digito}

Ver dados de confirmacao de transferência
    [Arguments]             ${nome}    ${cpf_cnpj}    ${agencia}    ${conta}    ${digito}
    Validar mensagem        ${nome}
    Validar mensagem        ${cpf_cnpj}
    Validar mensagem        ${agencia}
    Validar mensagem        ${conta} - ${digito}

Inserir valor aleatório e finalizar transferência
    ${valor}=    Numerify    text=#,##
    ${valor}=    Set Variable    1${valor}
    Set Global Variable    ${valor}
    Inserir texto    ${TRANSFERIR_CAMPO_VALOR}    ${valor}
    Clicar no botao   ${TRANSFERIR_BTN_CONTINUAR}
    Swipe para baixo
    Clicar no botao   ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Wait Until Element Is Visible    ${TRANSFERIR_TXT_DIGITE_SENHA}
    Input Text Into Current Element    ${extrato.senha}

Inserir valor fixo e finalizar transferência
    Inserir texto          ${TRANSFERIR_CAMPO_VALOR}     ${seguranca.valor}
    Clicar no botao        ${TRANSFERIR_BTN_CONTINUAR}
    Swipe para baixo
    Clicar no botao        ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Clicar no botao        ${SEGURANCA_TXT_SENHA}
    Sleep    5
    Clicar no botao    ${SEGURANCA_BTN_1}
    Clicar no botao    ${SEGURANCA_BTN_5}
    Clicar no botao    ${SEGURANCA_BTN_9}
    Clicar no botao    ${SEGURANCA_BTN_3}

Transferir valor para outra conta de mesma titularidade   # PRECISA JÁ ESTAR COM TOKEN VALIDADO
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}     ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}

Transferir valor aleatório para outra conta do BMG
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}    ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários BMG    ${banco}    ${agencia}    ${conta}    ${digito}    ${titularidade}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Sleep    3
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
Transferir valor aleatório para favorecido de outro banco
    [Arguments]    ${favorecido}    ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDOS}
    Verificar se elemento está visível    ${TRANSFERIR_BTN_FAVORECIDO}
    Swipe para validar elemento   50      80      50      20      1000    ${favorecido}
    Clicar no botao    ${favorecido}
    Clicar no botao    ${TRANSFERIR_LABEL_BANCO1}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
    Clicar no botao    ${TRANSFERIR_BTN_HOJE}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Clicar no botao   ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token                
   
Transferir valor aleatório para outra conta    # PRECISA JÁ ESTAR COM TOKEN VALIDADO
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários outra conta    ${banco}    ${agencia}    ${conta}    ${digito}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor aleatório e finalizar transferência
    Verificar se elemento está visível com tempo de espera    ${TRANSFERIR_TXT_TRANSF_SUCESSO}    60s

Transferir valor fixo para outra conta    # PRECISA JÁ ESTAR COM TOKEN VALIDADO
    [Arguments]    ${banco}    ${agencia}    ${conta}    ${digito}
    Clicar no botao    ${TRANSFERIR_BTN_OUTRA_CONTA}
    Preencher dados bancários outra conta    ${banco}    ${agencia}    ${conta}    ${digito}
    Swipe para baixo
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor fixo e finalizar transferência

 Transferir valor aleatório para favorecido sem ativar o token
    [Arguments]    ${favorecido}    
    ${valor}=       Numerify    text=,##
    ${valor}=       Set Variable    1${valor}
    Set Global Variable     ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDOS}
    Verificar se elemento está visível    ${TRANSFERIR_BTN_FAVORECIDO}
    Swipe para validar elemento   50      80      50      20      1000    ${favorecido}
    Clicar no botao    ${favorecido}
    Clicar no botao    ${TRANSFERIR_LABEL_BANCO1}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
    Clicar no botao    ${TRANSFERIR_BTN_HOJE}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Swipe para baixo
    Clicar no botao   ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}                
    Adicionar senha Token   
    Verificar se elemento está visível com tempo de espera    ${TRANSFERIR_TXT_TRANSF_SUCESSO}    60s

Transferir valor aleatório para favorecido
    [Arguments]    ${favorecido}    ${valor}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDOS}
    Verificar se elemento está visível    ${TRANSFERIR_BTN_FAVORECIDO}
    Swipe para validar elemento   50      80      50      20      1000    ${favorecido}
    Clicar no botao    ${favorecido}
    Clicar no botao    ${TRANSFERIR_LABEL_BANCO1}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_VIA_TRANSFERENCIA}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
    Clicar no botao    ${TRANSFERIR_BTN_HOJE}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor transferencia                 ${TRANSFERIR_CAMPO_VALOR}           ${valor}
    Swipe para baixo
    Clicar no botao   ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}                
    Validar Token - SMS
    Clicar no botao                             ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token    
    Verificar se elemento está visível com tempo de espera    ${TRANSFERIR_TXT_TRANSF_SUCESSO}    60s

Agendar transferência com valor aleatório para favorecido
    [Arguments]    ${favorecido}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDOS}
    Clicar no botao    ${favorecido}
    Clicar no botao    ${TRANSFERIR_LABEL_BANCO1}
    Clicar no botao    ${TRANSFERIR_BTN_AGENDAR_TRANSF}
    Clicar no botao    ${TRANSFERIR_DATA_FUTURA}
    Clicar no botao    ${TRANSFERIR_BTN_CONTINUAR}
    Inserir valor aleatório e finalizar transferência
    Verificar se elemento está visível com tempo de espera    ${TRANSFERIR_TXT_AGENDAMENTO_SUCESSO}    60s

Pegar horário da Transferência    # Salvo na variável ${hora_transf}
    Swipe para baixo
    ${hora_transf}=    Get Element Attribute    ${TRANSFERIR_TXT_HORA_TRANSF}    text
    ${hora_transf}     Get Substring    ${hora_transf}    start=13    end=19
    Set Global Variable    ${hora_transf}

Voltar para home após concluir transferência
    Clicar no botao    ${TRANSFERIR_BTN_TOP_FECHAR}
    Verificar se elemento está visível    ${HOME_SALDO_CONTA}

Validar token durante transferência
    Adicionar senha Token
    Seguir para o codigo SMS
    Repeat Keyword                             6    Input Text Into Current Element            4
    Sleep    6
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Swipe para baixo
    Clicar no botao                            ${TRANSFERIR_BTN_TOKEN_CONTINUAR} 
    Sleep    5
    Clicar no botao    ${TRANSFERIR_BTN_CONFIRMAR_TRANSF}
    Adicionar senha Token

Selecionar data daqui uma semana
    [Arguments]            ${valor}
    Pegar data posterior    7
    ${day_only} =           Evaluate    datetime.datetime.strptime("${data_toda_posterior}", "%d/%m/%Y").day
    ${dia_atual} =           Evaluate    datetime.datetime.strptime("${current_date}", "%Y-%m-%d").day
    ${PROXIMO_MES}=     Set Variable If    ${day_only} <= ${dia_atual}   ${True}
    Set Test Variable    ${VALOR}             ${valor}
    IF   ${PROXIMO_MES} == ${True}
        Clicar no botao    ${TRANSFERENCIA_SETA_PROXIMO_MES}
        Clicar no botao                    xpath=//android.widget.CheckedTextView[@text='${day_only}']
    ELSE
        Clicar no botao                    xpath=//android.widget.CheckedTextView[@text='${day_only}']
    END
    Clicar no botao                    xpath=//android.widget.CheckedTextView[@text='${day_only}']
    FOR    ${INDEX}    IN RANGE    1    26
        ${CONTINUAR}=    Run Keyword And Return Status    Element Should Be Visible    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
        IF    '${CONTINUAR}' == '${true}'
            Click Element                      ${TRANSFERIR_BTN_CONTINUAR_TRANF}
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Wait Until Element Is Visible      ${TRANSFERIR_CAMPO_VALOR}
            Input Text                         ${TRANSFERIR_CAMPO_VALOR}                ${valor}
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Swipe para baixo
            Exit For Loop
        ELSE IF   '${CONTINUAR}' == '${false}'  
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Wait Until Element Is Visible      ${TRANSFERIR_CAMPO_VALOR}
            Input Text                         ${TRANSFERIR_CAMPO_VALOR}                ${valor}
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Swipe para baixo
        END
        END

Selecionar data daqui um mes
    [Arguments]            ${valor}
    Pegar data posterior    30
    Clicar no botao    ${TRANSFERENCIA_SETA_PROXIMO_MES}
    ${day_only} =           Evaluate    datetime.datetime.strptime("${data_toda_posterior}", "%d/%m/%Y").day
    ${dia_atual} =           Evaluate    datetime.datetime.strptime("${current_date}", "%Y-%m-%d").day
    ${PROXIMO_MES}=     Set Variable If    ${day_only} <= ${dia_atual}   ${True}
    Set Test Variable    ${VALOR}             ${valor}
    IF   ${PROXIMO_MES} == ${True}
        Clicar no botao                    xpath=//android.widget.CheckedTextView[@text='${day_only}']
    ELSE
        Clicar no botao                    xpath=//android.widget.CheckedTextView[@text='${day_only}']
    END
    Clicar no botao                    xpath=//android.widget.CheckedTextView[@text='${day_only}']
    FOR    ${INDEX}    IN RANGE    1    26
        ${CONTINUAR}=    Run Keyword And Return Status    Element Should Be Visible    ${TRANSFERIR_BTN_CONTINUAR_TRANF}
        IF    '${CONTINUAR}' == '${true}'
            Click Element                      ${TRANSFERIR_BTN_CONTINUAR_TRANF}
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Wait Until Element Is Visible      ${TRANSFERIR_CAMPO_VALOR}
            Input Text                         ${TRANSFERIR_CAMPO_VALOR}                ${valor}
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Swipe para baixo
            Exit For Loop
        ELSE IF   '${CONTINUAR}' == '${false}'
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Wait Until Element Is Visible      ${TRANSFERIR_CAMPO_VALOR}
            Input Text                         ${TRANSFERIR_CAMPO_VALOR}                ${valor}
            Clicar no botao                    ${TRANSFERIR_BTN_CONTINUAR}
            Swipe para baixo
        END
        END

Selecionar Repetir transferência
    Clicar no botao                    ${TRANSFERIR_SWITCH_RECORRÊNCIS}
    Clicar no botao                    ${TRANSFERIR_BTN_LISTA_DE_PERIODOS}
    Clicar no botao                    ${TRANSFERIR_BTN_2_MESES}                                         

Selecionar Favorecido
    [Arguments]            ${nome_favorecido}
    Verificar se elemento está visível       ${TRANSFERIR_CAMPO_PESQUISAR}
    ${nome_favorecido} =     Set Variable    xpath=//android.widget.TextView[@text='${nome_favorecido}' and @resource-id='${prefixo_${ENV}}/transferItemFavoredNameTextView']
    Clicar no botao        ${nome_favorecido}
    Clicar no botao        ${TRANSFERIR_TXT_FAVORECIDO_DADOS_CONTA}

Selecionar quando transferir
    [Arguments]            ${data}
    Clicar no botao        ${data}
    Clicar no botao        ${TRANSFERIR_BTN_CONTINUAR}

Inserir valor transferencia
    [Arguments]            ${elemento}      ${valor}
    Inserir texto          ${elemento}      ${valor}
    Clicar no botao        ${TRANSFERIR_BTN_CONTINUAR}
    Swipe para baixo

Editar favorecido
    [Arguments]    ${favorecido}
    Clicar no botao    ${TRANSFERIR_BTN_FAVORECIDOS}
    Clicar no botao    ${favorecido}
    Clicar no botao    ${TRANSFERIR_BTN_EDITAR_FAVORECIDO}
    ${email}=        Email
    Wait Until Element Is Visible    ${TRANSFERIR_INPUT_EDITAR_EMAIL}
    Clear Text		    ${TRANSFERIR_INPUT_EDITAR_EMAIL}
    Inserir texto	    ${TRANSFERIR_INPUT_EDITAR_EMAIL}	    ${email}
    Swipe para baixo
    Clicar no botao		${TRANSFERIR_BTN_SALVAR}

Cadastrar favorecido já existente
    [Arguments]                            ${tipo_conta}    ${titularidade}    ${cpf_cnpj}    ${nome}      ${email}            ${agencia}    ${conta}    ${digito}  
    Preencher dados bancários              ${tipo_conta}    ${agencia}         ${conta}       ${digito}    ${titularidade}
    Preencher dados outra titularidade     ${nome}          ${cpf_cnpj}        ${email}
    Swipe para baixo
    Salva conta para futuras transferências
    Continuar transferência
