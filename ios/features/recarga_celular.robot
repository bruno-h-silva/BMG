*** Settings ***
Resource            ../resources/base.robot

Test Setup          Open App
Test Teardown       Close App


*** Variables ***
${mensagem}     ${recarga_celular.mensagem}


*** Test Cases ***
CT01 - Validar acesso fluxo recarga de celular Menu Lateral Minha Conta
    [Tags]    ct-001    szero-1493    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${recarga_celular.cpf_ct1}    ${recarga_celular.senha}
    Quando clico na opção Recarga de Celular
    Então sou direcionado para o fluxo de recarga de celular

CT002 - Realizar recarga para usuário com saldo igual R$ 00,00
    [Tags]    ct-002    szero-1485    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular    ${recarga_celular.cpf_ct02}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular    ${recarga_celular.numero_celular}
    Então vejo a mensagem ‘Saldo insuficiente’    ${mensagem.msg_saldo_insuficiente}

CT003 - Validar exibição do saldo da conta
    [Tags]    ct-003    szero-1489    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular    ${recarga_celular.cpf_ct03}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E clico no campo 'Toque para mostrar saldo'
    Então vejo o saldo total da conta

CT004 - Validar bloqueio para senha inválida
    [Tags]    ct-004    szero-1472    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct04}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "5" para recarga
    E confirmo os dados da recarga "5"
    E informo uma senha incorreta
    Então devo visualizar a mensagem    ${mensagem.senha_invalida}

CT05 - Validar direcionamento do botão 'Minha conta'
    [Tags]    ct-005    szero-1475    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct06}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "20" para recarga
    E confirmo os dados da recarga "20"
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso
    E clica em "minha conta"
    Então sou direcionado para a home ‘Minha conta’ do app

CT06 - Validar direcionamento do botão 'Nova recarga'
    [Tags]    ct-006    szero-1477    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct07}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "20" para recarga
    E confirmo os dados da recarga "20"
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso
    E clico em nova recarga
    Então sou direcionado para nova recarga

CT07 - Validar compartilhamento de comprovante de recarga
    [Tags]    ct-007    szero-1479    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct08}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E sigo o fluxo até o comprovante de recarga
    E clico no botão "Ver comprovante"
    Então faço o compartilhamento do comprovante por e-mail

CT08 - Validar bloqueio para limite mensal
    [Tags]    ct-008    szero-1480    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct09}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E sigo o fluxo de recarga com valor acima do limite mensal
    Então visualizo a mensagem    ${recarga_celular.mensagem.valor_limite}

CT09 - Validar recarga de celular
    [Tags]    ct-009    szero-1487    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct10}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E sigo o fluxo até o comprovante de recarga
    Então confirmo no extrato, as informações do lançamento da recarga com valor '20'

CT10 - Validar edição do valor selecionado para recarga de celular
    [Tags]    ct-010    szero-1482    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct11}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E sigo até o fluxo de dados da recarga
    E clico em editar o número do celular para recarga
    Então ao inserir um novo valor devo concluir e validar a recarga

CT11 - Validar compartilhamento de comprovante de recarga na tela de extrato
    [Tags]    ct-011    szero-1478    uilen.moreira    
    Dado que concluo uma recarga de R$20    ${recarga_celular.cpf_ct11}    ${recarga_celular.senha}
    E clico no botão "Minha conta"
    Quando verifico o extrato da recarga
    Então valido o compartilhamento do comprovante por e-mail

CT12 - Validar edição da operadora selecionada para recarga de celular
    [Tags]    ct-012    szero-1483    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct12}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E sigo até o fluxo de dados da recarga
    E clico no botão Editar operadora
    E seleciono uma operadora diferente
    Então devo conseguir finalizar a recarga com operadora diferente

CT13 - Validar edição número de celular informado para recarga
    [Tags]    ct-013    szero-1484    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular pelo menu lateral com token ativo     ${recarga_celular.cpf_ct13}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E sigo até o fluxo de dados da recarga
    E clico no botão Editar número do celular
    E passo um número de celular diferente
    Então devo conseguir finalizar a recarga com celular diferente

CT14 - Validar Walkthrough no fluxo de recarga
    [Tags]    ct-014    szero-1490    uilen.moreira
    Dado que acesso o fluxo de recarga de celular pelo menu lateral com token ativo    ${recarga_celular.cpf_ct14}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E clico em ajuda
    Então acesso fluxo do Walkthrough de recarga de celular

CT15 - Validar direcionamento do botão 'Consultar extrato'
    [Tags]    ct-015    szero-1476    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct15}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E digito um numero de celular    ${recarga_celular.numero_celular}
    E seleciono o valor de "20" para recarga
    E confirmo os dados da recarga "20"
    E informo uma senha correta
    E vejo o comprovante de recarga concluída com sucesso
    E clico em consultar extrato
    Então sou direcionado para a tela de extrato da conta

## Aparece so no primeiro acesso, dificilmente conseguimos replicar localmente, mas na BS esta tudo certo!

CT16 - Validar fluxo do Walkthrough
    [Tags]    ct-016    szero-1491    vinicius.franca    
    Dado que esteja logado na conta de um usuário    ${recarga_celular.cpf_ct16}    ${recarga_celular.senha}
    Quando vejo o Walkthrough da recarga
    Então realizo o fluxo do Walkthrough da recarga de celular

CT17- Validar importação número da agenda
    [Tags]    ct-017    szero-1488    uilen.moreira    
    Dado que acesso o fluxo de recarga de celular com token    ${recarga_celular.cpf_ct18}    ${recarga_celular.senha}
    Quando seleciono a operadora "vivo"
    E clico em agenda
    E seleciono um número da agenda do dispositivo
    Então realizo a importação do número da agenda para a tela de número para recarga
