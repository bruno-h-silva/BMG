*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que acessei a home do cartão
    [Arguments]                              ${cpf}      ${senha}
    Logar no app                             ${cpf}      ${senha}
    Clicar no botao                          ${HOME_BTN_CARTAO}
    Validação home cartões

Dado que acessei a home do cartão com token SMS ativo
    [Arguments]                              ${cpf}      ${senha}
    Logar no app validando Token SMS         ${cpf}      ${senha}
    Clicar no botao                          ${HOME_BTN_CARTAO}
    Validação home cartões

Dado que estou na home de cartões com cartão ativo
    [Arguments]    ${cpf}    ${senha}    ${cvv}
    Logar no app validando Token CVV    ${cpf}    ${senha}    ${cvv}
    Acessar menu cartoes    
    
###QUANDO
Quando acessa a tela Meu Cashback
    Swipe para encontrar elemento    40    80    40    10    500    ${HOME_BTN_MEU_CASHBACK}

Quando estou na tela de cvv
    Verificar se elemento está visível com tempo de espera    ${CARTAO_SENHA_CARTAO}    60s
    Clicar no botao    ${CARTAO_SENHA_CARTAO}
    Verificar se elemento está visível    ${TELA_ALTERE_SENHA_CARTAO}
    Clicar no botao    ${CARTAO_BTN_VAMOS_COMECAR}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI_CVV}

Quando clicar no botão mais opções
    Verificar se elemento está visível com tempo de espera    ${CARTAO_BTN_MAIS_OPCOES}    60
    Swipe Up to element    ${CARTAO_BTN_MAIS_OPCOES} 
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}

Quando clicar no botão Senha do cartão
    Verificar se elemento está visível com tempo de espera    ${CARTAO_SENHA_CARTAO}    60s
    Clicar no botao    ${CARTAO_SENHA_CARTAO}    

Quando acesso a home de cartões
    Clicar no botao                          ${HOME_BTN_CARTAO}
    Validação home cartões
 
Quando preencho os dados e envio o formulário
    Verificar se elemento está visível    ${CARTAO_INPUT_NOME_COMPLETO}
    Inserir texto      ${CARTAO_INPUT_NOME_COMPLETO}    ${cartao.cadastro_cartao_adicional.nome_completo}
    Inserir texto      ${CARTAO_INPUT_DATA_NASCIMENTO}    ${cartao.cadastro_cartao_adicional.data_nascimento}
    Inserir texto      ${CARTAO_INPUT_CPF}    ${cartao.cadastro_cartao_adicional.cpf}
    Inserir texto      ${CARTAO_INPUT_NUMERO_CELULAR}    ${cartao.cadastro_cartao_adicional.numero_celular}
    Inserir texto      ${CARTAO_INPUT_EMAIL}    ${cartao.cadastro_cartao_adicional.email}
    Swipe para encontrar elemento            50    90    50      10     100      ${BTN_CONTINUAR_DEFINIR_LIMITE}
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_PERSONALIZACAO}
    Inserir texto      ${CARTAO_BTN_NOME_PERSONALIZACAO}    ${cartao.cadastro_cartao_adicional.nome_completo}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_PARA_ENTREGA}

Quando digito a senha eletronica incorreta
    E digita a senha errada

###E
E verifico se os dados do endereço mostrados na tela estão corretos
    Verificar se o texto está visível    ${cartao.cadastro_cartao_adicional.endereco_completo}

E clico em "Continuar pra senha eletronica"
    Clicar no botao    ${CARTAO_BTN_CONT_PARA_SENHA_ELETRONICA}

E acessa a tela Regulamentos
    Clicar no botao    ${HOME_CASHBACK_BTN_REGULAMENTOS}

E informo o cvv correto
    [Arguments]                           ${cvv}
    Input Text                            ${CARTAO_INPUT_CVV}     ${cvv}
    Clicar no botao                       ${CARTAO_BTN_CONTINUAR}

E informo o cvv incorreto
    [Arguments]                           ${cvv}
    Input Text                            ${CARTAO_INPUT_CVV}     ${cvv}
    Clicar no botao                       ${CARTAO_BTN_CONTINUAR}

E clico na opcao "${opcao}"
    ${element}=    ELEMENT_BY_TEXT    ${opcao}
    Swipe Up to element    ${element}
    Clicar no botao    ${element}

