*** Settings ***
Resource    base.robot


*** Variables ***
${URL}                                  id=com.android.chrome:id/url_bar
${DATA_MENOR_QUE_ATUAL}                  ${EMPTY}
${MENU_NAV_BAR}                          xpath=//android.widget.ScrollView
${APP_FECHAR_PERMISSOES}                 id=${prefixo_qa}/imageViewBottomSheetPermissionsAppClose
${INPUT_ELEM_TOKEN1}                     id=${prefixo_${ENV}}/digito_1
${INPUT_ELEM_TOKEN2}                     id=${prefixo_${ENV}}/digito_2
${INPUT_ELEM_TOKEN3}                     id=${prefixo_${ENV}}/digito_3
${INPUT_ELEM_TOKEN4}                     id=${prefixo_${ENV}}/digito_4
${INPUT_ELEM_TOKEN5}                     id=${prefixo_${ENV}}/digito_5
${INPUT_ELEM_TOKEN6}                     id=${prefixo_${ENV}}/digito_6   
${INPUT_ELEM_TOKEN7}                     id=${prefixo_${ENV}}/digito_7   


*** Keywords ***
Dado que estou na tela de login do Meu BMG
    Abrir a tela de login

#### QUANDO
Inserir token SMS
    [Arguments]   ${token}  
    Wait Until Element Is Visible     ${INPUT_ELEM_TOKEN1}     ${TIMEOUT}
    clicar no botao                   ${INPUT_ELEM_TOKEN1} 
    Input Text                        ${INPUT_ELEM_TOKEN1}     ${token}
    Input Text                        ${INPUT_ELEM_TOKEN2}     ${token}
    Input Text                        ${INPUT_ELEM_TOKEN3}     ${token}
    Input Text                        ${INPUT_ELEM_TOKEN4}     ${token}
    Input Text                        ${INPUT_ELEM_TOKEN5}     ${token}
    Input Text                        ${INPUT_ELEM_TOKEN6}     ${token}
    ${elemento}                       BUTTON_BY_TEXT           Continuar
    Clicar no botao                   ${elemento}

Quando insiro meus dados corretamente
    [Arguments]    ${cpf}    ${senha}
    Fazer login    ${cpf}    ${senha}
    Seguir para a home

Quando insiro meus dados
    [Arguments]    ${cpf}    ${senha}
    Fazer login    ${cpf}    ${senha}

Adicionar senha
    [Arguments]    ${senha}
    Verificar se elemento está visível    ${PIX_LBL_SENHA}
    Input Text    ${PIX_LBL_SENHA}    ${senha}

Então devo visualizar a mensagem
    [Arguments]    ${mensagem}
    Verificar se o texto está visível    ${mensagem}

Então vejo os detalhes na tela
    [Arguments]    ${detalhes}
    Verificar se o texto está visível    ${detalhes}

Então vejo o botão com o texto "${texto_botao}"
    Verificar se o texto está visível    ${texto_botao}

E visualizo a mensagem
    [Arguments]    ${mensagem}
    Wait Until Page Contains    ${mensagem}    timeout=${TIMEOUT}
    Page Should Contain Text    ${mensagem}

Então não devo visualizar a mensagem
    [Arguments]    ${mensagem}
    Wait Until Element Is Visible    ${DUDA_ICONE}
    Page Should Not Contain Text    ${mensagem}

Quando clico nos botões
    [Arguments]    ${botao1}    ${botao2}
    Quando clico no botão    ${botao1}
    Quando clico no botão    ${botao2}

Exibir duda
    [Arguments]    ${cpf}    ${senha}
    Open App
    Fechar permissoes app
    Fazer login    ${cpf}    ${senha}
    Seguir para a home
    Acessar duda

Exibir home
    [Arguments]    ${cpf}    ${senha}
    Open App
    Fechar permissoes app
    Fazer login    ${cpf}    ${senha}
    Seguir para a home

