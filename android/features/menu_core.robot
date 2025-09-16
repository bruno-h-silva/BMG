*** Settings ***
Resource    ../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***

*** Test Cases ***

CT001 - Cliente com bloqueio de conta
    [Tags]    CT-001   AUT-234    uilen.moreira  core
    Dado que cliente acessa o menu lateral    ${menu_core.cpf_ct001}    ${menu_core.senha}
    Quando escolher a opção no menu "Minhas configurações" > "Encerramento de conta"
    Então deve exibir a informação que o cliente não pode cancelar a conta, pois a conta está com bloqueio
    