E clico nas opcoes
    [Arguments]    @{args}
    FOR    ${arg}    IN    @{args}
        E clico na opcao "${arg}"
    END
    
E informo o valor "${valor}" para a renda 
    Verificar se o texto está visível    R$
    ${element}=    ELEMENT_BY_TEXT    R$
    Input Text    ${element}    ${valor}
    Clicar no botao    ${BTN_OK}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR}

E clico em "Alterar vencimento"
    Clicar no botao    ${CARTAO_BTN_ALTERAR_VENCIMENTO}

E seleciono o cartão desejado
    Clicar no botao    ${CARTAO_SELECIONAR_CARTAO_ALTERAR_VENC}

E cliquei em mais opcoes
    Quando clicar no botão mais opções

E cliquei em Perda ou Roubo
    Verificar se elemento está visível    ${CARTAO_BTN_PERDA_ROUBO}
    Clicar no botao                       ${CARTAO_BTN_PERDA_ROUBO}

E selecionei o cartao perdido ou roubado
     Então selecionei o cartão que foi perdido ou roubado

E sigo o fluxo inserindo a senha eletrônica INCORRETA
    [Arguments]                           ${cvv}
    Verificar se elemento está visível    ${TELA_ALTERE_SENHA_CARTAO}
    Clicar no botao                       ${CARTAO_BTN_VAMOS_COMECAR}
    Clicar no botao                       ${CARTAO_BTN_OK_ENTENDI_CVV}
    Input Text                            ${CARTAO_INPUT_CVV}     ${cvv}
    Clicar no botao                       ${CARTAO_BTN_CONTINUAR}

E cliquei em cartão virtual
    Clicar no botao    ${CARTAO_BTN_CARTAO_VIRTUAL}

E cliquei em Meu CashBack
    Swipe para encontrar elemento    50   70    50    20    500    ${CARTAO_BTN_MEU_CASHBACK}

E acesso o fluxo de Cartão adicional
    E cliquei em mais opcoes
    Clicar no botao    ${CARTAO_BTN_CARTAO_ADICIONAL}
    Clicar no botao    ${CARTAO_BTN_SOLICITAR_CARTAO_ADICIONAL}    

E cliquei em gerar cartao virtual
    Clicar no botao    ${CARTAO_BTN_MAIS_OPCOES}
    Clicar no botao    ${CARTAO_BTN_GERAR_CARTAO_VIRTUAL}

E cliquei em ajustar limite
    Clicar no botao    ${CARTAO_BTN_AJUSTAR_LIMITE}

E ajusto o limite para um valor qualquer
    Clicar no botao                       ${CARTAO_SELECIONAR_CARTAO_AJUSTAR_LIMITE}
    Verificar se elemento está visível    ${CARTAO_INPUT_VALOR_LIMITE}
    Clear Text                            ${CARTAO_INPUT_VALOR_LIMITE}
    Inserir texto                         ${CARTAO_INPUT_VALOR_LIMITE}    ${transferencia.valor_3fator}
    Clicar no botao                       ${CARTAO_BTN_AJUSTAR_LIMITE_CONFIRMACAO}

###ENTAO
Então consegue visualizar o Regulamento e abrir o PDF
    Clicar no botao    ${HOME_CASHBACK_BTN_REGULAMENTO_PDF}
    Verificar se elemento está visível com tempo de espera    ${HOME_CASHBACK_PDF_REGULAMENTO}    60S

Então visualiza a tela do Meu CashBack com os lançamentos
    Pular walkthrough e validar o elemento    ${HOME_CASHBACK_TXT_A_RECEBER}
    Verificar se elemento está visível        ${CARTAO_TXT_TOTAL_JA_RECEBIDO}

Então serei direcionado a tela de troca de senha
    Validar mensagem         ${cartao.mensagem.alterar_senha_cartao}
    Clicar no botao          ${CARTAO_BTN_OK_ENTENDI}
    Validar mensagem         ${cartao.mensagem.criar_senha_4_digitos}

Então é exibido o menu "Opções do cartão" com as opções
    Validar listagem de opções na tela de cartões

Então serei direcionado a tela de explicação da troca de senha
    Verificar se elemento está visível    ${TELA_ALTERE_SENHA_CARTAO}

