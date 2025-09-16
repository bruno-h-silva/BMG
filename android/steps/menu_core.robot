*** Settings ***
Resource    ../resources/base.robot


*** Keywords ***
###DADO

###QUANDO
Quando escolher a opção no menu "Minhas configurações" > "Encerramento de conta"
    Swipe Up to element                 ${MENU_CORE_BTN_MINHAS_CONFIGURACOES}
    Clicar no botao                     ${MENU_CORE_BTN_MINHAS_CONFIGURACOES}
    Swipe Up to element                 ${MENU_CORE_BTN_ENCARRAR_CONTA}
    Clicar no botao                     ${MENU_CORE_BTN_ENCARRAR_CONTA}

###E

###ENTAO

Então deve exibir a informação que o cliente não pode cancelar a conta, pois a conta está com bloqueio
    Verificar se o texto está visível    Sua conta possui
