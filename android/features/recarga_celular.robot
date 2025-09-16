*** Settings ***
Resource    ../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App
 
*** Variables ***
${mensagem}                     ${recarga_celular.mensagem}
 
*** Test Cases ***
CT001 - Realizar recarga para usuário com saldo igual R$ 00,00     #Cenário unificado com SZERO-1445
    [Tags]    CT-001    SZERO-1436    vinicius.alves     core
    Dado que esteja logado com usuário que não possua valor em saldo da conta               ${recarga_celular.cpf_ct01}    ${recarga_celular.senha}      ${recarga_celular.saldo_conta}
    Quando acesso o fluxo da recarga de celular  
    E seleciono uma operadora                                                               ${recarga_celular.operadora}
    Então vejo, abaixo do campo de número de celular a mensagem ‘Saldo insuficiente’        ${recarga_celular.tela_recarga_celular}     ${mensagem.saldo_insuficiente}
 
CT002 - Validar Walkthrough no fluxo de recarga    #Com pequenos ajustes os cenários SZERO-1442, SZERO-1440, estão incluidos nesse E2E CT001 e foram removidos da feature
    [Tags]    CT-002    SZERO-1441    vinicius.alves
    Dado que esteja logado na conta de um usuário               ${recarga_celular.cpf_ct02}    ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular 
    E clico no campo "Toque para mostrar saldo" 
    E seleciono uma operadora                                   ${recarga_celular.operadora}
    E clico no botao                                            ${recarga_celular.ajuda}
    Então acesso fluxo do Walkthrough de recarga de celular     ${recarga_celular.fluxo_walkthrough}
 
CT003 - Validar acesso fluxo recarga de celular Menu Lateral Minha Conta
    [Tags]    CT-003    SZERO-1439    vinicius.alves     core
    Dado que cliente acessa o menu lateral                      ${recarga_celular.cpf_ct03}    ${recarga_celular.senha}
    Quando o cliente clica em "minha conta"
    E clico na opção ‘Recarregar celular‘
    Então acesso fluxo do Walkthrough de recarga de celular     ${recarga_celular.fluxo_walkthrough}
   
 
CT004 - Validar acesso fluxo recarga de celular Home minha conta
    [Tags]    CT-004    SZERO-1438   eduardo.bazevedo   core
    Dado que esteja logado na conta de um usuário                                           ${recarga_celular.cpf_ct04}    ${recarga_celular.senha}
    Quando clico no botão 'Recarregar celular', da home Minha conta
    Então sou direcionado para o fluxo de recarga de celular                                ${recarga_celular.tela_recarga_celular}
 
 
CT005 - Validar importação número da agenda
    [Tags]    CT-005    SZERO-1443   eduardo.bazevedo       core
    Dado que esteja logado na conta de um usuário                                           ${recarga_celular.cpf_ct05}    ${recarga_celular.senha}
    Quando clico no botão 'Recarregar celular', da home Minha conta
    Então sou direcionado para o fluxo de recarga de celular                                ${recarga_celular.tela_recarga_celular}
    Quando seleciono uma operadora                                                          ${recarga_celular.operadora_vivo}
    Então sou direcionado para a tela de número de celular
    Quando clico no botão de agenda de contatos
    E seleciono um número da agenda do dispositivo
    Então realizo a importação do número da agenda para a tela de número para recarga
 
CT006 - Validar direcionamento do botão Consultar extrato
    [Tags]    CT-006   SZERO-1466    leonardo.mesquita      core
    Dado que esteja logado na conta de um usuário          ${recarga_celular.cpf_ct06}     ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular  
    E sigo o fluxo de conclusão da recarga com sucesso     ${recarga_celular.operadora}    ${recarga_celular.numero_celular}
    E clico no botão ‘Consultar extrato’
    Então sou redirecionado para a tela                    ${recarga_celular.tela_extrato}
 
CT007 - Validar direcionamento do botão Nova recarga
    [Tags]    CT-007    SZERO-1465    vinicius.franca   core
    Dado que esteja logado na conta de um usuário                         ${recarga_celular.cpf_ct07}           ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular
    E sigo o fluxo de conclusão da recarga com sucesso                    ${recarga_celular.operadora}    ${recarga_celular.numero_celular}
    Quando clico no botão "Nova recarga"
    Então sou direcionado para o início do fluxo de recarga de celular
 
