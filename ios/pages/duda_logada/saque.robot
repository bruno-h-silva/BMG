*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_SAQUE_BTN_PULAR}		                  id=${prefixo_${ENV}}/jump_button
${DUDA_SAQUE_BTN_BUSCAR_CAIXA_ELETRONICO}     xpath=(//XCUIElementTypeStaticText[@name="Buscar caixa eletrônico"])
${DUDA_SAQUE_BTN_SOLICITAR_CARTAO_APP}	      xpath=(//XCUIElementTypeStaticText[@name="Solicitar saque pelo app"][@visible="true"])
${DUDA_SAQUE_BTN_ENCONTRAR_CAIXA_24_HORAS}	  xpath=(//XCUIElementTypeStaticText[@name="Encontrar Banco 24Horas"][@visible="true"])
${DUDA_SAQUE_NOVO_JEITO_SACAR}                id=Um novo jeito de sacar dinheiro

*** Keywords ***
Fechar Modal Saque pelo App
    ${popup}        Run Keyword And Return Status    Wait Until Element Is Visible    ${DUDA_SAQUE_BTN_PULAR}      timeout=15
    IF    ${popup}
        Clicar no botao    ${DUDA_SAQUE_BTN_PULAR}
    END

    