Então receberei a mensagem de CVV incorreto e as tentativas restantes
    Verificar se elemento está visível    ${CARTAO_TXT_MSG_CVV_INCORRETO}
    Validar mensagem         ${cartao.mensagem.cvv_tentativas}

Então clico em Perda ou Roubo
    Verificar se elemento está visível    ${CARTAO_BTN_PERDA_ROUBO}
    Clicar no botao                       ${CARTAO_BTN_PERDA_ROUBO}

Então é exibida a opção "${opcao}"
    ${elemento}=    ELEMENT_BY_TEXT    ${opcao}
    Swipe Up to element    ${elemento}  
    Verificar se o texto está visível   ${opcao}

Então sou levado para a tela com o texto
    [Arguments]    @{args}
    FOR    ${arg}    IN    @{args}
        Verificar se o texto está visível    ${arg}
    END


Então visualizo a cotacao após selecionar o dia
    ${condition}    Set Variable    ${true}
    ${elemento_procurado}=          ELEMENT_BY_TEXT    dezembro 2022
    WHILE    ${condition}    limit=100
        ${STATUS_ELEMENTO_PROCURADO}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento_procurado}
        ${STATUS_BTN_OK}=    Run Keyword And Return Status    Element Should Be Visible    ${BTN_OK}
        IF    '${STATUS_BTN_OK}' == '${true}'
            Clicar no botao    ${BTN_OK}
        END
        IF    '${STATUS_ELEMENTO_PROCURADO}' == '${true}'
            Do Swipe By Percent    5    50    95    50
            ${elemento}=          ELEMENT_BY_TEXT    28
            clicar no botao     ${elemento}
            Verificar se o texto está visível    US$1.00 Dólar americano é igual a R$
            ${condition}    Set Variable    ${false}
            BREAK
        ELSE
            Do Swipe By Percent    5    50    95    50
        END
    END

Então á apresentado a tela para alterar o vencimento
    Verificar se o texto está visível    Alterar vencimento

Então selecionei o cartão que foi perdido ou roubado
    E seleciono o cartão desejado

Então toco no botão para ir a próxima tela
    Verificar se elemento está visível    ${CARTAO_ACIONAMENTO_ROUBO_FURTO}
    Clicar no botao                       ${CARTAO_ACIONAMENTO_ROUBO_FURTO}
    Clicar no botao                       ${CARTAO_BTN_CONTINUAR_BLOQUEIO}

Então serei solicitado a ativar o token
    Digitar e redigitar senha - fluxo criar senha
    Verificar se elemento está visível    ${CARTAO_TXT_MSG_ATIVAR_TOKEN}

Então verifico que o botão "Perdi" está habilitado
    Verificar se elemento está visível    ${CARTAO_ACIONAMENTO_PERDI} 
    Element Should Be Enabled             ${CARTAO_ACIONAMENTO_PERDI}

Então vejo as informações do cartao virtual criado
    Inserir senha eletrônica
    Verificar se elemento está visível    ${CARTAO_TXT_NUMERO_CARTAO_VIRUTAL}
    Verificar se elemento está visível    ${CARTAO_TXT_CVV_CARTAO_VIRTUAL}
    Verificar se elemento está visível    ${CARTAO_TXT_VALIDADE_CARTAO_VIRTUAL}

Entao visualizo a tela do Meu CashBack no Empty State
    Verificar se elemento está visível    ${CARTAO_MODAL_MEU_CASHBACK}
    Verificar se elemento está visível    ${CARTAO_MODAL_TXT_MSG_CASHBACK}

Então vejo o cartão com o Status Em preparação
    Verificar se elemento está visível    ${CARTAO_MODAL_CARTAO_PREPARACAO}

Então é exibida uma tela para digitação da senha
    Verificar se elemento está visível    ${LOGIN_INPUT_SENHA}

Então receberei um pop-up com a mensagem de senha inválida
    Verificar se o texto está visível    ${cartao.mensagem.senha_invalida_ajustar_limite}

Então vejo o cartão com o Status Entregue
    Verificar se elemento está visível  ${CARTAO_TXT_CARTAO_ENTREGUE}

Então vejo o cartão com o Status Coletado
    Verificar se elemento está visível   ${CARTAO_TXT_CARTAO_COLETADO}
