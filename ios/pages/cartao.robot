*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${HOME_BTN_CARTAO}                            xpath=//XCUIElementTypeStaticText[@name="Cartões"]
${CARTAO_BTN_MAIS_OPCOES}                     xpath=//XCUIElementTypeButton[(contains(@name,'Mais') and contains(@name,'Opções')) or (contains(@name,'Mais') and contains(@name,'opções'))]
${CARTAO_TXT_VALOR_MINIMO}                    xpath=//XCUIElementTypeStaticText[@name="Agora só falta o seu cartão"]
${CARTAO_SENHA_CARTAO}                        xpath=//XCUIElementTypeButton[@name="Senha do Cartão"]
${TELA_ALTERE_SENHA_CARTAO}                   xpath=//XCUIElementTypeStaticText[@name="Alterar senha do cartão"]
${CARTAO_BTN_VAMOS_COMECAR}                   xpath=//XCUIElementTypeStaticText[@name="Vamos começar"]
${CARTAO_BTN_OK_ENTENDI_CVV}                  xpath=//XCUIElementTypeStaticText[@name="Ok, entendi"]
${CARTAO_BTN_CONTINUAR}                       xpath=//XCUIElementTypeStaticText[contains(@name,"Continuar") or contains(@name,"continuar")]
${CARTAO_INPUT_CVV}                           xpath=(//XCUIElementTypeOther[@name="digito_1"])[1]  
${CARTAO_BTN_OK_ENTENDI}                      xpath=//XCUIElementTypeStaticText[@name="Ok, entendi"]
@{MENU_OPCOES_DO_CARTAO}                      Gerar cartão virtual     Recuperar senha         Débito automático     Alterar vencimento da fatura     Compras por aproximação     Compras online (cartão físico)     Perda ou roubo     Bloquear meu cartão     Ajustar limite     Solicitar aumento de limite     Cartão adicional     Cotação dólar     Avaliar a seção de cartões     Meu Cashback     Mastercard Surpreenda     Planos de benefícios 
${CARTAO_TXT_MSG_CVV_INCORRETO}               xpath=//XCUIElementTypeStaticText[@name="Tem algo de errado com o número informado"]
${CARTAO_BTN_PERDA_ROUBO}                     xpath=//XCUIElementTypeStaticText[@name="Perda ou roubo"]
${CARTAO_BTN_ALTERAR_VENCIMENTO}              xpath=//XCUIElementTypeStaticText[@name="Alterar vencimento da fatura"]
${CARTAO_SELECIONAR_CARTAO_ALTERAR_VENC}      xpath=//XCUIElementTypeStaticText[contains(@name,"Bmg Multi")]
${CARTAO_BTN_PERDI_ROUBARAM}                  xpath=//XCUIElementTypeStaticText[@name="Perdi/Roubaram meu cartão"]
${CARTAO_ACIONAMENTO_ROUBO_FURTO}             xpath=(//XCUIElementTypeButton[@name="btnAbrir"])[1]
${CARTAO_ACIONAMENTO_PERDI}                   xpath=(//XCUIElementTypeButton[@name="btnAbrir"])[2]
${CARTAO_BTN_CONTINUAR_BLOQUEIO}              xpath=//XCUIElementTypeStaticText[@name="Continuar"]
${CARTAO_BTN_CARTAO_VIRTUAL}                  xpath=//XCUIElementTypeButton[@name="Cartão Virtual"]
${CARTAO_BTN_MEU_CASHBACK}                    xpath=//XCUIElementTypeStaticText[@name="Meu Cashback"]
${CARTAO_TXT_MSG_SENHA_DIGITOS}               xpath=//XCUIElementTypeStaticText[@name="Crie uma senha de 4 números:"]
${CARTAO_TXT_REDIGITE_SUA_SENHA}              xpath=//XCUIElementTypeStaticText[@name="Redigite sua senha"]
${CARTAO_TXT_MSG_ATIVAR_TOKEN}                xpath=//XCUIElementTypeStaticText[@name="Ativar token"]
${CARTAO_BTN_1}                               xpath=//XCUIElementTypeKey[@name="1"]
${CARTAO_BTN_5}                               xpath=//XCUIElementTypeKey[@name="5"]
${CARTAO_BTN_9}                               xpath=//XCUIElementTypeKey[@name="9"]
${CARTAO_BTN_3}                               xpath=//XCUIElementTypeKey[@name="3"]
${CARTAO_TXT_NUMERO_CARTAO_VIRUTAL}           id=Cartão Virtual
${CARTAO_TXT_CVV_CARTAO_VIRTUAL}              id=CVV
${CARTAO_TXT_VALIDADE_CARTAO_VIRTUAL}         id=Validade
${CARTAO_MODAL_CARTAO_PREPARACAO}             xpath=//XCUIElementTypeStaticText[@name="Cartão em preparação"]
${CARTAO_MODAL_MEU_CASHBACK}                  xpath=//XCUIElementTypeStaticText[@name="Meu Cashback"]
${CARTAO_MODAL_TXT_MSG_CASHBACK}              xpath=//XCUIElementTypeStaticText[@name="Seus cashback vão aparecer aqui assim que você realizar qualquer compra no seu Cartão Bmg:"]
${CARTAO_BTN_CARTAO_ADICIONAL}                xpath=//XCUIElementTypeStaticText[@name="Cartão adicional"]
${CARTAO_BTN_SOLICITAR_CARTAO_ADICIONAL}      xpath=//XCUIElementTypeStaticText[@name="Solicitar cartão adicional"]
${CARTAO_INPUT_NOME_COMPLETO}                 xpath=//XCUIElementTypeTextField[@name="tf_nome_completo"]
${CARTAO_INPUT_DATA_NASCIMENTO}               xpath=//XCUIElementTypeTextField[@name="tf_data_de_nascimento"]
${CARTAO_INPUT_CPF}                           xpath=//XCUIElementTypeTextField[@name="tf_cpf"]
${CARTAO_INPUT_EMAIL}                         xpath=//XCUIElementTypeTextField[@name="tf_e-mail"]
${CARTAO_INPUT_NUMERO_CELULAR}                xpath=//XCUIElementTypeTextField[@name="tf_celular_com_ddd"]
${BTN_CONTINUAR_DEFINIR_LIMITE}               xpath=//XCUIElementTypeStaticText[@name="Continuar pra definição do limite"]
${CARTAO_BTN_CONTINUAR_PERSONALIZACAO}        xpath=//XCUIElementTypeStaticText[@name="Continuar pra personalização"]
${CARTAO_BTN_NOME_PERSONALIZACAO}             xpath=//XCUIElementTypeTextField[@value="Nome"]
${CARTAO_BTN_CONTINUAR_PARA_ENTREGA}          xpath=//XCUIElementTypeStaticText[@name="Continuar pra entrega"]
${CARTAO_BTN_CONT_PARA_SENHA_ELETRONICA}      xpath=//XCUIElementTypeStaticText[@name="Continuar pra senha eletrônica"]
${CARTAO_BTN_GERAR_CARTAO_VIRTUAL}            xpath=//XCUIElementTypeStaticText[@name="Gerar cartão virtual"]
${CARTAO_BTN_AJUSTAR_LIMITE}                  xpath=//XCUIElementTypeStaticText[@name="Ajustar limite"]
${CARTAO_SELECIONAR_CARTAO_AJUSTAR_LIMITE}    xpath=//XCUIElementTypeStaticText[contains(@name,"Limite:")]
${CARTAO_INPUT_VALOR_LIMITE}                  xpath=//XCUIElementTypeTextField[@name="tf_text_field"]
${CARTAO_SELECIONAR_CARTAO_AJUSTAR_LIMITE}    xpath=//XCUIElementTypeStaticText[contains(@name,"Limite:")]
${CARTAO_BTN_AJUSTAR_LIMITE_CONFIRMACAO}      xpath=(//XCUIElementTypeStaticText[@name="Ajustar limite"])[2]
${CARTAO_TXT_CARTAO_ENTREGUE}                 xpath=//XCUIElementTypeStaticText[@name="Seu cartão foi entregue"]
${CARTAO_TXT_CARTAO_COLETADO}                 xpath=//XCUIElementTypeStaticText[@name="Coletado pela transportadora"]
${CARTAO_TXT_TOTAL_JA_RECEBIDO}               xpath=//XCUIElementTypeStaticText[@name="Total já recebido"]

*** Keywords ***

Validação home cartões
    FOR    ${INDEX}    IN RANGE    1    90
        # Sleep          0.5s
            ${CARTAO_ATIVO}=     Run Keyword And Return Status    Page Should Contain Element      ${CARTAO_BTN_MAIS_OPCOES}
            ${CARTAO_OFF}=       Run Keyword And Return Status    Page Should Contain Element      ${CARTAO_TXT_VALOR_MINIMO}
            IF    '${CARTAO_ATIVO}' == '${true}'
                Exit For Loop
            ELSE IF    '${CARTAO_OFF}' == '${true}'
                Exit For Loop
            ELSE
                Run Keyword If    ${INDEX}>=90    Fail    Elemento Não encontrado.
            END
        END

Validar listagem de opções na tela de cartões
    FOR    ${texto}    IN    @{MENU_OPCOES_DO_CARTAO}
    Validar mensagem com Swipe         ${texto}
    END

Acessar menu cartoes
    Clicar no botao    ${HOME_BTN_CARTAO}

Digitar e redigitar senha - fluxo criar senha
    Clicar no botao    ${CARTAO_BTN_OK_ENTENDI}
    Verificar se elemento está visível    ${CARTAO_TXT_MSG_SENHA_DIGITOS}
    Clicar no botao    ${CARTAO_BTN_1}
    Clicar no botao    ${CARTAO_BTN_9}
    Clicar no botao    ${CARTAO_BTN_5}
    Clicar no botao    ${CARTAO_BTN_3}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_BLOQUEIO}
    Verificar se elemento está visível    ${CARTAO_TXT_REDIGITE_SUA_SENHA}
    Clicar no botao    ${CARTAO_BTN_1}
    Clicar no botao    ${CARTAO_BTN_9}
    Clicar no botao    ${CARTAO_BTN_5}
    Clicar no botao    ${CARTAO_BTN_3}
    Clicar no botao    ${CARTAO_BTN_CONTINUAR_BLOQUEIO}