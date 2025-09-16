*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado acessei Minha conta no menu lateral com o token ativo
    [Arguments]    ${cpf}    ${senha}
    Abrir a tela de login
    Fazer login            ${cpf}      ${senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao    ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Pular duda
    Clicar no botao     ${MENU_ICONE_TELA_INICAL_HAMBURGUER}
    Verificar se elemento está visível    ${MENU_BTN_ACESSO_RAPIDO}
    Swipe para baixo
    Verificar se elemento está visível        ${MENU_BTN_MINHA_CONTA}
    Clicar no botao    ${MENU_BTN_MINHA_CONTA}

###Quando
Quando clico no botão "Receber salário no Bmg"
    Clicar no botao    ${MENU_BTN_RECEBER_SALARIO_BMG}

##E

E clico em "solicitar nova portabilidade"
    Clicar no botao    ${PORTABILIDADE_BTN_SOLICITAR_NOVA_PORTABILIDADE}

E clico em "solicitar portabilidade"
    Clicar no botao    ${PORTABILIDADE_BTN_SOLICITAR_PORTABILIDADE}   

E preencho as informacoes solicitadas
    [Arguments]    ${cpnj}    ${nome}
    Input Text         ${PORTABILIDADE_INPUT_CNPJ}                  ${cpnj}
    Input Text         ${PORTABILIDADE_INPUT_NOME_EMPRESA}          ${nome}
    Clicar no botao    ${PORTABILIDADE_SELECT_BANCO}
    Clicar no botao    ${PORTABILIDADE_BTN_AGIBANK}
    Clicar no botao    ${PORTABILIDADE_BTN_CONTINUAR}

E concordado com os termos
    Clicar no botao    ${PORTABILIDADE_BTN_TERMOS} 

E clico no botão "Confirmar portabilidade"
    Clicar no botao    ${PORTBAILIDADE_BTN_CONFIRMA_PORTABILIDADE}

E digito a senha eletrônica da conta
    [Arguments]    ${senha}
    Inserir senha  ${senha}

E clico em debito automatico
    E cliquei em debito automatico

###Entao
Então visualizo a tela de portabilidade de salário com as informações de como funciona a portabilidade de salário
    Então vejo a mensagem    ${mensagem.portabilidade_salario}
    Então vejo a mensagem    ${mensagem.portabilidade_como_funciona}

Então visualizo uma mensagem informando que ja existe portabilidade em andamento para o cnpj informado
    Então vejo a mensagem    ${mensagem.ja_possui_portabilidade}

Então visualizo mensagem de senha invalida
    Verificar se elemento está visível    ${PORTABILIDADE_TXT_CPNJ_INVALIDO} 
    
Então visualizo a tela de portabilidade de salário com as vantagens da portabilidade de salário
    Então vejo a mensagem    ${mensagem.portabilidade_salario}
    Então vejo a mensagem    ${mensagem.portabilidade_vantagens1}
    Swipe para baixo
    Então vejo a mensagem    ${mensagem.portabilidade_vantagens2}
    Então vejo a mensagem    ${mensagem.portabilidade_vantagens3}
    
