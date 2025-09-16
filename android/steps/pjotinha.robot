*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***
que acesso a tela "Meus Recebíveis"
    [Arguments]    ${cpf}    ${senha}
    Dado que cliente acessa o menu lateral conta PJ    ${cpf}    ${senha}
    Swipe Up to element    ${PJOTINHA_BTN_MEUS_RECEBIVEIS}
    Clicar no botao    ${PJOTINHA_BTN_MEUS_RECEBIVEIS}

clicar no botão "Ir para extrato"
    Wait Until Element Is Visible    ${PJOTINHA_BTN_MEUS_RECEBIVEIS_IR_PARA_EXTRATO}
    Clicar no botao    ${PJOTINHA_BTN_MEUS_RECEBIVEIS_IR_PARA_EXTRATO}

clico no primeiro ícone informativo "Meus Recebíveis"
    Wait Until Element Is Visible    ${PJOTINHA_BTN_MEUS_RECEBIVEIS_HINT}
    Clicar no botao    ${PJOTINHA_BTN_MEUS_RECEBIVEIS_HINT}

é exibido o modal informativo com os botões "Ok, entendi" e "Ir para extrato"
    Verificar se elemento está visível    ${PJOTINHA_BTN_MEUS_RECEBIVEIS_OK_ENTENDI}
    Verificar se elemento está visível    ${PJOTINHA_BTN_MEUS_RECEBIVEIS_IR_PARA_EXTRATO}

devo ser encaminhado para a tela de extratos do aplicativo
    Verificar se elemento está visível    ${PJOTINHA_TXT_MODAL_EXTRATO}
