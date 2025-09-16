*** Settings ***
Resource    ../resources/base.robot


*** Keywords ***
###DADO
Dado que acesso o fluxo de recarga de celular com token
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS    ${cpf}    ${senha}
    Clicar no botao    ${RECARGA_BTN_RECARREGAR_MENU_HOME}
    Pular walkthrough se presente na tela

Dado que acesso o fluxo de recarga de celular
    [Arguments]    ${cpf}    ${senha}
    Logar no app    ${cpf}    ${senha}
    Clicar no botao    ${RECARGA_BTN_RECARREGAR_MENU_HOME}
    Pular walkthrough se presente na tela

Dado que acesso o fluxo de recarga de celular pelo menu lateral
    [Arguments]    ${cpf}    ${senha}
    Logar no app    ${cpf}    ${senha}
    Quando o cliente acessa o menu lateral
    Quando clico na opção Recarga de Celular
    Pular walkthrough se presente na tela

Dado que acesso o fluxo de recarga de celular pelo menu lateral com token ativo
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS     ${cpf}      ${senha}
    Quando o cliente acessa o menu lateral
    Quando clico na opção Recarga de Celular
    Pular walkthrough se presente na tela

Dado que seleciono a opcao de recarga de celular
    [Arguments]    ${cpf}    ${senha}
    Logar no app    ${cpf}    ${senha}
    Clicar no botao    ${RECARGA_BTN_RECARREGAR_MENU_HOME}