CT008 - Validar edição da operadora selecionada para recarga de celular
    [Tags]    CT-008   SZERO-1459    leonardo.mesquita      core
    Dado que esteja logado na conta de um usuário                     ${recarga_celular.cpf_ct08}     ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular  
    E sigo o fluxo de conclusão da recarga alterando a operadora      ${recarga_celular.operadora}    ${recarga_celular.numero_celular}     ${recarga_celular.operadora_correios}
    Então vejo a tela de conclusão da recarga com sucesso
 
CT009 - Validar edição número de celular informado para recarga
    [Tags]    CT-009    SZERO-1446   eduardo.bazevedo   core
    Dado que esteja logado na conta de um usuário          ${recarga_celular.cpf_ct09}           ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular
    E clico em editar o número do celular para recarga         ${recarga_celular.operadora_vivo}    ${recarga_celular.numero_celular}    ${recarga_celular.numero_celular2}
    E sigo para conclusão da recarga com sucesso
    Então vejo, na tela de recarga processada com sucesso, que a recarga foi realizada para o novo número informado      ${recarga_celular.numero_celular2}
 
CT010 - Validar direcionamento do botão Minha conta
    [Tags]    CT-010    SZERO-1467   eduardo.bazevedo   core
    Dado que esteja logado na conta de um usuário          ${recarga_celular.cpf_ct10}           ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular
    E sigo o fluxo de conclusão da recarga com sucesso     ${recarga_celular.operadora_vivo}        ${recarga_celular.numero_celular}
    Quando clico no botão 'Minha conta'
    Então sou direcionado para a home 'Minha conta' do app
 
CT011 - Validar edição do valor selecionado para recarga de celular
    [Tags]    CT-011    SZERO-1444   eduardo.bazevedo   core
    Dado que esteja logado na conta de um usuário          ${recarga_celular.cpf_ct11}           ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular
    E clico em editar o valor para recarga                 ${recarga_celular.operadora_vivo}    ${recarga_celular.numero_celular}     ${recarga_celular.valor_recarga_7}
    E sigo para conclusão da recarga com sucesso    
    Então vejo, no comprovante, que a recarga foi realizada com o novo valor de recarga selecionado          ${recarga_celular.valor_recarga_7}
 
CT012 - Validar bloqueio para limite mensal
    [Tags]    CT-012   SZERO-1462    vinicius.franca    core
    Dado que esteja logado na conta de um usuário                   ${recarga_celular.cpf_ct12}     ${recarga_celular.senha}
    E sigo o fluxo de recarga de celular com sucesso
    Quando acesso o fluxo da recarga de celular  
    E sigo o fluxo de conclusão da recarga para valor inválido      ${recarga_celular.operadora_vivo}    ${recarga_celular.numero_celular}
    Então visualizo a mensagem                                      ${mensagem.recarga_limite}
 
CT013 - Validar recarga duplicada para mesmo número e valor no prazo de 60 segundos
    [Tags]    CT-013   SZERO-1461    vinicius.franca    core
    Dado que eu realizei uma recarga                                ${recarga_celular.cpf_ct13}     ${recarga_celular.senha}            ${recarga_celular.operadora}    ${recarga_celular.numero_celular}
    Quando realizo uma nova recarga usando os mesmos dados          ${recarga_celular.operadora}         ${recarga_celular.numero_celular}
    Então visualizo a mensagem                                      ${mensagem.recarga_duplicada}
 
CT014 - Validar bloqueio para senha inválida
    [Tags]    CT-014    SZERO-1469   thiago.campos  core
    Dado que esteja logado na conta de um usuário     ${recarga_celular.cpf_ct14}    ${recarga_celular.senha}
    Quando acesso o fluxo da recarga de celular
    E sigo o fluxo de recarga passando senha inválida     ${recarga_celular.operadora_vivo}        ${recarga_celular.numero_celular}
    Então vejo a mensagem 'Senha inválida. Tente novamente.'