*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_QUERO_INVESTIR}                        xpath=//android.widget.TextView[@text='Quero investir']
${DUDA_BTN_ESPECIALISTA_INVESTIR}                 xpath=//android.widget.TextView[@text='Falar com especialista']
${DUDA_BTN_SUPER_POUP}                            xpath=//android.widget.TextView[@text='Super Poup Bmg']
${DUDA_TITULO_TELA_INVESTIMENTO}                  xpath=//android.widget.TextView[@text='Investir']
${DUDA_BTN_FALAR_WHATSAPP}                        xpath=//android.widget.TextView[@text='Falar por WhatsApp']
${DUDA_TITULO_SUPER_POUP}                         xpath=//android.widget.TextView[@text='Simule a sua aplicação']
${DUDA_BTN_INICIAR_CONVERSA_WHATSAPP}             xpath=//android.view.View[@content-desc="Iniciar conversa"]
${DUDA_TXT_WHATSAPP_TRANSBORDO}                   xpath=//android.widget.TextView[@text='Oi Duda, vim do site e tenho uma dúvida.']
