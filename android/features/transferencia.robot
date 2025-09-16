*** Settings ***
Resource    ../resources/base.robot

Test Setup        Open App
Test Teardown     Close App 

*** Variables ***
${mensagem}                 ${transferencia.mensagem}
${cadastrar_favorecido}     ${transferencia.cadastrar_favorecido}

*** Test Cases ***
CT01 - Validar transferência para uma conta diferente do Bmg com outra titularidade    #Com pequenos ajustes os cenários SZERO-1319, SZERO-1276, SZERO-1285, SZERO-128, SZERO-1278, SZERO-1279, SZERO-1293 estão incluidos nesse E2E CT001 e foram removidos da feature
    [Tags]     CT-001    TQA-475     thales.pavao    core    smoke
    Dado que eu acesse a opção "Transferir dinheiro"                  ${transferencia.cpfct1}       ${transferencia.senha}
    E informo os dados da conta                                       ${cadastrar_favorecido.tipo_conta_pagamento}    ${cadastrar_favorecido.titularidade}
    Quando valido os dados e confirmo a transferência
    Então devo visualizar a mensagem                                ${mensagem.transferencia_realizada_sucesso}
    E devo conseguir acessar o fluxo de transferência através do comprovante

CT02 - Agendamento recorrente com cadastro e exclusao de favorecido
    [Tags]     CT-002    SZERO-1281    thales.pavao    core    critical
    Dado que eu acesse a opção "Transferir dinheiro"                ${transferencia.cpfct2}       ${transferencia.senha}
    E seleciono a opção "Outra conta"
    Quando eu cadastro um favorecido com 0 no cpf                   ${cadastrar_favorecido.tipo_conta}    ${cadastrar_favorecido.titularidade}
    E preencho os dados do agendamento da transferencia
    Então confirmo os dados da transferencia
    E devo conseguir acessar o fluxo de transferência através do comprovante
    E devo excluir o favorecido

#Esse cenário será unificado com outros para um novo e2e 
# CT06 - Transferir mesma titularidade
#     [Tags]     CT-009    SZERO-1290    renan.bortoletto    core
#     Dado que eu acesse a opção "Transferir dinheiro"                   ${transferencia.cpfct6}    ${transferencia.senha}
#     Quando eu realizar a transferência para mesma titularidade         ${cadastrar_favorecido.tipo_conta}    ${cadastrar_favorecido.agencia}    ${cadastrar_favorecido.conta}    ${cadastrar_favorecido.digito}    ${cadastrar_favorecido.titularidade2}    ${transferencia.valor_11}
#     E realizo as validações necessarias
#     Então o app devera realizar a transferencia

CT07 - Transferir para conta pagamento BMG
    [Tags]     CT-010    SZERO-1250    renan.bortoletto    core
    Dado que eu acesse a opção "Transferir dinheiro"                   ${transferencia.cpfct7}    ${transferencia.senha}
    Quando eu realizar a transferência para conta BMG                  ${cadastrar_favorecido.tipo_conta_pagamento}    ${cadastrar_favorecido.agencia2}    ${cadastrar_favorecido.conta2}    ${cadastrar_favorecido.digito2}    ${cadastrar_favorecido.titularidade2}      ${transferencia.valor_12}
    E realizo as validações necessarias
    Então o app devera realizar a transferencia

#Esse cenário será unificado com outros para um novo e2e 
# CT08 - Transferir para conta pagamento com agencia outro banco 
#     [Tags]     CT-012    SZERO-1296    renan.bortoletto    core
#     Dado que eu acesse a opção "Transferir dinheiro" após validar Token SMS    ${transferencia.cpfct8}    ${transferencia.senha}
#     Quando eu realizar a transferência para favorecido com conta pagamento de outro banco com sucesso
#     Então o app devera realizar a transferencia

CT09 - Editar Favorecido
    [Tags]     CT-013    SZERO-1282    renan.bortoletto    core
    Dado que eu acesse a opção "Transferir dinheiro"            ${transferencia.cpfct9}    ${transferencia.senha}
    Quando clicar na opção 'Editar' favorecido
    Então devo conseguir editar os dados

#Este cenário não pode ser executado mais de uma vez no intervalo de 1440 minutos
CT10 - Validar duas ou mais Transferências com mesmo valor e para mesmo favorecido
    [Tags]     CT-016    SZERO-1277    renan.bortoletto
    Dado que eu acesse a opção "Transferir dinheiro"                ${transferencia.cpfct10}        ${transferencia.senha}
    Quando selecionar um favorecido                                 ${transferencia.valor_15}
    E realizar outra transferência com o mesmo valor
    Então devo visualizar o modal informando sobre esta segunda tentativa com o mesmo valor

CT11 - Cadastrar nova conta para favorecido já existente
    [Tags]     CT-017    SZERO-1283    renan.bortoletto      core
    Dado que eu acesse a opção "Transferir dinheiro"                                   ${transferencia.cpfct11}                  ${transferencia.senha}
    Quando inserir dados de uma conta que já foi cadastrada como "Meus favoritos"      ${cadastrar_favorecido.tipo_conta}    ${cadastrar_favorecido.titularidade}    ${transferencia.valor_20}   ${cadastrar_favorecido.cpf}    ${cadastrar_favorecido.nome}    ${cadastrar_favorecido.email}    ${cadastrar_favorecido.agencia}    ${cadastrar_favorecido.conta}    ${cadastrar_favorecido.digito}
    Então o app não deve exibir na lista de favorecidos cadastro com duplicidade