*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***

###DADO
Dado que o usuário fez uma transação
    [Arguments]     ${cpf1}   
    Logar no app validando Token SMS    ${cpf1}    ${extrato.senha}
    Acessar Transferências da tela Home
    Transferir valor aleatório para favorecido sem ativar o token    ${TRANSFERIR_FAVORECIDO_THALES}
    Pegar horário da Transferência
    Voltar para home após concluir transferência

Dado que o usuário recebe uma transação
    [Arguments]     ${cpf1}    ${cpf2}    ${banco}    ${ag}    ${conta}    ${digito}
    Logar no app validando Token SMS    ${cpf1}    ${extrato.senha}
    Acessar Transferências da tela Home
    Transferir valor aleatório para outra conta    ${banco}    ${ag}    ${conta}    ${digito}
    Pegar horário da Transferência
    Voltar para home após concluir transferência
    Sair do app e entrar com outra conta    ${cpf2}    ${extrato.senha}
    Validar que estou logado

Dado que o usuário fez uma transação futura
    [Arguments]     ${cpf1} 
    Logar no app validando Token SMS    ${cpf1}    ${extrato.senha}
    Acessar Transferências da tela Home
    Agendar transferência com valor aleatório para favorecido    ${TRANSFERIR_FAVORECIDO_THALES}
    Voltar para home após concluir transferência

###QUANDO
Quando clicar "ver extrato"
    Validar que estou logado
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}

###E
E fazer uma pesquisa "PIX”
    [Arguments]    ${pesquisar}
    Filtrar extrato por Período               ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está visível        ${EXTRATO_LABEL_1}
    Input Text                                ${EXTRATO_INPUT_PESQUISAR}    ${pesquisar}      

E visualizo uma transação que tenha a seta " > " indicando que possui comprovante para ser exibido
    Filtrar extrato por Período            ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Swipe para encontrar elemento    50     50     50    10  1000    ${EXTRATO_SETA_COMPROVANTE}

E filtrar por Data
    Clicar no botao    ${EXTRATO_BTN_FILTRO}
    Clicar no botao    ${EXTRATO_FILTRO_DATA}
    Clicar até encontrar o elemento    ${EXTRATO_CALENDARIO_BTN_ANTERIOR}    ${EXTRATO_CALENDARIO_MES_JUN2023}
    Clicar no botao    ${EXTRATO_CALENDARIO_DIA12}
    Clicar no botao    ${EXTRATO_APLICAR_FILTRO}

E verifico se o agendamento foi cancelado
    [Arguments]    ${dias}
    Filtrar extrato por Período      ${dias}
    Filtra por mais recentes
    Clicar no elemento               ${EXTRATO_BTN_FUTURO}
    sleep   2

E seleciono o agendamento
    [Arguments]    ${dias}
    Filtrar extrato por Período      ${dias}
    Filtra por mais recentes
    Clicar no elemento               ${EXTRATO_BTN_FUTURO}
    Clicar no elemento               ${PIX_AGENDAMENTO_DO_PIX}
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

###ENTAO
Então filtrar por Período e validar extrato
    Filtrar extrato por Período            ${EXTRATO_PERIODO_7DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_15DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_30DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_60DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_90DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_120DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_150DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}

Então filtrar por Período data e validar extrato e validando entrada saida e futuro
    E filtrar por Data
    Clicar no botao                        ${EXTRATO_BTN_FUTURO}
    Clicar no botao                        ${EXTRATO_BTN_SAIDA}
    Clicar no botao                        ${EXTRATO_BTN_ENTRADA}
    Clicar no botao                        ${EXTRATO_BTN_TUDO}
    Filtrar extrato por Período            ${EXTRATO_PERIODO_7DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_15DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_30DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_60DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_90DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_120DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_150DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Filtrar por novo Período               ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}

Então devo visualizar todos os lançamentos transacionais realizados
    [Arguments]    ${mensagem}
    Filtrar extrato por Período            ${EXTRATO_PERIODO_180DIAS}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Clicar no elemento    ${EXTRATO_BTN_ENTRADA}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Clicar no elemento    ${EXTRATO_BTN_SAIDA}
    Verificar se elemento está visível     ${EXTRATO_LABEL_1}
    Clicar no elemento    ${EXTRATO_BTN_FUTURO}
    Validar mensagem    ${mensagem}

Então o resultado será exibido conforme o preenchimento do filtro
    Verificar se elemento está visível    ${EXTRATO_TEXTVIEW_1_PIX}

Então clico nesta transação e o comprovante será exibido
    Verificar se elemento está visível    ${EXTRATO_COMPROVANTES}

Então o resultado será exibido conforme o filtro selecionado
    Verificar se elemento está visível     ${EXTRATO_ENVIO_PIX_12JUN}

Então o resultado da transferência será exibido conforme o filtro
    ${hora_transf}    Set Variable    //android.widget.TextView[@text='${hora_transf}']
    ${valor}          Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Verificar se elemento está visível    ${hora_transf}
    Verificar se elemento está visível    ${EXTRATO_LABEL_TRANSF}
    Verificar se elemento está visível    ${valor}

Então o resultado da transferência será exibido conforme o filtro futuro
    Verificar se elemento está visível    ${EXTRATO_LABEL_1}
    ${valor}    Set Variable    //android.widget.TextView[contains(@text,'${valor}')]
    Swipe para validar elemento    50    90    50    20    2000    ${valor}
    Verificar se elemento está visível    ${EXTRATO_LABEL_TRANSF}