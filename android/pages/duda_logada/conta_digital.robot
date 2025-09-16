*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***

${DUDA_CONTA_DIGITAL_BTN_VER_MINHA_CONTA} 		    xpath=//android.widget.TextView[@text="Ver minha conta"]
${DUDA_CONTA_DIGITAL_TEXT_INFORMACOES_CONTA}		id=${prefixo_${ENV}}/container_comprovante_constraint_layout
${DUDA_CONTA_GITIAL_TXT_VEJA_RESUMO}                xpath=//android.widget.TextView[@text='Veja o resumo que preparei para você:']

*** Keywords ***