Dado que concluo uma recarga de R$20
    [Arguments]    ${cpf}    ${senha}
    Dado que acesso o fluxo de recarga de celular com token    ${cpf}    ${senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "20" para recarga
    E confirmo os dados da recarga "20"
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso

Dado que esteja logado na conta de um usuário
    [Arguments]    ${cpf}    ${senha}
    Logar no app validando Token SMS    ${cpf}    ${senha}

###QUANDO

Quando clico na opção Recarga de Celular
    Wait Until Element Is Visible    ${RECARGA_BTN_RECARREGAR_MENU_HOME}    timeout=60s
    Clicar no botao    ${RECARGA_BTN_RECARREGAR_MENU_HOME}

Quando seleciono a operadora "vivo"
    Swipe para encontrar elemento    50    70    50    20    500    ${RECARGA_BTN_OPERADORA_VIVO}

Quando verifico o extrato da recarga
    Clicar no botao    ${HOME_BTN_VER_EXTRATO}
    Clicar no botao    ${RECARGA_BTN_COMPROVANTE_RECARGA}

Quando vejo o Walkthrough da recarga
    Wait Until Element Is Visible    ${RECARGA_BTN_RECARREGAR_MENU_HOME}    timeout=60s
    Clicar no botao    ${RECARGA_BTN_RECARREGAR_MENU_HOME}

E clico no botão Editar operadora
    Clicar no botao    ${RECARGA_BTN_EDITAR_OPERADORA}

E clico no botão Editar número do celular
    Clicar no botao    ${RECARGA_BTN_EDITAR_CELULAR}

E passo um número de celular diferente
    Clear Text    ${RECARGA_INPUT_CELULAR}
    E digito um numero de celular    ${recarga_celular.numero_celular2}

###E

E digito um numero de celular
    [Arguments]    ${text}
    Inserir texto    ${RECARGA_INPUT_CELULAR}    ${text}
    Clicar no botao    ${RECARGA_BTN_CONTINUAR_PARA_OPERADORA}

E clico no campo 'Toque para mostrar saldo'
    Clicar no botao    ${RECARGA_BTN_MOSTRAR_SALDO}

E seleciono o valor de "${recarga}" para recarga
    ${opcao}    Set Variable    xpath=//XCUIElementTypeStaticText[@name="R$ ${recarga}"]
    Set Global Variable    ${opcao}
    clicar no botao    ${opcao}
    clicar no botao    ${RECARGA_BTN_CONTINUAR_REVISAO}

E confirmo os dados da recarga "${valor}"
    E visualizo a mensagem    ${recarga_celular.numero_formatado}
    E visualizo a mensagem    ${recarga_celular.operadora_vivo}
    E visualizo a mensagem    ${recarga_celular.valor_${valor}}
    Clicar no botao    ${RECARGA_BTN_CONTINUAR_PARA_SENHA}

E informo uma senha incorreta novamente
    Verificar se elemento está visível    ${ONBOARDING_TXT_REPITA_SENHA_ESCOLHIDA}
    Repeat Keyword    6    Click Element    ${TOKEN_BTN_TECLA_1}

E informo uma senha correta
    Inserir senha eletrônica

 E vejo o comprovante de recarga concluída com sucesso
    Verificar se elemento está visível    ${RECARGA_TXT_RECARGA_CONCLUIDA}

E clica em "minha conta"
    swipe para encontrar Elemento    50    70    50    10    500    ${RECARGA_BTN_MINHA_CONTA}

E clico em nova recarga
    Swipe para encontrar elemento    50    70    50    10    500    ${RECARGA_BTN_NOVA_RECARGA}

E clico no botão ‘Consultar extrato’
    Swipe Up to element    ${RECARGA_BTN_VER_COMPROVANTES}
    Clicar no botao    ${RECARGA_BTN_VER_COMPROVANTES}

E sigo o fluxo até o comprovante de recarga
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "20" para recarga
    E confirmo os dados da recarga "20"
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso

E sigo o fluxo de recarga com valor acima do limite mensal
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "300" para recarga
    Clicar no botao    ${RECARGA_BTN_CONTINUAR_PARA_SENHA}
    E informo uma senha correta

E clico no botão "Ver comprovante"
    Clicar no botao    ${RECARGA_BTN_VER_COMPROVANTES}

E clico no botão "Minha conta"
    E clica em "minha conta"

E sigo até o fluxo de dados da recarga
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "5" para recarga
    E visualizo a mensagem    ${recarga_celular.numero_formatado}
    E visualizo a mensagem    ${recarga_celular.operadora_vivo}
    E visualizo a mensagem    ${recarga_celular.valor_5}

E clico em editar o número do celular para recarga
    Clicar no botao    ${RECARGA_BTN_EDITAR_VALOR_RECARGA}

E sigo até a tela de Revise os dados
    Quando seleciono a operadora "vivo"

E seleciono uma operadora diferente
    Clicar no botao    ${RECARGA_BTN_OPERADORA_CLARO}

E clico em ajuda
    clicar no botao    ${RECARGA_BTN_AJUDA}

E clico em consultar extrato
    Swipe Up to element    ${RECARGA_BTN_EXTRATO}
    Clicar no botao    ${RECARGA_BTN_EXTRATO}

E clico em agenda
    Clicar no botao    ${RECARGA_BTN_CONTATO}

E seleciono um número da agenda do dispositivo
    Aceitar permissao de acesso a contatos
    Clicar no botao    ${RECARGA_BTN_CONTATO_AGENDA}

###ENTAO

Então sou direcionado para o fluxo de recarga de celular
    Verificar se estou na home Recarga Celular
    Verificar se elemento está visível    ${RECARGA_TXT_ESCOLHA_OPERADORA}

Então vejo a mensagem ‘Saldo insuficiente’
    [Arguments]    ${mensagem}
    Então visualizo a mensagem    ${mensagem}

Então vejo o saldo total da conta
    Verificar se elemento está visível    ${RECARGA_TXT_SALDO}

Então sou direcionado para a home ‘Minha conta’ do app
    Validar que estou logado

Então sou direcionado para nova recarga
    Verificar se elemento está visível    ${RECARGA_BTN_OPERADORA_VIVO}

Então faço o compartilhamento do comprovante por e-mail
    Swipe para encontrar elemento    50    70    50    20    500    ${RECARGA_BTN_COMPARTILHAR_COMPROVANTE}

Então valido o compartilhamento do comprovante por e-mail
    Swipe para encontrar elemento    50    70    50    20    500    ${RECARGA_BTN_COMPARTILHAR_COMPROVANTE_HOME}

Então confirmo no extrato, as informações do lançamento da recarga com valor '${valor}'
    Clicar no botao    ${RECARGA_BTN_VER_COMPROVANTES}
    E visualizo a mensagem    ${recarga_celular.numero_formatado2}
    E visualizo a mensagem    ${recarga_celular.operadora_vivo}
    E visualizo a mensagem    ${recarga_celular.valor_${valor}}

Então ao inserir um novo valor devo concluir e validar a recarga
    E seleciono o valor de "7" para recarga
    Clicar no botao    ${RECARGA_BTN_CONTINUAR_PARA_SENHA}
    E informo uma senha correta
    Clicar no botao    ${RECARGA_BTN_VER_COMPROVANTES}
    E visualizo a mensagem    ${recarga_celular.numero_formatado2}
    E visualizo a mensagem    ${recarga_celular.operadora_vivo}
    E visualizo a mensagem    ${recarga_celular.valor_7}

Então devo conseguir finalizar a recarga com operadora diferente
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "15" para recarga
    Clicar no botao    ${RECARGA_BTN_CONTINUAR_PARA_SENHA}
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso

Então devo conseguir finalizar a recarga com celular diferente
    E seleciono o valor de "5" para recarga
    Clicar no botao    ${RECARGA_BTN_CONTINUAR_PARA_SENHA}
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso

Então acesso fluxo do Walkthrough de recarga de celular
    Verificar se elemento está visível    ${RECARGA_TXT_COLOCAR_CREDITO_WALKTHROUGH}

Então realizo o fluxo do Walkthrough da recarga de celular
    Realizo o fluxo do Walkthrough da recarga de celular

Então realizo a importação do número da agenda para a tela de número para recarga
    Verificar se elemento está visível    ${RECARGA_TXT_NUMERO_RECARGA}
