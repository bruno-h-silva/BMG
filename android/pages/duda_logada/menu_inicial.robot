*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
@{LISTA_VER_EXTRATO}                         Conta Corrente    Cartões    Investimentos    Cashback    Poupa Pra Mim    Cancelar
@{LISTA_TRANSFERIR}                          Transferir via TED    Transferir via PIX     Finalizar
@{MENU_INICIAL_OPCOES}                       Minha conta    Pix    Investir    Cancelamentos
@{MENU_INICIAL_OPCOES_POS_FAQ}               Ler o código de barras    Cancelar
@{MENU_INICIAL_OPCOES_POS_FAQ_COBRANCA_INDEVIDA}      Atendimento Whatsapp    Voltar ao menu principal    Finalizar
@{MENU_INICIAL_OPCOES_FAQ_LIMITE_CARTAO}     Ver limite do cartão    Solicitar aumento de limite    Limite indisponível    Outros Limites    Menu inicial
@{MENU_INICIAL_OPCOES_CARTAO}                Ver extrato do cartão   Limite do cartão     Compra não reconhecida    Bloquear/desbloquear cartão    Rastreio de entrega   Pedir cartão adicional    Menu inicial
@{MENU_INICIAL_FATURA}                Limite do cartão não voltou    Pagar fatura    Código de barras    2ª via da fatura    Parcelamento da fatura    Alterar dia do vencimento    Pagar fatura antecipada    Histórico de Compras    Menu principal    Finalizar                 
@{LISTA_VER_EXTRATO}                  Conta Corrente    Cartões    Investimentos    Cashback    Poupa Pra Mim    Cancelar
@{LISTA_TRANSFERIR}                   Transferir via TED    Transferir via PIX     Finalizar
${MINHA_CONTA_TXT_CONTA}              xpath=//android.widget.TextView[contains(@text,'Conta')]
${MINHA_CONTA_TXT_CARTÕES}            xpath=//android.widget.TextView[contains(@text,'Cartões')]
${MINHA_CONTA_TXT_INVESTIMENTOS}      xpath=//android.widget.TextView[contains(@text,'Investimentos')]
${MINHA_CONTA_TXT_QUERO_INVESTIR}     xpath=//android.widget.TextView[contains(@text,'Quero investir')]
${MINHA_CONTA_TXT_ESPECIALISTA}       xpath=//android.widget.TextView[contains(@text,'Falar com especialista')]
${MINHA_CONTA_TXT_SUPER_POUP}         xpath=//android.widget.TextView[contains(@text,'Super Poup Bmg')]
${MINHA_CONTA_BTN_INVESTIR}           xpath=//android.widget.TextView[contains(@text,'Investir')]
@{MENU_INICIAL_OPCOES}                Minha conta    Pix    Investir    Cancelamentos
@{MENU_INICIAL_OPCOES_POS_FAQ}        Ler o código de barras    Cancelar
@{MENU_INICIAL_OPCOES_POS_FAQ_COBRANCA_INDEVIDA}      Atendimento Whatsapp    Voltar ao menu principal    Finalizar
@{MENU_INICIAL_OPCOES_MINHA_CONTA}    Ver resumo da conta    Ver extrato da conta    Transferir     Pagar contas    Gerar boleto deposito   Cobrança indevida   Menu inicial
@{MENU_INICIAL_OPCOES_PIX}            Cadastrar chave       Ajustar limite Pix      Gerenciar chaves Pix        Cadastrar contato Pix       Enviar Pix      Receber Pix     Pagar com QR Code       Pix copia e cola          Compartilhar chave Pix
@{MENU_INICIAL_OPCOES_POS_FAQ_DESBLOQUEAR_CARTAO}     Bloquear cartão     Desbloquear cartão      Menu inicial
${MINHA_CONTA_BTN_GERAR_BOLETO_DEPOSITO}            xpath=//android.widget.TextView[@text='Gerar boleto deposito']
${MINHA_CONTA_BTN_RASTREIO_ENTREGA}                 xpath=//android.widget.TextView[contains(@text,'Rastreio de entrega')]
@{LISTA_VALORES_BOLETO}    	R$20,00    	R$50,00    R$100,00    R$200,00    Cancelar
@{MENU_INICIAL_CARTAO_MULTI}                       id=${prefixo_qa}/constraintCardsAdapterClickAction
@{MENU_PRINCIPAL_COM_CARTAO}    Limite do cartão    Cartão    Fatura    Minha conta    Pix    Investir    Negociar Dívida    Cancelamentos

