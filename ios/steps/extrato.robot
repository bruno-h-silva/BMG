*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***

###DADO
Dado que o usuário fez uma transação
    [Arguments]    ${login}        ${senha}
    Dado que acesso o fluxo de recarga de celular com token	        ${login}        ${senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular                            ${recarga_celular.numero_celular}
    E seleciono o valor de "20" para recarga 
    E confirmo os dados da recarga "20"
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso
    E clico no botão ‘Consultar extrato’ 
    Pegar horário recarga celular
    Voltar para home após concluir recarga

Dado que o usuário fez um pagamento
    [Arguments]    ${login}    ${senha}
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia    ${login}    ${senha}
    Quando realizo um pagamento em dia
    Voltar para home após concluir pagamento

###QUANDO
Quando clicar "ver extrato"
    Validar que estou logado
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}

###E
E fazer uma pesquisa "PIX”
    [Arguments]    ${pesquisar}
    Filtrar extrato por Período               ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está presente       ${EXTRATO_LABEL_1}
    Input Text                                ${EXTRATO_INPUT_PESQUISAR}    ${pesquisar}      

E visualizo uma transação que tenha a seta " > " indicando que possui comprovante para ser exibido
    ${element}   Set Variable    xpath=//XCUIElementTypeButton[contains(@name,"${recarga_celular.numero_celular}")][1]
    Procurar elemento na tela    ${element}
    Click Element    ${element}

E filtrar por Data
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${EXTRATO_FILTRO_DATA}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

E filtro pela data "${data}""
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${EXTRATO_FILTRO_DATA}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

E seleciono o pagamento que agendei
    [Arguments]    ${dias}   
    Filtrar extrato por Período      ${dias}
    Filtra por mais recentes
    Clicar no elemento               ${EXTRATO_BTN_FUTURO}
    sleep   2
    Verificar se elemento está visível       ${PIX_VIEW_LANCAMENTOS} 

E seleciono o agendamento
    [Arguments]    ${dias}
    Filtrar extrato por Período      ${dias}
    Filtra por mais recentes
    Clicar no elemento               ${EXTRATO_BTN_FUTURO}
    Clicar no elemento               ${PIX_VIEW_AGENDADO}

E filtrar por Período de 7 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_7DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 7 dias - Saida
    Filtrar extrato por Período            ${EXTRATO_PERIODO_7DIAS}
    Clicar no botao                        ${EXTRATO_BTN_SAIDA}

E filtrar por Período de 7 dias - Futuro
    Filtrar extrato por Período            ${EXTRATO_PERIODO_7DIAS}
    Clicar no botao                        ${EXTRATO_BTN_FUTURO}

E filtrar por Período de 7 dias - Entrada
    Filtrar extrato por Período            ${EXTRATO_PERIODO_7DIAS}
    Clicar no botao                        ${EXTRATO_BTN_ENTRADA}

E filtrar por Período de 15 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_15DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 30 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_30DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 60 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_60DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 90 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_90DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 120 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_120DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 150 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_150DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E filtrar por Período de 180 dias - Tudo
    Filtrar extrato por Período            ${EXTRATO_PERIODO_180DIAS}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}

E volto para home
    ${elemento}    Set Variable    ${PIX_BTN_MINHA_CONTA_CONCLUSAO}
    FOR    ${INDEX}    IN RANGE    1    22
        Sleep    1s
        ${STATUS_1}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
        IF    ${INDEX}<10
            IF    '${STATUS_1}' == '${true}'
                Click Element    ${elemento}
                Exit For Loop
            ELSE
                Do Swipe By Percent      50    70    50    20  
            END
        END

        IF    ${INDEX}>=10
            ${elemento}    Set Variable    ${PIX_BTN_FECHAR_TELA_CHAVE_CRIADA}
            ${STATUS_2}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS_2}' == '${true}'
                Clicar no botao     ${elemento}
                Fechar pesquisa de satisfacao
                Clicar no botao     ${PIX_BTN_VOLTAR}
                Exit For Loop
            ELSE
                Do Swipe By Percent    50    20    50    70
            END
        END
    END
    Run Keyword If    ${INDEX}>=21    Fail    Elemento ${elemento} não encontrado.

###ENTAO
Então filtrar por Período e validar extrato
    Filtrar extrato por Período                     ${EXTRATO_PERIODO_7DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_15DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_60DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_30DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_90DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_120DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_150DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}
    Filtrar por novo Período                        ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está presente             ${EXTRATO_LABEL_1}

Então devo visualizar todos os lançamentos transacionais realizados
    [Arguments]    ${mensagem}
    Filtrar extrato por Período            ${EXTRATO_PERIODO_180DIAS}
    Sleep    5
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Clicar no elemento                     ${EXTRATO_BTN_ENTRADA}
    Sleep    5
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Clicar no elemento                     ${EXTRATO_BTN_SAIDA}
    Sleep    5
    Validar mensagem                       ${mensagem}
    Clicar no elemento                     ${EXTRATO_BTN_FUTURO}
    Validar mensagem                       ${mensagem}

Então o resultado será exibido conforme o preenchimento do filtro
    Verificar se elemento está visível    ${EXTRATO_TEXTVIEW_1_PIX}

Então clico nesta transação e o comprovante será exibido
    Verificar se elemento está visível    ${EXTRATO_COMPROVANTES}

Então o resultado será exibido conforme o filtro selecionado
    ${today}=    Get Current Date By Format    format=%d %b
    Log    ${today}
    Verificar se elemento está visível     xpath=//*[contains(@name,"${today}")]

Então o resultado da transferência será exibido conforme o filtro
    [Arguments]    ${nome}    ${valor}
    Verificar se elemento está visível    ${hora_recarga}
    Validar mensagem                      ${valor}
    validar mensagem                      ${nome}

Então o resultado da transferência será exibido conforme o filtro futuro
    [Arguments]    ${nome}    ${valor}
    Validar mensagem                      ${valor}
    validar mensagem                      ${nome}

Então sou direcionado para a tela de extrato da conta
    Verificar se elemento está visível    ${EXTRATO_LABEL_EXTRATO}

Então visualiza a transação realizada
    ${valor}=    Set Variable    //XCUIElementTypeStaticText[contains(@value,"${valor}")]
    Verificar se elemento está visível    ${valor}