Logar no app
    [Arguments]    ${cpf}    ${senha}
    Abrir a tela de login
    Fazer login    ${cpf}    ${senha}
    Seguir para a home
    Validar que estou logado

validar modal
    [Arguments]    ${elemento}    ${mensagem}
    Wait Until Element Is Visible    ${elemento}
    Page Should Contain Text    ${mensagem}

Então sou redirecionado para a url
    [Arguments]    ${site}
    Verificar se elemento está visível com tempo de espera    ${URL}    20s
    Element Should Contain Text    ${URL}    ${site}
    
Então sou redirecionado para a url conhecer parceiro
    [Arguments]    ${site}
    Sleep    10s
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_MASTERCARD_CONHECER_PARC}
    Verificar se elemento está visível com tempo de espera    ${URL}    20s
    Element Should Contain Text    ${URL}    ${site}
    
Então sou redirecionado para a url mastercard
    [Arguments]    ${site}
    Sleep    1
    Clicar no botao    ${DUDA_BTN_MASTERCARD_QUERO_PARTIC}
    Verificar se elemento está visível com tempo de espera    ${URL}    20s
    Element Should Contain Text    ${URL}    ${site}
    
Então sou redirecionado para a url lojas help
    [Arguments]    ${site}
    Clicar no botao    ${DUDA_BUSCAR_LOJAS_HELP}
    Verificar se elemento está visível com tempo de espera    ${URL}    20s
    Element Should Contain Text    ${URL}    ${site}

Então sou redirecionado para a url conhecer emprestimos
    [Arguments]    ${site}
    Sleep    3
    Clicar no botao    ${DUDA_BTN_CONHECER_EMPRESTIMOS}
    Verificar se elemento está visível com tempo de espera    ${URL}    20s
    Element Should Contain Text    ${URL}    ${site}

Então sou redirecionado para a url da loja virtual
    [Arguments]    ${site}
    Clicar no botao    ${DUDA_BTN_SAIBA_MAIS_LOJA_VIRTUAL}
    Verificar se elemento está visível com tempo de espera    ${URL}    20s
    Element Should Contain Text    ${URL}    ${site}

Verificar se elemento está visível
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}    ${TIMEOUT}
    Page Should Contain Element    ${elemento}

Verificar se elemento não é clicável
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}    15
    ${status}=    Get Element Attribute    ${elemento}    clickable
    Log    ${status}
    IF    '${status}' == 'true'    Fail

Verificar por texto se elemento está visível
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}    ${TIMEOUT}
    Page Should Contain Text    ${elemento}

Verificar se elemento não está visível
    [Arguments]    ${elemento}
    Page Should Not Contain Element    ${elemento}

Verificar se o texto está visível
    [Arguments]    ${text}
    Wait Until Page Contains    ${text}    40s
    Page Should Contain Text    ${text}

Clicar no botao
    [Arguments]    ${elemento}
    Wait Until Page Does Not Contain Element    ${PIX_BTN_TOKEN_LOADING}    timeout=${TIMEOUT}
    Wait Until Element Is Visible    ${elemento}    timeout=${TIMEOUT}
    Click Element    ${elemento}

Clicar no texto
    [Arguments]    ${texto}
    Wait Until Page Contains    ${texto}    timeout=${TIMEOUT}
    Click Text    ${texto}

Clicar no botao com sleep
    [Arguments]    ${elemento}    ${sleep}
    Wait Until Element Is Visible    ${elemento}
    Sleep    ${sleep}
    Click Element    ${elemento}

Clicar no elemento com tempo
    [Arguments]    ${elemento}    ${timer}
    Wait Until Element Is Visible    ${elemento}    ${timer}
    Click Element    ${elemento}

Clicar no elemento
    [Arguments]    ${elemento}
    Wait Until Page Does Not Contain Element    ${PIX_BTN_TOKEN_LOADING}    timeout=${TIMEOUT}
    Wait Until Element Is Visible    ${elemento}    timeout=${TIMEOUT}
    Click Element    ${elemento}

