*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_SAQUE_BTN_PULAR}		                        id=${prefixo_qa}/jump_button
${DUDA_SAQUE_BTN_BUSCAR_CAIXA_ELETRONICO}			xpath=//android.widget.TextView[@text="Buscar caixa eletrônico"]
${DUDA_SAQUE_BTN_SOLICITAR_CARTAO_APP}			    xpath=//android.widget.TextView[@text="Solicitar saque pelo app"]
${DUDA_SAQUE_BTN_ENCONTRAR_CAIXA_24_HORAS}			xpath=//android.widget.TextView[@text="Encontrar Banco 24Horas"]

*** Keywords ***
Fechar Modal Saque pelo App
    ${popup}        Run Keyword And Return Status    Wait Until Element Is Visible    ${DUDA_SAQUE_BTN_PULAR}      timeout=15
    IF    ${popup}
        Clicar no botao    ${DUDA_SAQUE_BTN_PULAR}
    END