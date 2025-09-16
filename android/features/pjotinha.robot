language: ptBr
*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Test Cases ***
CT01 - Agenda de Recebíveis - Modal informativo / Ver extrato
    [Tags]    CT-001    SZERO-401    uilen.moreira
    Dado que acesso a tela "Meus recebíveis"                    ${pjotinha.cpf_ct001}    ${pjotinha.senha}
    E clico no primeiro ícone informativo "Meus Recebíveis"
    E é exibido o modal informativo com os botões "Ok, entendi" e "Ir para extrato"
    Quando clicar no botão "Ir para extrato"
    Então devo ser encaminhado para a tela de extratos do aplicativo