Então sou redirecionado para tela de Informe seu e CPF
    Wait Until Element Is Visible    ${LOGIN_INPUT_CPF}

################### DUDA

Abrir hint duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Click Element    ${localizador}

Fechar hint duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Click Element    ${localizador}

Clicar botão entendi duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Click Element    ${localizador}

Clicar botao x na duda
    [Arguments]    ${localizador}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Click Element    ${localizador}

Validar mensagem
    [Arguments]    ${mensagem}
    Wait Until Page Contains    ${mensagem}    60s
    Page Should Contain Text    ${mensagem}

Validar que não exibe a mensagem
    [Arguments]    ${mensagem}
    Wait Until Page Contains    ${mensagem}    ${TIMEOUT}
    Page Should Not Contain Text    ${mensagem}

Inserir texto
    [Arguments]    ${localizador}    ${text}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Input Text    ${localizador}    ${text}

Inserir texto no elemento selecionado
    [Arguments]    ${texto}
    Input Text Into Current Element    ${texto}

Swipe para baixo
    Sleep    3
    Do Swipe By Percent     50    70    50    10    1000

Swipe para validar elemento
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}    ${duration}    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent     ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe Up to element
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    2s
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent      50    70    50    20    
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe Down to element
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        Sleep    2s
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent    50    30    50    70
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe Up in specific element
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${element}  
    ${element_location}=    Get Element Location    ${element}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.7)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.3)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1

Swipe Down in specific element
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${element}  
    ${element_location}=    Get Element Location    ${element}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.3)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.5)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.7)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1

Swipe Up
    Do Swipe By Percent      50    70    50    10   
    
Swipe Down
    Do Swipe By Percent    50    10    50    70
 
Swipe rigth to element
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Swipe rigth to left
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe left to element
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Swipe left to rigth
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Swipe rigth to left
    Wait Until Element Is Visible    ${MENU_NAV_BAR}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${MENU_NAV_BAR}  
    ${element_location}=    Get Element Location    ${MENU_NAV_BAR}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.7)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.3)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1

Swipe left to rigth
    Wait Until Element Is Visible    ${MENU_NAV_BAR}     ${TIMEOUT}
    ${element_size}=    Get Element Size    ${MENU_NAV_BAR}  
    ${element_location}=    Get Element Location    ${MENU_NAV_BAR}  
    ${start_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.3)
    ${start_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    ${end_x}=    Evaluate    ${element_location['x']} + (${element_size['width']} * 0.7)
    ${end_y}=    Evaluate    ${element_location['y']} + (${element_size['height']} * 0.5)
    Swipe    ${start_x}    ${start_y}    ${end_x}    ${end_y}    500
    Sleep    1 

Limpar texto do campo
    [Arguments]    ${localizador}
    Wait Until Element Is Visible    ${localizador}    ${TIMEOUT}
    Clear Text    ${localizador}

clicar por posicao
    [Arguments]    ${positionX}    ${positionY}
    Click Element At Coordinates    ${positionX}    ${positionY}

Swipe para validar o texto na tela
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}    ${duration}    ${texto}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Page Should Contain Text    ${texto}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Do Swipe By Percent     ${start_x}    ${start_y}    ${end_x}    ${end_y}    duration=${duration}
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

escolher conta e logar
    [Arguments]    ${cpf}    ${senha}    ${elemento}
    Abrir a tela de login
    Fazer login    ${cpf}    ${senha}
    clicar no botao    ${LOGIN_BTN_FECHAR_MODAL}
    Clicar no botao    ${elemento}
    clicar no botao    ${LOGIN_BTN_AGORA_NAO}
    Fechar modal NPS
    Clicar no botao    ${BOLETO_SELECT_MINHA_CONTA}

