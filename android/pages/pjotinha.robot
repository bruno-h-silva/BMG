*** Settings ***
Resource    ../resources/base.robot

*** Variables ***
${PJOTINHA_BTN_MEUS_RECEBIVEIS}                    xpath=//android.view.View[@content-desc="Meus recebíveis"]
${PJOTINHA_BTN_MEUS_RECEBIVEIS_HINT}               id=${prefixo_qa}/actionInfoReceivablesPjViewHomeFragment
${PJOTINHA_BTN_MEUS_RECEBIVEIS_OK_ENTENDI}         xpath=//android.widget.Button[@text='Ok, Entendi']
${PJOTINHA_BTN_MEUS_RECEBIVEIS_IR_PARA_EXTRATO}    xpath=//android.widget.Button[@text='Ir para extrato']
${PJOTINHA_TXT_MODAL_EXTRATO}                      xpath=//android.widget.TextView[@text="Extrato"]

*** Keywords ***
Swipe para encontrar elemento - Menu lateral - Pjotinha
    [Arguments]    ${elemento}
    FOR    ${INDEX}    IN RANGE    1    45
            ${STATUS}=    Run Keyword And Return Status    Element Should Be Visible    ${elemento}
            IF    '${STATUS}' == '${true}'
                Click Element    ${elemento}
                Exit For Loop
            ELSE
                Swipe Up
            END
        END
    Run Keyword If    ${INDEX}>=45    Fail    Elemento Não encontrado: ${elemento}
