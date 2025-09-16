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
@{MENU_INICIAL_FATURA}                       Limite do cartão não voltou    Pagar fatura     2ª via da fatura   Parcelamento da fatura    Alterar dia do vencimento    Pagar fatura antecipada    Historico de Compras    Menu principal    Finalizar
@{LISTA_VER_EXTRATO}                  Conta Corrente    Cartões    Investimentos    Cashback    Poupa Pra Mim    Cancelar
@{LISTA_TRANSFERIR}                   Transferir via TED    Transferir via PIX     Finalizar
${MINHA_CONTA_TXT_CONTA}              xpath=(//XCUIElementTypeStaticText[contains(@name,'Conta')][@visible="true"])
${MINHA_CONTA_TXT_CARTÕES}            xpath=(//XCUIElementTypeStaticText[contains(@name,'Cartões')][@visible="true"])
${MINHA_CONTA_TXT_INVESTIMENTOS}      xpath=(//XCUIElementTypeStaticText[contains(@name,'Investimento')][@visible="true"])
${MINHA_CONTA_TXT_QUERO_INVESTIR}     xpath=(//XCUIElementTypeStaticText[contains(@name,'Quero investir')][@visible="true"])
${MINHA_CONTA_TXT_ESPECIALISTA}       xpath=(//XCUIElementTypeStaticText[contains(@name,'Falar com especialista')][@visible="true"])
${MINHA_CONTA_TXT_SUPER_POUP}         xpath=(//XCUIElementTypeStaticText[contains(@name,'Super Poup Bmg')][@visible="true"])
${MINHA_CONTA_BTN_INVESTIR}           xpath=(//XCUIElementTypeStaticText[contains(@name,'Investir')][@visible="true"])
${DUDA_BTN_PRECISO_AJUDA}             xpath=(//XCUIElementTypeStaticText[@name="Preciso de Ajuda"][@visible="true"])
@{MENU_INICIAL_OPCOES}                Minha conta    Pix    Investir    Cancelamentos
@{MENU_INICIAL_OPCOES_FAQ}        Cancelar    Ler código de barras
@{MENU_INICIAL_OPCOES_POS_FAQ_COBRANCA_INDEVIDA}      Atendimento Whatsapp    Voltar ao menu principal    Finalizar
@{MENU_INICIAL_OPCOES_MINHA_CONTA}    Ver resumo da conta    Ver extrato da conta    Transferir     Pagar contas    Gerar boleto deposito   Cobrança indevida   Menu inicial
@{MENU_INICIAL_OPCOES_PIX}            Cadastrar chave       Ajustar limite Pix      Gerenciar chaves Pix        Cadastrar contato Pix       Enviar Pix      Receber Pix     Pagar com QR Code       Pix copia e cola          Compartilhar chave Pix        Pix Saque e Pix Troco       Cancelar agendamento Pix
@{MENU_INICIAL_OPCOES_POS_FAQ_DESBLOQUEAR_CARTAO}     Bloquear cartão     Desbloquear cartão      Menu inicial
${DUDA_BTN_GERAR_BOLETO_DEPOSITO}               xpath=//XCUIElementTypeStaticText[@name="Gerar boleto deposito"]
${DUDA_BTN_GERAR_BOLETO_20}                     id=btn_r$20,00
${DUDA_BTN_GERAR_BOLETO_50}                     id=btn_r$50,00
${DUDA_BTN_GERAR_BOLETO_100}                    id=btn_r$100,00
${DUDA_BTN_GERAR_BOLETO_200}                    id=btn_r$200,00
${DUDA_BTN_GERAR_BOLETO_CANCELAR}               id=btn_cancelar