escolher conta PJ e logar
    [Arguments]    ${cpf}    ${senha}    ${elemento}
    Abrir a tela de login
    Fazer login    ${cpf}    ${senha}
    clicar no botao    ${LOGIN_BTN_FECHAR_MODAL}
    Clicar no botao    ${elemento}
    clicar no botao    ${LOGIN_BTN_AGORA_NAO}
    Fechar modal NPS

Clicar até encontrar o elemento
    [Arguments]    ${elementoclicar}    ${elementoencontrar}
    FOR    ${INDEX}    IN RANGE    1    13
        ${STATUS}=    Run Keyword And Return Status    Page Should Contain Element    ${elementoencontrar}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Click Element    ${elementoclicar}
        END
    END
    IF    ${INDEX}>=13    Fail    Elemento Não encontrado.

Clicar até encontrar o elemento com quantidade
    [Arguments]    ${elementoclicar}    ${elementoencontrar}    ${qtd}
    FOR    ${INDEX}    IN RANGE    1    ${qtd}
        ${STATUS}=    Run Keyword And Return Status    Page Should Contain Element    ${elementoencontrar}
        IF    '${STATUS}' == '${true}'
            BREAK
        ELSE
            Click Element    ${elementoclicar}
        END
    END
    IF    ${INDEX}>${qtd}    Fail    Elemento Não encontrado.

clicar no botao hint
    clicar no botao    ${DUDA_BTN_HINT}

Clicar no botão até ele não estar mais visível
    [Arguments]    ${elemento}
    Wait Until Element Is Visible    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    16
        ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    '${STATUS}' == '${true}'
            Click Element    ${elemento}
            Sleep    1
        ELSE
            BREAK
        END
    END
    IF    ${INDEX}>=15    Fail    Elemento Não encontrado.

Validar mensagem com tempo de espera
    [Arguments]    ${mensagem}    ${tempo}
    Wait Until Page Contains    ${mensagem}    ${tempo}
    Page Should Contain Text    ${mensagem}

Verificar se elemento está visível com tempo de espera
    [Arguments]    ${elemento}    ${tempo}
    Wait Until Element Is Visible    ${elemento}    ${tempo}
    Page Should Contain Element    ${elemento}

Clicar no botão até elemento aparecer
    [Arguments]    ${botao}    ${elemento}
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
    WHILE    '${status}' == '${false}'    limit=15s    on_limit=fail    on_limit_message=Elemento não encontrado: ${elemento}
        ${status_botao}=    Run Keyword And Return Status    Element Should Be Visible    ${botao}
        IF    '${status_botao}' == '${true}'    Click Element    ${botao}
        ${status}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
    END
    Element Should Be Visible    ${elemento}

Clicar no botão até texto aparecer
    [Arguments]    ${botao}    ${texto}
    ${status}=    Run Keyword And Return Status    Text Should Be Visible    ${texto}
    WHILE    '${status}' == '${false}'    limit=15s    on_limit=fail    on_limit_message=Elemento não encontrado: ${elemento}
        ${status_botao}=    Run Keyword And Return Status    Element Should Be Visible    ${botao}
        IF    '${status_botao}' == '${true}'    Click Element    ${botao}
        ${status}=    Run Keyword And Return Status    Text Should Be Visible    ${texto}
    END
    Text Should Be Visible    ${texto}

Clicar no botão para seguir
    [Arguments]    ${botao1}    ${botao2}
    ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${botao1}
    IF    '${STATUS}' == '${true}'
        Sleep    Clicar no botao    ${botao1}
    ELSE
        Clicar no botao    ${botao2}
    END

Validar lista de valores possíveis
    [Arguments]    ${lista}
    Sleep    2
    ${total}=    Get Length    ${lista}
    Swipe para validar o texto na tela    90    87    10    87    1000    ${lista[0]}
    FOR    ${INDEX}    IN RANGE    1    ${total}
        Swipe para validar o texto na tela    70    90    10    90    1000    ${lista[${INDEX}]}
    END

