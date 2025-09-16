*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
###DADO
Dado que acessei a Duda Deslogada
    Abrir a tela de login
    Clicar no botao    ${DUDA_BTN_FALE_COM_DUDA}

###QUANDO
Quando clico no botão "Iniciar atendimento"
    Clicar no botao    ${DUDA_BTN_INICIAR_ATENDIMENTO}

###E
E clico em "Cadastrar ou excluir chave Pix" novamente
    ${botao}    Set Variable     xpath=//android.widget.TextView[@text='Cadastrar ou excluir chave Pix' and @resource-id='${prefixo_qa}/descriptionTextView']
    Clicar no botao com sleep    ${botao}    3s

###ENTAO
Então sou direcionado para a tela de Identificação
    Verificar se elemento está visível    ${DUDA_TITLE_IDENTIFICACAO}

Então sou redirecionado para a página da App Store
    Verificar se elemento está visível    ${DUDA_TXT_APP_STORE}
