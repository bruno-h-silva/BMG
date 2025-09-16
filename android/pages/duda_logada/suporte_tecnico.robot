*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_SUPORTE_PROBLEMAS_PIX}                              xpath=//android.widget.TextView[@text='Problemas com Pix']
${DUDA_SUPORTE_PROBLEMAS_APP}                              xpath=//android.widget.TextView[@text='Problemas com app']
${DUDA_SUPORTE_PROBLEMAS_PIX_FALAR_BMG}                    xpath=//android.widget.TextView[@text='Falar com o Bmg']
${DUDA_SUPORTE_PROBLEMAS_PIX_RECLAMACOES}                  xpath=//android.widget.TextView[@text='Reclamações']
${DUDA_SUPORTE_DICAS_SEGURANCA}                            xpath=//android.widget.TextView[@text='Dicas de segurança']
${DUDA_SUPORTE_FALAR_ATENDENTE}                            xpath=//android.widget.TextView[@text='Falar com atendente']
${DUDA_SUPORTE_ATENDIMENTO_PRESENCIAL}                     xpath=//android.widget.TextView[@text='Atendimento presencial']
${DUDA_SUPORTE_BUSCAR_AGENCIA}                             xpath=//android.widget.TextView[@text='Buscar por agência ou loja']