Excluir chave pix
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na home do minhas chaves com token habilitado    ${cpf}    ${pix.senha}
    Quando seleciono uma chave pix
    E clico no botão para excluir chave    ${senha}

Logar no app validando Token SMS
    [Arguments]    ${cpf}    ${senha}
    Abrir a tela de login
    Fazer login    ${cpf}    ${senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Validar que estou logado

Logar no app validando Token SMS resumido
    [Arguments]    ${cpf}    ${senha}
    Abrir a tela de login
    Fazer login    ${cpf}    ${senha}
    Seguir para o token
    Inserir token SMS resumido
    Pular duda
    Validar que estou logado

Logar novamente no app e ativar o Token SMS
    [Arguments]    ${cpf}    ${senha}
    Abrir a tela de login
    Fazer login    ${cpf}    ${senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Validar que estou logado

Gerar QR code dinâmico
    [Arguments]    ${cpf}    ${senha}
    Dado que estou na home do Pix    ${cpf}    ${senha}
    Quando clico para realizar um QR Code dinâmico    ${pix.valor_pix_20}
    E preencho os dados do pagador    ${pix.nome_pagador_CT_159}    ${pix.cpf_ct159}
    Swipe Up
    Input Text    ${TRANSFERIR_CAMPO_CPF_CNPJ}    ${pix.descricao_qr_code}
    clicar no botao    ${PIX_BTN_FINALIZAR_GERAR_QRCODE}
    sleep    5
    Swipe Up
    Clicar no botao    ${BTN_TXT_VIEW_COPIAR_CODIGO}

Fechar o teclado virtual
    Clicar no botao    ${PIX_IMG_VIEW_FECHAR_TECLADO}

Sair do app
    Clicar no botao        ${HOME_BTN_MENU}
    Sleep    5
    Swipe Up to element    ${HOME_BTN_SAIR_DO_APP}
    Clicar no botao        ${HOME_BTN_SAIR_DO_APP}

Cadastrar chave pix do utilizando token via base de dados
    [Arguments]    ${Chave_Pix}
    Verificar se elemento está visível    ${LOGIN_INPUT_SMS1}
    ${token_valido}=    Execute Query    ${Chave_Pix}
    ${token_string}=    Set Variable    ${token_valido[0]}
    ${token_final}=    Remove String    ${token_string}    [    (    '    ,    )    ]
    ${digito_1}=    Set Variable    ${token_final}[0]
    ${digito_2}=    Set Variable    ${token_final}[1]
    ${digito_3}=    Set Variable    ${token_final}[2]
    ${digito_4}=    Set Variable    ${token_final}[3]
    ${digito_5}=    Set Variable    ${token_final}[4]
    ${digito_6}=    Set Variable    ${token_final}[5]
    Inserir texto    ${LOGIN_INPUT_SMS1}    ${digito_1}
    Inserir texto    ${LOGIN_INPUT_SMS2}    ${digito_2}
    Inserir texto    ${LOGIN_INPUT_SMS3}    ${digito_3}
    Inserir texto    ${LOGIN_INPUT_SMS4}    ${digito_4}
    Inserir texto    ${LOGIN_INPUT_SMS5}    ${digito_5}
    Inserir texto    ${LOGIN_INPUT_SMS6}    ${digito_6}
    Clicar no botao    ${PIX_BTN_CONTINUAR_REVISAO_NEXT}
    E visualizo a mensagem    ${mensagem.chave_pix_cadastrada_sucesso}

Fechar permissoes app 
    FOR    ${INDEX}    IN RANGE    1    26
        ${FECHAR}=    Run Keyword And Return Status    Element Should Be Visible    ${POPUP_BTN_FECHAR}
        ${ENTRAR}=    Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_ENTRAR}
        IF    '${FECHAR}' == '${true}'
            Click Element     ${POPUP_BTN_FECHAR}
            Exit For Loop
        ELSE IF    '${ENTRAR}' == '${true}'
            Exit For Loop
        ELSE
            Run Keyword If    ${INDEX}>=25    Fail    Elemento Não encontrado.
        END
    END

Fechar modal NPS
    FOR    ${INDEX}    IN RANGE    1    31
        Sleep          0.5s
        ${NPS}=        Run Keyword And Return Status    Element Should Be Enabled        ${LOGIN_BTN_FECHAR_MODAL_NPS}
        ${DUDA}=       Run Keyword And Return Status    Element Should Be Visible        ${HOME_BTN_PULAR_DUDA}
        IF    '${NPS}' == '${true}'
            Click Element     ${LOGIN_BTN_FECHAR_MODAL_NPS}
            FOR    ${INDEX}    IN RANGE    1    11
                Sleep          0.2s
                ${DUDA}=       Run Keyword And Return Status    Element Should Be Visible    ${HOME_BTN_PULAR_DUDA}
                ${HOME}=       Run Keyword And Return Status    Element Should Be Visible    ${HOME_SALDO_CONTA}
                IF    '${DUDA}' == '${true}'
                    Click Element    ${HOME_BTN_PULAR_DUDA}
                    Exit For Loop
                ELSE IF    '${HOME}' == '${true}'
                    Exit For Loop
                END
            END
            IF    '${HOME}' == '${true}'
                Exit For Loop
                END
        ELSE IF    '${DUDA}' == '${true}'
            Click Element    ${HOME_BTN_PULAR_DUDA}
            FOR    ${INDEX}    IN RANGE    1    11
                Sleep          0.2s
                ${NPS}=        Run Keyword And Return Status    Element Should Be Visible    ${LOGIN_BTN_FECHAR_MODAL_NPS}
                ${HOME}=       Run Keyword And Return Status    Element Should Be Visible    ${HOME_SALDO_CONTA}
                IF    '${NPS}' == '${true}'
                    Click Element    ${LOGIN_BTN_FECHAR_MODAL_NPS}
                    Exit For Loop
                ELSE IF    '${HOME}' == '${true}'
                    Exit For Loop
                END
            END
            IF    '${HOME}' == '${true}'
                Exit For Loop
                END
        END
    END
    Element Should Be Visible    ${HOME_SALDO_CONTA}

Pegar próximo dia útil
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    IF         ${current_weekday} == 5
        ${days_to_add}=    Set Variable    3
    ELSE IF    ${current_weekday} == 6
        ${days_to_add}=    Set Variable    2
    ELSE
        ${days_to_add}=    Set Variable    1
    END
    ${next_date}=      Add Time To Date    ${current_date}    ${days_to_add} days
    ${next_weekday}=   Convert Date    ${next_date}    result_format=%Y-%m-%d
    [Return]    ${next_weekday}

Pegar próximo dois dias uteis
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    IF         ${current_weekday} == 5
        ${days_to_add}=    Set Variable    3
    ELSE IF    ${current_weekday} == 6
        ${days_to_add}=    Set Variable    2
    ELSE
        ${days_to_add}=    Set Variable    2
    END
    ${next_date}=      Add Time To Date    ${current_date}    ${days_to_add} days
    ${next_weekday}=   Convert Date    ${next_date}    result_format=%Y-%m-%d
    [Return]    ${next_weekday}

Pegar próximo final de semana
    ${current_date}=        Get Current Date
    ${current_weekday}=     Convert Date    ${current_date}    result_format=%w
    ${days_to_add}=         Evaluate    6 - int(${current_weekday})
    ${next_date}=           Add Time To Date    ${current_date}    ${days_to_add} days
    ${next_weekend}=        Convert Date    ${next_date}    result_format=%Y-%m-%d
    [Return]    ${next_weekend}

Formatar mês pra português
    [Arguments]             ${data_aaaa_mm_dd}
    ${ano} =     Convert Date        ${data_aaaa_mm_dd}    result_format=%Y
    ${mes} =     Convert Date        ${data_aaaa_mm_dd}    result_format=%m
    ${mes}       Evaluate            "${mes}".lstrip("0") 
    ${dia} =     Convert Date        ${data_aaaa_mm_dd}    result_format=%d
    IF    '${mes}' == '1'
        ${mes_pt}=    Set Variable    janeiro
    ELSE IF    '${mes}' == '2'
        ${mes_pt}=    Set Variable    fevereiro
    ELSE IF    '${mes}' == '3'
        ${mes_pt}=    Set Variable    março
    ELSE IF    '${mes}' == '4'
        ${mes_pt}=    Set Variable    abril
    ELSE IF    '${mes}' == '5'
        ${mes_pt}=    Set Variable    maio
    ELSE IF    '${mes}' == '6'
        ${mes_pt}=    Set Variable    junho
    ELSE IF    '${mes}' == '7'
        ${mes_pt}=    Set Variable    julho
    ELSE IF    '${mes}' == '8'
        ${mes_pt}=    Set Variable    agosto
    ELSE IF    '${mes}' == '9'
        ${mes_pt}=    Set Variable    setembro
    ELSE IF    '${mes}' == '10'
        ${mes_pt}=    Set Variable    outubro
    ELSE IF    '${mes}' == '11'
        ${mes_pt}=    Set Variable    novembro
    ELSE IF    '${mes}' == '12'
        ${mes_pt}=    Set Variable    dezembro
    END
    [Return]                ${dia} ${mes_pt} ${ano}

Formatar mês e ano
    [Arguments]             ${data_aaaa_mm_dd}
    ${ano} =     Convert Date        ${data_aaaa_mm_dd}    result_format=%Y
    ${mes} =     Convert Date        ${data_aaaa_mm_dd}    result_format=%m
    ${mes}       Evaluate            "${mes}".lstrip("0") 
    ${dia} =     Convert Date        ${data_aaaa_mm_dd}    result_format=%d
    ${dia}       Evaluate            "${dia}".lstrip("0")
    Log                     ${dia}
    Set Global Variable     ${dia}
    IF    '${mes}' == '1'
        ${mes_pt}=    Set Variable    Janeiro ${ano}
    ELSE IF    '${mes}' == '2'
        ${mes_pt}=    Set Variable    Fevereiro ${ano}
    ELSE IF    '${mes}' == '3'
        ${mes_pt}=    Set Variable    Março ${ano}
    ELSE IF    '${mes}' == '4'
        ${mes_pt}=    Set Variable    Abril ${ano}
    ELSE IF    '${mes}' == '5'
        ${mes_pt}=    Set Variable    Maio ${ano}
    ELSE IF    '${mes}' == '6'
        ${mes_pt}=    Set Variable    Junho ${ano}
    ELSE IF    '${mes}' == '7'
        ${mes_pt}=    Set Variable    Julho ${ano}
    ELSE IF    '${mes}' == '8'
        ${mes_pt}=    Set Variable    Agosto ${ano}
    ELSE IF    '${mes}' == '9'
        ${mes_pt}=    Set Variable    Setembro ${ano}
    ELSE IF    '${mes}' == '10'
        ${mes_pt}=    Set Variable    Outubro ${ano}
    ELSE IF    '${mes}' == '11'
        ${mes_pt}=    Set Variable    Novembro ${ano}
    ELSE IF    '${mes}' == '12'
        ${mes_pt}=    Set Variable    Dezembro ${ano}
    END
    [Return]                    ${mes_pt}


valida o cpf
    [Arguments]    ${cpf}
   ${status}=    Validar Cpf    ${cpf}
    IF    '${status}'=='${true}'
        Log To Console    CPF VALIDO
    ELSE
        Fail    CPF INVALIDO
    END

BUTTON_BY_TEXT    
    [Arguments]    ${text}
    [Return]    xpath=//android.widget.Button[contains(@text,'${text}')]
