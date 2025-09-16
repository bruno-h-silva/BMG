*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App 

*** Variables ***

${mensagem}         ${pix.mensagem}
  
*** Test Cases ***
#CT01 - Validar a opção Saldo + Cartão
#    [Tags]     CT-001    SZERO-119    eduardo_azevedo
#    Dado que estou na tela Forma de pagamento                          ${pix.cpf}       ${pix.senha}     ${pix.valor_pix}
#    Quando verifico a opção Saldo + Cartão
#    Então é apresentado o texto Complete com o Cartão de Crédito       ${mensagem.completar_com_cartao}

#CT03 - Selecionar opção Saldo + Cartão
   # [Tags]     CT-003    SZERO-121   eduardo_azevedo
   # Dado que estou na tela Forma de pagamento                          ${pix.cpf}      ${pix.senha}     ${pix.valor_pix}
   # Quando verifico a opção Saldo + Cartão
   # Então sou redirecionado à tela Saldo da conta

#CT04 - Validar texto da tela Saldo da conta
#    [Tags]     CT-004    SZERO-125   eduardo_azevedo
#    Dado que estou na tela Forma de pagamento                          ${pix.cpf}       ${pix.senha}     ${pix.valor_pix}
#    Quando verifico a opção Saldo + Cartão
#    Então é apresentado o texto: Primeiro, quanto você quer usar do saldo da conta?     ${mensagem.titulo_usar_saldo}

#CT05 - App não exibe subtítulo "Selecione como deseja pagar"
 #   [Tags]     CT-005    SZERO-132   eduardo_azevedo
 #   Dado que estou na tela Forma de pagamento                            ${pix.cpf}      ${pix.senha}     ${pix.valor_pix}
 #   Então o app não apresenta o subtítulo Selecione como deseja pagar    ${mensagem.como_deseja_pagar}

#CT07 - Informar o valor maior que o saldo disponível na conta
   # [Tags]     CT-007    SZERO-126   eduardo_azevedo    core
   #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf}       ${pix.senha}     ${pix.valor_pix_100}
   # Quando verifico a opção Saldo + Cartão
   # Então é apresentado o texto: Primeiro, quanto você quer usar do saldo da conta?     ${mensagem.titulo_usar_saldo}

#CT08 - Informar todo o valor da conta e o restante no cartão de crédito
   # [Tags]     CT-008    SZERO-129   eduardo_azevedo    core
   # Dado que estou na tela Forma de pagamento                                           ${pix.cpf}       ${pix.senha}     ${pix.valor_pix_100}
   # Quando verifico a opção Saldo + Cartão
   # Então deve ser habilitado permitindo que o restante do valor seja pago no cartão de crédito

#CT09 - Informar valor do pix acima do saldo e limite no cartão de crédito
  #  [Tags]     CT-009    SZERO-130   eduardo_azevedo    core
  #  Dado que estou na tela de favorecidos pix                                           ${pix.cpf}     ${pix.senha}
  # Quando informo o valor total do saldo na conta corrente                             ${pix.valor_pix_01}
  # Então o app apresenta a tela Saldo mais limite insuficiente

#CT10 - Validar a ativação do botão Continuar
   # [Tags]     CT-010    SZERO-135   eduardo_azevedo
   # Dado que estou na home do pix                                                       ${pix.cpf}       ${pix.senha}
   # Quando informo um valor para pagar usando o cartão de crédito                       ${pix.valor_pix_100}
   # Então é apresentado o saldo disponível da conta corrente

#CT11 - Clicar no botão Desistir do pedido
    #[Tags]     CT-011    SZERO-137   eduardo_azevedo
    #Dado que estou na tela Forma de pagamento                                           ${pix.cpf}      ${pix.senha}     ${pix.valor_pix}
    #Quando clico no botão Desistir do pedido
    #Então é cancelada a operação do saque e sou redirecionado à home do app

#CT12 - Clicar no botão Continuar para revisão
  #  [Tags]     CT-012    SZERO-141   eduardo_azevedo
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf}      ${pix.senha}     ${pix.valor_pix}
  #  Quando clico no botão Continuar para revisão
  #  Então sou redirecionado à tela de Revisão

#CT13 - Iniciar o fluxo com Saldo + Cartão, voltar e seguir com o fluxo de Cartão
   # [Tags]     CT-013    SZERO-156   eduardo_azevedo
   # Dado que estou na tela Forma de pagamento                                           ${pix.cpf}     ${pix.senha}     ${pix.valor_pix}
   # Quando seleciono a opção Cartão de crédito
   # E clico no botão Continuar para revisão
   # Quando verifico a tela Revisão e clico no botão Desistir
   #Então nenhuma ação é feita após o click

#CT15 - Realizar transação pix sem saldo e limite- case 1.2.6
 #   [Tags]     CT-015    SZERO-140   bruno.hsilva    core
 #   Dado que estou na tela de favorecidos pix                                       ${pix.cpf_saldo_0}      ${pix.senha}
 #   Quando insiro o valor                                                           ${pix.valor_pix_100}
 #   E clico no botão “Escolher forma de pagamento”
 #   Então as opções: Saldo da conta”, “cartão de crédito” Saldo + cartão devem estar desabilitada

#CT16 - Validar envio de pix com o valor menor do que o saldo disponível na conta corrente e sem cartão de crédito disponível - case 1.2.1
  #  [Tags]     CT-016    SZERO-142   bruno.hsilva
  #  Dado que estou na tela de favorecidos pix                                       ${pix.cpf_saldo_1000_sem_cartao}      ${pix.senha}
  #  Quando insiro o valor                                                           ${pix.valor_pix_100}
  #  E clico no botão “Escolher forma de pagamento”
  #  Então são desabilitadas as opções relacionadas ao pagamento com cartão de crédito.

 #CT19 - Clicar no botão Continuar e validar tela de detalhes do cartão - case 1.4.13
  #  [Tags]     CT-019    SZERO-136   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf}     ${pix.senha}     ${pix.valor_pix}
  #  Quando verifico os dados do cartão                                                  ${pix.valor_pix_01}
  #  Então é apresentado o texto Agora, o limite do seu cartão será utilizado para fazer um saque      ${PIX_TXT_VIEW_SAQUE}

#CT20 - Validar a tela de Revisão - Saque no Cartão de Crédito - Case 1.3.15
  #  [Tags]     CT-020    SZERO-183   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}     ${pix.senha}     ${pix.valor_pix}
  #  E seleciono a opção Cartão de crédito
  #  Quando estou na tela Revisão e clico no botão Continuar
  #  Então sou redirecionado à tela de Revisão Pix cartão de crédito

#CT21 - Validar a desistência do saque no cartão de crédito - Case 1.3.14
  #  [Tags]     CT-021    SZERO-184   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}       ${pix.senha}     ${pix.valor_pix}
  #  E seleciono a opção Cartão de crédito
  #  Quando estou na tela Revisão e clico no botão Desistir
  #  Então sou redirecionado para tela Forma de pagamento

 #CT22 - Clicar no botão Desistir - Tela Revisão - Saque no Cartão de Crédito - Case 1.3.18
  #  [Tags]     CT-022    SZERO-180   bruno.hsilva
  #  Dado que estou na tela de Revisão    ${pix.cpf_saldo_1000}     ${pix.senha}     ${pix.valor_pix}    ${PIX_BTN_CONTINUAR_REVISAO}
  #  Quando clico no botão Desistir revisao
  #  Então sou redirecionado para tela Forma de pagamento

CT23 - Validar link "Ver meu extrato" no card Última transação sem transações realizadas
    [Tags]     CT-023    SZERO-330   eduardo_azevedo    core
    Dado que estou na home do pix                                                       ${pix.cpf_ct023}      ${pix.senha}
    Quando clico no botão Ver meu extrato no card Última transação
    Então o app apresenta a mensagem Não existem lançamentos                            ${mensagem.extrato_sem_lancamentos}

CT24 - Validar link "Ver meu extrato" no card Última transação sem transações realizadas
    [Tags]     CT-024    SZERO-331   eduardo_azevedo    core
    Dado que estou na home do pix                                                       ${pix.cpf_ct024}      ${pix.senha}
    Quando verifico o card Última transação
    Então o app apresenta o card Última transação sem nenhum dado a ser exibido         ${mensagem.extrato_sem_lancamentos}

CT25 - Validar o contato cadastrado na lista de contatos
    [Tags]     CT-025    SZERO-277   bruno.hsilva    core
    Dado que estou na home do pix                   ${pix.cpf_ct025}      ${pix.senha}
    Quando clico no menu “Meus contatos Pix”
    Então vejo a lista de contatos cadastrados

CT26 - Informar CPF/CNPJ inválidos no cadastro de chave
    [Tags]     CT-026    SZERO-295   breno.freitas    core
    Dado que estou na tela "Dados bancários"        ${pix.cpf_ct026}    ${pix.senha}
    Quando informo um CPF/CNPJ inválidos            ${pix.cpf_invalido}
    Então exibe a mensagem "Número inválido"

CT27 - Validar a ativação do botão Cadastrar Chave após preencher os campos da tela
    [Tags]     CT-027    SZERO-292   breno.freitas    core
    Dado que estou na tela "Dados bancários"        ${pix.cpf_ct027}     ${pix.senha}
    Quando preencho todos os campos da tela         ${pix.nome}   ${pix.cpf_cadastro}  ${pix.agencia}  ${pix.conta_corrente}    ${pix.conta_digito}
    Então o app habilita o botão "Cadastrar chave".

CT28 - Clicar no botão Cadastrar novo contato Pix
    [Tags]     CT-028    SZERO-302   eduardo_azevedo
    Dado que estou na home do pix                    ${pix.cpf_ct028}      ${pix.senha}
    Quando clico no menu “Meus contatos Pix”
    E clico no botão Cadastrar novo contato Pix
    Então sou redirecionado à tela Tipo de chave

CT29 - Não habilitar o botão Cadastrar chave sem preencher os campos da tela
    [Tags]     CT-029    SZERO-296   breno.freitas
    Dado que estou na tela "Dados bancários"        ${pix.cpf_ct029}    ${pix.senha}
    Então verifico o botão "Cadastrar chave" desabilitada

CT30 - Validar progressView da tela Dados bancários
    [Tags]     CT-030    SZERO-297   breno.freitas
    Dado que estou na tela "Dados bancários"        ${pix.cpf_ct030}    ${pix.senha}
    Então o app apresenta o progressView no terceiro estágio.

CT31 - Validar progressView da tela Escolha um banco
    [Tags]     CT-031    SZERO-299   bruno.hsilva
    Dado que estou na tela "Escolha um banco"        ${pix.cpf_ct031}    ${pix.senha}
    Então o app apresenta o progressView no segundo estágio

CT32 - Validar tipos de chave para cadastro
    [Tags]     CT-032    SZERO-300   bruno.hsilva    core
    Dado que estou na tela "Tipo de chave"           ${pix.cpf_ct032}    ${pix.senha}
    Então o app apresenta as opções tipos de chaves Pix

CT33 - Validar progressView da tela Tipo de chave
    [Tags]     CT-033    SZERO-301   bruno.hsilva
    Dado que estou na tela "Tipo de chave"           ${pix.cpf_ct033}    ${pix.senha}
    Então o app apresenta o progressView no primeiro estágio

CT34 - Validar a tela Meus contatos Pix sem contatos cadastrados
    [Tags]     CT-034    SZERO-304   bruno.hsilva
    Dado que estou na home do pix                                                      ${pix.cpf_ct034}      ${pix.senha}
    Quando clico no menu “Meus contatos Pix”
    Então o app apresenta a tela com o botão "Cadastrar novo contato Pix"
    E o texto: "Você ainda não cadastrou nenhum contato"                               ${mensagem.clique_cadastrar_contato}    ${mensagem.sem_contatos_pix}

CT35 - Validar os menus no carrossel
    [Tags]     CT-035    SZERO-328   bruno.hsilva    core
    Dado que estou na home do pix                                                      ${pix.cpf_ct035}      ${pix.senha}
    Então o app apresenta os menus

CT37 - Validar card Última transação com transações Pix
    [Tags]     CT-037    SZERO-327   breno.freitas    core
    Dado que estou na home do pix                                                      ${pix.cpf_ct037}          ${pix.senha}
    E informo uma chave pix                                                            ${pix.cpf_destinatario}
    E informo um valor válido selecionando a forma de pagamento                        ${pix.valor_pix}
    Quando valido o Token para ver meu extrato
    Então o app apresenta o Extrato Pix com todas as transações realizadas             ${mensagem.extrato_com_lancamentos}

CT38 - Validar extrato pix para clientes que já realizaram transações Pix
    [Tags]     CT-038    SZERO-326   eduardo_azevedo    core
    Dado que estou na home do pix                                                       ${pix.cpf_ct038}      ${pix.senha}
    Quando verifico o card Última transação
    Então o app apresenta a data e valor da última transação realizada

#CT39 - Validar texto sobre o valor do saque - Case 1.3.12
  #  [Tags]     CT-039    SZERO-192   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}       ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Cartão de crédito
  #  Então é apresentado o texto descritivo do cartão de crédito

#CT40 - Validar a exibição das taxas para saque com cartão de crédito - Case 1.3.11
  #  [Tags]     CT-040    SZERO-193   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}       ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Cartão de crédito
  #  Então é apresentada as labels: IOF, Juros, Custo Efetivo Total (CET) e Total a ser lançado na fatura

 #CT41 - Validar o valor do saque no cartão de crédito - Case 1.3.9
  #  [Tags]     CT-041    SZERO-195   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_0_com_cartao}      ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Cartão de crédito
  #  Então é apresentado o texto Agora, o limite do seu cartão será utilizado para fazer um saque      ${PIX_TXT_VIEW_SAQUE_CARTAO}

#CT42 - Validar envio de pix com o saldo zerado na conta corrente e com o valor do pix maior do que o limite de cartão de crédito - Case 1.3.7
  #  [Tags]     CT-042   SZERO-196   vinicius.franca
  #  Dado que estou na tela de favorecidos pix                                           ${pix.cpf_saldo_0_com_cartao}      ${pix.senha}
  #  Quando insiro o valor                                                               ${pix.valor_pix_100}
  #  E clico no botão “Escolher forma de pagamento”
  #  Então a opção Cartão de crédito irá apresentar a mensagem Limite insuficiente

#CT43 - Validar envio de pix com o saldo zerado na conta corrente e com o valor do pix menor do que o limite de cartão de crédito - Case 1.3.6
  #  [Tags]     CT-043   SZERO-197   vinicius.franca
  #  Dado que estou na tela de favorecidos pix                                           ${pix.cpf_saldo_0_com_cartao}      ${pix.senha}
  #  Quando insiro o valor                                                               ${pix.valor_pix}
  #  E clico no botão “Escolher forma de pagamento”
  #  Então visualizo somente a opção Cartão de crédito habilitada

#CT44 - Validar envio de pix com o valor maior do que o saldo disponível na conta corrente e com limite de cartão de crédito - Case 1.3.5
  #  [Tags]     CT-044   SZERO-198   vinicius.franca
  #  Dado que estou na tela de favorecidos pix                                           ${pix.cpf}      ${pix.senha}
  #  Quando insiro o valor                                                               ${pix.valor_pix_100}
  #  E clico no botão “Escolher forma de pagamento”
  #  Então visualizo as opções Cartão de crédito e Saldo + Cartão habilitadas

#CT45 - Selecionar a opção Cartão de crédito - Cliente com saldo e limite no cartão de crédito - Case 1.3.4
  #  [Tags]     CT-045    SZERO-199   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}       ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Saldo da conta
  #  Então sou redirecionado à tela de Revisão

# CT46 - Selecionar a opção Saldo da conta - Cliente com saldo e limite no cartão de crédito - Case 1.3.3
#     [Tags]     CT-046    SZERO-200   breno.freitas
#     Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}       ${pix.senha}     ${pix.valor_pix}
#     Então verifico à tela de Revisão

#CT47 - Selecionar a opção Saldo da conta - Validar envio de pix com o valor menor ou igual do que o saldo disponível na conta corrente e com limite de cartão de crédito - Case 1.3.2
  #  [Tags]     CT-047    SZERO-201   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf_saldo_1000}       ${pix.senha}     ${pix.valor_pix}
  #  Então as opções Saldo da conta, Cartão de crédito e Saldo + Cartão estarão habilitadas

#CT48 - Validar envio de pix com o valor menor do que o saldo disponível na conta corrente e sem cartão de crédito disponível - Case 1.3.1
#    [Tags]     CT-048    SZERO-202   vinicius.franca
#    Dado que estou na tela de favorecidos pix                                           ${pix.cpf_saldo_1000_sem_cartao}      ${pix.senha}
#    Quando insiro o valor                                                               ${pix.valor_pix}
#    E clico no botão “Escolher forma de pagamento”
#    Então a opção Saldo da conta estará habilitada

# Cenário completamente alterado, necessário atualizar e marcar novamente como automatizado na Candidate
# CT49 - Validar qual horário que está habilitado com padrão - (20h)Entrar na faixa noturna e clicar no botão Ir para Enviar
#     [Tags]     CT-049    SZERO-323   eduardo_azevedo
#     Dado que estou dentro da funcionalidade Faixa de horário noturna        ${pix.cpf_ct049}      ${pix.senha}
#     Quando eu clicar no botão Ir para enviar Pix
#     Então deverá ser direcionado para tela de Enviar Pix

# Cenário completamente alterado, necessário atualizar e marcar novamente como automatizado na Candidate
# CT50- Meus Limites PIX - Faixa de horário noturno - Validar qual horário que está habilitado com padrão - (20h)
#     [Tags]     CT-050    SZERO-316   eduardo_azevedo
#     Dado que estou dentro da funcionalidade Faixa de horário noturna        ${pix.cpf_ct050}      ${pix.senha}
#     Então abrirá a tela de faixa noturna
#     E horário padrão deve ser 20h

# Cenário completamente alterado, necessário atualizar e marcar novamente como automatizado na Candidate
# Cenário completamente alterado, necessário atualizar e marcar novamente como automatizado na Candidate
# CT51 - Meus Limites PIX - Faixa de horário noturno - Clicar no botão Alterar horário noturno - Sem token ativo
#     [Tags]     CT-051    SZERO-318   eduardo_azevedo
#     Dado que estou dentro da funcionalidade Faixa de horário noturna        ${pix.cpf_ct051}      ${pix.senha}
#     Quando seleciono a opção 22hs
#     E clico no botão "Alterar horário noturno"
#     Então deverá solicitar ativação do token

# Cenário completamente alterado, necessário atualizar e marcar novamente como automatizado na Candidate
# CT52 - Meus Limites PIX - Faixa de horário noturno - Clicar no botão Alterar horário noturno - Com token ativo
#     [Tags]     CT-052    SZERO-319   eduardo_azevedo
#     Dado que estou na tela de login do Meu BMG
#     Quando finalizo a ativação do meu token SMS                 ${pix.cpf_ct052}     ${pix.senha}
#     Então devo visualizar a mensagem e seguir para a home       ${login.mensagem.token_com_sucesso_cvv}
#     Quando sigo para alterar o horário noturno
#     E seleciono a opção 22hs
#     E clico no botão "Alterar horário noturno"
#     Então deverá solicitar senha eletrônica de seis números

# CT53 - Validar o valor mínimo de R$ 0,01 do saldo da conta
   # [Tags]     CT-053    SZERO-131    vinicius.franca
   # Dado que estou na tela Forma de pagamento                             ${pix.cpf_cadastro}      ${pix.senha}     ${pix.valor_pix}
   # Quando seleciono a opção Saldo + Cartão
   # Então devo visualizar a mensagem “Para continuar, você precisa escolher um valor acima de R$ 0,01”

#CT54 - Não permitir realizar o pagamento informando o valor total do pix após selecionar a opção “Saldo + Cartão”
  #  [Tags]     CT-054    SZERO-133    vinicius.franca    core
  #  Dado que estou na tela Forma de pagamento                            ${pix.cpf_cadastro}      ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Saldo + Cartão
  #  Então devo visualizar a mensagem “Para continuar, você precisa escolher um valor abaixo de R$ 0,10"

#CT55 - Não habilitar botão enquanto o valor a ser utilizado do saldo for menor que R$ 0,01
  #  [Tags]     CT-055    SZERO-134    vinicius.franca    core
  #  Dado que estou na tela Forma de pagamento                            ${pix.cpf_cadastro}      ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Saldo + Cartão
  #  Então o botão Continuar permanece desabilitado

# Cenário completamente alterado, necessário atualizar e marcar novamente como automatizado na Candidate
# CT56 - Meus Limites PIX - Faixa de horário noturno - Clicar no botão Alterar horário noturno - Com token ativo
#     [Tags]     CT-056    SZERO-317   eduardo_azevedo
#     Dado que estou na home do pix                                                       ${pix.cpf_ct056}      ${pix.senha}
#     Quando sigo para alterar o horário noturno
#     E seleciono a opção 22hs
#     Então Deverá habilitar o botão "Alterar horário noturno"

CT57 - Validar a busca da instituição
    [Tags]     CT-057    SZERO-298   bruna.aribeiro    core
    Dado que estou na tela "Escolha um banco"        ${pix.cpf_ct057}    ${pix.senha}
    Quando informo o nome ou código da instituição      ${pix.codigo_banco_bmg}
    Então o app retorna a lista das instituições conforme a pesquisa realizada

CT58 - Validar redirecionamento ao clicar para alterar data de envio na tela de Revisão
    [Tags]     CT-058    SZERO-458   bruna.aribeiro    core
    Dado que estou na tela de favorecidos pix                                           ${pix.cpf_ct058}      ${pix.senha}
    Quando insiro o valor                                                               ${pix.valor_pix_100}
    E clico no toggle Agendar pagamento
    E clico no botão Continuar
    Então sou direcionado para tela de Revisão
    E ao clicar em "Alterar" no campo "Quando será enviado" devo retornar para a tela "Valor do Pix"

CT59 - Validar não permitir selecionar datas passadas
    [Tags]     CT-059    SZERO-457   bruna.aribeiro    core
    Dado que estou na tela de favorecidos pix                                           ${pix.cpf_ct059}      ${pix.senha}
    Quando insiro o valor                                                               ${pix.valor_pix_100}
    E clico no toggle Agendar pagamento
    Então não consigo selecionar uma data menor do que a atual

CT60 - Validar a inserção de textos e caracteres especiais nos campos Agência, Dígito e Conta
    [Tags]     CT-060    SZERO-293   breno.freitas    core
    Dado que estou na tela "Dados bancários"        ${pix.cpf_ct060}    ${pix.senha}
    Quando eu tento inserir textos ou caracteres especiais nos campos "CPF/CNPJ", "Agência", "Conta"
    Então o app não permite que textos e caracteres especiais sejam inseridos

CT61 - Validar que a data do agendamento não seja maior que 120 dias a partir da data atual
    [Tags]     CT-061   SZERO-456   vinicius.franca    core
    Dado que estou na tela de favorecidos pix        ${pix.cpf_ct061}      ${pix.senha}
    Quando clico para agendar o pagamento            ${pix.valor_pix_100}
    Então não consigo selecionar uma data maior que 120 dias a partir da data atual

CT62 - Validar gerar QR Code Dinâmico com dados do pagador
    [Tags]     CT-062    SZERO-543   breno.freitas    core
    Dado que estou na home do pix                      ${pix.cpf_ct062}                      ${pix.senha}
    Quando clico para realizar um QR Code dinâmico     ${pix.valor_pix}
    E preencho os dados do pagador                     ${pix.nome_pagador}              ${pix.cpf_chaves_pix}
    Então gero um QR Code dinâmico com sucesso         ${mensagem.qr_code_com_sucesso}

CT63 - Validar gerar QR Code Dinâmico sem dados do pagador
    [Tags]     CT-063    SZERO-544   vinicius.franca    core
    Dado que estou na home do pix                      ${pix.cpf_ct063}                      ${pix.senha}
    Quando clico para realizar um QR Code dinâmico     ${pix.valor_pix}
    E realizo o fluxo sem informar dados do pagador
    Então gero um QR Code dinâmico com sucesso         ${mensagem.qr_code_com_sucesso}

CT64 - Validar gerar QR Code Estático sem valor
    [Tags]     CT-064    SZERO-545   vinicius.franca    core
    Dado que estou na home do pix                                ${pix.cpf_ct064}                      ${pix.senha}
    Quando clico para realizar um QR Code estático sem valor
    Então gero um QR Code estático com sucesso                   ${mensagem.qr_code_com_sucesso}

CT65 - Validar gerar QR Code Estático com valor
    [Tags]     CT-065    SZERO-546   vinicius.franca    core
    Dado que estou na home do pix                                ${pix.cpf_ct065}                      ${pix.senha}
    Quando clico para realizar um QR Code estático com valor     ${pix.valor_pix}
    Então gero um QR Code estático com sucesso                   ${mensagem.qr_code_com_sucesso}

CT66 - Validar alterar a chave na geração do QR Code
    [Tags]     CT-066    SZERO-547   vinicius.franca    core
    Dado que estou na home do pix                                ${pix.cpf_ct066}                      ${pix.senha}
    Quando clico para realizar um QR Code dinâmico               ${pix.valor_pix}
    E clico em "Editar"                                          ${pix.nome_pagador}             ${pix.cpf_chaves_pix}
    Então sou redirecionado à tela "Minhas chaves"

CT68 - Alterar o valor na geração do QR Code
    [Tags]     CT-068    SZERO-548   vinicius.franca
    Dado que estou na home do pix                                                ${pix.cpf_ct068}                      ${pix.senha}
    Quando clico para realizar um QR Code dinâmico                               ${pix.valor_pix}
    E clico no link do valor na tela de revisão                                  ${pix.nome_pagador}             ${pix.cpf_chaves_pix}
    Então sou redirecionado de volta à tela "Qual o valor que você quer receber?"

CT69 - Validar pagamento com QR code - Sem valor
    [Tags]     CT-069    SZERO-536   breno.freitas    core
    Dado que estou na home do pix                                            ${pix.cpf_ct069}          ${pix.senha}
    Quando seleciono a opção pagar com QR code
    Então devo visualizar a tela de informar o código do pix a ser pago

CT70 - Validar inserir o código do pix a partir da tela de leitura de QR Code
    [Tags]     CT-070    SZERO-270   breno.freitas    core
    Dado que estou na home do pix                     ${pix.cpf_ct070}                      ${pix.senha}
    Quando seleciono a opção pagar com QR code
    Então devo informar o código pix a ser pago       ${pix.qr_code}

#CT72 - Validar PIX para cartão de crédito com limite, mas bloqueado
   # [Tags]     CT-072    SZERO-177  eduardo.azevedo
   # Dado que estou na tela Forma de pagamento                  ${pix.cpf_cartao_bloqueado}       ${pix.senha}     ${pix.valor_pix}
   # Quando verifico a opção “Cartão de crédito”
   # Então é apresentada a opção Cartão de Crédito bloqueado para seleção

# Funcionalidade toda alterada, analisar após o fim da Candidate
# CT73 - Validar alterar horário noturno duas ou mais vezes consecutivamente
#     [Tags]     CT-073   SZERO-320   breno.freitas
#     Dado que cliquei no botão "Alterar horário noturno"                  ${pix.cpf_chaves_pix}      ${pix.senha}
#     E clicar no botão "Alterar horário noturno
#     Quando validar a senha eletrônica
#     Então deverá apresentar a informação que "Já recebemos sua solicitação"        ${pix.mensagem.solicitacao_alteracao_horario}

CT74 - Validar a opção de ler novamente o código pix
    [Tags]     CT-074    SZERO-271   breno.freitas    core
    Dado que estou na home do pix                                     ${pix.cpf_ct074}                      ${pix.senha}
    E informo um código do pix                                        ${pix.qr_code_sem_valor}
    Quando aciono o opção de "Ler novamente'
    Então visualizo a tela anterior para informar o código de QR Code

CT75 - Validar tentativa de devolução pix no valor de R$ 0,00
    [Tags]     CT-075    SZERO-275   vinicius.franca
    Dado que estou na home do pix                  ${pix.cpf_ct075}             ${pix.senha}
    E acesso o meu extrato
    Quando clico em "Devolver" Pix                 ${pix.valor_pix_zerado}
    Então visualizo a mensagem                     ${mensagem.valor_pix_invalido}

CT76 - Enviar Pix hoje a partir da chave CPF
    [Tags]     CT-076    SZERO-559   leonardo.mesquita    core
    Dado que estou na home do pix                                     ${pix.cpf_ct076}          ${pix.senha}
    E informo uma chave pix                                           ${pix.cpf_destinatario}
    E informo um valor válido selecionando a forma de pagamento       ${pix.valor_pix}
    Então sou direcionado para a tela de sucesso

CT81 - Validar pagamento com QR code - Com valor
    [Tags]     CT-081    SZERO-551   vinicius.franca    core
    Dado que estou na home do pix                                     ${pix.cpf_ct081}          ${pix.senha}
    Quando seleciono a opção pagar e pular com QR code
    Então devo visualizar a tela de informar o código do pix a ser pago

CT83 - Editar chave selecionada
    [Tags]     CT-083    SZERO-722   vinicius.franca    core
    Dado que estou na tela de Revisão do Pix                   ${pix.cpf_ct083}     ${pix.senha}     ${pix.valor_pix}
    Quando clico no link Editar do card “Chave selecionada”
    Então sou redirecionado para a lista de contatos

CT85 - Realizar pagamento pelo Pix Copia e Cola com valor
    [Tags]     CT-085    SZERO-273   breno.freitas    core
    Dado que estou na tela de informar o código do pix                 ${pix.cpf_ct085}              ${pix.senha}
    Quando informo um código com valor de pagamento predefinido        ${pix.qr_code}
    Então visualizo a tela de pagamento pix realizado com sucesso

CT87 - Realizar pagamento pelo Pix Copia e Cola sem valor
    [Tags]     CT-087     SZERO-272   eduardo.bazevedo    core
    Dado que estou na home do pix                               ${pix.cpf_ct087}          ${pix.senha}
    E informo um código do pix                                  ${pix.qr_code_sem_valor}
    Quando informo um código sem valor de pagamento predefinido
    Então não devo conseguir seguir para o próximo fluxo

#CT95 - Validar o título da tela de Sucesso - Case 4.2.1
  #  [Tags]     CT-095    SZERO-241   leonardo.mesquita
  #  Dado que estou na tela de enviar pix com token habilitado                		         ${pix.cpf_saldo_mais_cartao}     ${pix.senha}
  #  Quando realizo um pix selecionando a forma de pagamento Saldo + Cartão           ${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
  #  Então é apresentado o texto “Solicitação de pagamento Pix foi realizada com sucesso”

 #CT96 - Validar exibição do modal de taxas especiais
  #  [Tags]     CT-096    SZERO-146   eduardo.bazevedo
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com cartão de crédito      ${pix.cpf_agendamento}     ${pix.senha}     ${pix.chave_celular}    ${pix.valor_pix}     ${PIX_VIEW_PGTO_CARTAO_CREDITO}
  #  Quando clico no botão “Antecipação do Saque-Aniversário FGTS”
  #  Então sou redirecionado à tela home de Empréstimos FGTS
  #  E visualizo a mensagem      ${mensagem.Saque_Aniversário}

#CT97 - Validar exibição da tela home de empréstimos FGTS
 #   [Tags]     CT-097    SZERO-111   eduardo.bazevedo
 #   Dado que vejo a modal de sucesso da conclusão do Pix realizado com cartão de crédito      ${pix.cpf_agendamento}     ${pix.senha}     ${pix.chave_celular}    ${pix.valor_pix}     ${PIX_VIEW_PGTO_CARTAO_CREDITO}
#  Quando clico no botão “Antecipação do Saque-Aniversário FGTS”
 #   Então sou redirecionado à tela home de Empréstimos FGTS

#CT98 - Validar exibição da tela de cartões
 #   [Tags]     CT-098    SZERO-147   eduardo.bazevedo
 #   Dado que vejo a modal de sucesso da conclusão do Pix realizado com cartão de crédito      ${pix.cpf_agendamento}     ${pix.senha}     ${pix.chave_celular}    ${pix.valor_pix}     ${PIX_VIEW_PGTO_CARTAO_CREDITO}
 #   Quando clico no botão “Precisa de mais dinheiro?”
 #   Então devo ser redirecionado à tela home de Cartões

#CT99 - Validar exibição do modal você ainda tem R$X,XX para sacar do seu cartão
#    [Tags]     CT-099    SZERO-149   eduardo.bazevedo
#    Dado que vejo a modal de sucesso da conclusão do Pix realizado com cartão de crédito      ${pix.cpf_agendamento}     ${pix.senha}     ${pix.chave_celular}    ${pix.valor_pix}     ${PIX_VIEW_PGTO_CARTAO_CREDITO}
#    Quando clico no botão “Precisa de mais dinheiro?”
#    Então devo visualizar a mensagem                      ${mensagem.Saque_cartao_credito}

#CT100 - Validar comprovante – Card Dados do pagador - Case 4.2.6
#    [Tags]     CT-100    SZERO-246   leonardo.mesquita
#    Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão	${pix.cpf_saldo_mais_cartao}     ${pix.senha}		${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
#    Quando clico no botão "Ver comprovante"
#    Então o app apresenta a tela com as informações

#CT101 - Validar redirecionamento do botão “Precisa de mais dinheiro?”
  #  [Tags]     CT-101    SZERO-251   eduardo.bazevedo
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com Sado + cartão de crédito      ${pix.cpf_agendamento}     ${pix.senha}     ${pix.chave_celular}    ${pix.valor_pix}     ${pix.valor_pix_01}     ${PIX_VIEW_PGTO_SALDO_E_CARTAO}
  #  Quando clico no botão “Precisa de mais dinheiro?”
  #  Então devo visualizar a mensagem                      ${mensagem.Saque_cartao_credito}

#CT102 - Validar direcionamento ao clicar no no botão Minha conta
  #  [Tags]     CT-102    SZERO-257   eduardo.bazevedo
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com Sado + cartão de crédito      ${pix.cpf_agendamento}     ${pix.senha}     ${pix.chave_celular}    ${pix.valor_pix}     ${pix.valor_pix_01}     ${PIX_VIEW_PGTO_SALDO_E_CARTAO}
  #  Quando clico no botão “Minha conta”
  #  Então sou direcionado para a home da conta

#CT103 - Validar comprovante do saque do cartão - Case 4.2.9
  #  [Tags]     CT-103    SZERO-249   leonardo.mesquita
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão	${pix.cpf_saldo_mais_cartao}     ${pix.senha}		${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
  #  Quando clico no botão “Ver comprovante do saque”
  #  Então é apresentado ao usuario as informações do comprovante de saque

#CT104 - Clicar na seta de voltar da tela Saldo da Conta
  #  [Tags]     CT-104    SZERO-122   vinicius.franca
  #  Dado que estou na tela Forma de pagamento                                           ${pix.cpf}     ${pix.senha}     ${pix.valor_pix}
  #  Quando seleciono a opção Saldo + Cartão
  #  E clico na seta de voltar
  #  Então é apresentado a tela Forma de pagamento

#CT105 - Clicar no botão Ver comprovante - Case 4.2.3
  #  [Tags]     CT-105    SZERO-243   thiago.campos
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão	${pix.cpf_com_saldo_conta}     ${pix.senha}		${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
  #  Quando clico no botão "Ver comprovante"
  #  Então o app redireciona para a tela "Comprovante"

#CT106 - Clicar no botão “Ver comprovante do saque” - Case 4.2.8
  #  [Tags]     CT-106    SZERO-248   thiago.campos
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão	${pix.cpf_com_saldo_conta}     ${pix.senha}		${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
  #  Quando clico no botão “Ver comprovante do saque”
  #  Então sou redirecionado a tela de “Comprovante”

#CT107 - Validar direcionamento ao clicar no botão Enviar Pix - Case 4.2.15
  #  [Tags]     CT-107    SZERO-255   thiago.campos
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão	${pix.cpf_com_saldo_conta}     ${pix.senha}		${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
  #  Quando clico no botão “Enviar PIX”
  #  Então sou direcionado para tela do pix “Enviar PIX”

#CT108 - Validar direcionamento ao clicar no no botão Receber Pix - Case 4.2.16
  #  [Tags]     CT-0108    SZERO-256   leonardo.mesquita
  #  Dado que vejo a modal de sucesso da conclusão do Pix realizado com forma de pagamento saldo + cartão	${pix.cpf_saldo_mais_cartao}     ${pix.senha}		${pix.email_destinatario}        ${pix.valor_pix_20}	    ${pix.valor_retirar_conta}
  #  Quando clico no botão “Receber PIX”
  #  Então sou direcionado para tela do pix “Tipo de Qr Code”

CT111 - Validar busca de favorecido pesquisando pelo nome ou parte do nome
    [Tags]      CT-111   SZERO-2410  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct111}          ${pix.senha}
    Quando pesquiso pelo nome ou parte do nome do contato
    Então o app lista o(s) contato(s) encontrado(s) conforme a pesquisa realizada

CT112 - Validar a busca de saldo
    [Tags]      CT-112   SZERO-2385  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct112}          ${pix.senha}
    Quando clico na label “Toque para mostrar”
    Então o app apresenta a saldo do cliente no formato “R$ X,XX”

CT113 - Validar as 3 telas Walkthrough do botão Ajuda
    [Tags]      CT-113   SZERO-2378  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct113}          ${pix.senha}
    E selecionei um contato pix
    Quando clico no botão Ajuda
    Então o app apresenta a tela “Um novo jeito de pagar e transferir”
    Quando clico na seta para avançar
    Então o app apresenta a tela “É pra todo mundo!”
    Quando clico na seta para avançar
    Então o app apresenta a tela “Como eu faço um Pix?”
    
CT116- Validar botão Cadastrar nova chave Pix
    [Tags]      CT-116   SZERO-2418  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct116}          ${pix.senha}
    Quando clico no botão "Cadastrar nova chave Pix"
    Então sou direcionado ao fluxo de Cadastro de chave na tela "Tipo Chave"

CT117 - Validar a lista de favorecidos vazia
    [Tags]      CT-117   SZERO-2422  renan.bortoletto    core
    Dado que estou na tela de favorecidos pix                                     ${pix.cpf_ct117}          ${pix.senha}
    Quando acesso a tela Pix
    Então o app exibe as mensagens Você ainda não possui chaves em sua lista de contatos Pix

CT118 - Validar ícone do QR Code
    [Tags]      CT-118   SZERO-2409  renan.bortoletto    core
    Dado que estou na tela de favorecidos pix                                     ${pix.cpf_ct118}          ${pix.senha}
    Quando acesso a tela Pix
    E clico no ícone do qr code
    Então o app abre a câmera para a decodificação do qr code

CT119 - Clicar no ícone da lixeira quando só tem uma chave vinculada
    [Tags]      CT-119   SZERO-2412  renan.bortoletto    core
    Dado que estou na tela de favorecidos pix                                     ${pix.cpf_ct119}          ${pix.senha}
    Quando verifico a label "Selecione a chave para enviar"
    E toquei no icone do lapis
    E toquei no icone da lixeira
    Então é apresentado no app a modal "Contato será excluído"

CT122 - Validar o reconhecimento do tipo de chave em um número que pode ser chave CPF ou CNPJ
    [Tags]    CT-122    SZERO-2517    riam.capibaribe    core
    Dado que estou na home do pix                                            ${pix.cpf_ct122}    ${pix.senha}
    E insiro uma chave pix                                                   ${pix.cpf_visual}
    E visualizo que a chave é apresentada como CPF                           ${pix.cpf_visual_format}
    Quando acrescento dígitos para entrar na formatação CNPJ                 ${pix.cnpj_visual}
    Então visualizo que a chave é apresentada como CNPJ                      ${pix.cnpj_visual_format}

CT123 - Validar o reconhecimento do tipo chave E-mail
    [Tags]    CT-123    SZERO-2529    eduardo.bazevedo    core
    Dado que estou na home do pix                    ${pix.cpf_ct123}    ${pix.senha}
    Quando informo uma chave pix                     ${pix.chave_email_valido}
    Então o app habilita o botão para fazer o pix

CT125 - Validar a formatação da máscara da chave abaixo do nome do banco
    [Tags]      CT-125   SZERO-2420  renan.bortoletto    core
    Dado que estou no detalhes do contato na tela "Contato Pix"     ${pix.cpf_ct125}          ${pix.senha}
    Então o app apresenta em qual banco se encontra a chave

CT126 - Pesquisar pelo nome ou parte da chave não cadastrada
    [Tags]      CT-126   SZERO-2430  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct126}          ${pix.senha}
    Quando pesquiso pelo nome ou parte do nome do contato não cadastrada
    Então o app apresenta as mensagens “Não foi encontrada nenhuma chave Pix”

CT127 - Não exibir o toggle Salvar chave Pix nos contatos para contatos já salvos
    [Tags]     CT-127   SZERO-2545   eduardo.bazevedo    core
    Dado que estou na tela Forma de pagamento                        ${pix.cpf_ct127}       ${pix.senha}     ${pix.valor_pix}
    Então não visualizo o toggle "Salvar chave Pix nos contatos"

CT129 - Ocultar o valor do saldo
    [Tags]      CT-129   SZERO-2467  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct129}          ${pix.senha}
    Quando clico na label “Toque para mostrar”
    E clico no ícone do “olho”
    Então o app oculta o valor e apresenta a label Toque para mostrar

CT130 - Pular a exibição do Walkthrough
    [Tags]      CT-130   SZERO-2469  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct130}          ${pix.senha}
    E selecionei um contato pix
    Quando clico no botão Ajuda
    E clico no link “Pular”
    Então o app deve fechar a exibição do walkthrough

CT133 - Validar formatação do valor
    [Tags]      CT-133   SZERO-2507  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct133}          ${pix.senha}
    E selecionei um contato pix
    Quando verifico as cápsulas de valores preestabelecidas
    E insiro o valor a ser enviado
    Então o app não permite que o valor ultrapasse 10 dígitos

CT134 - Validar toggle Salvar chave Pix nos contatos habilitado por default
    [Tags]     CT-134   SZERO-2499   eduardo.bazevedo    core
    Dado que estou na home do pix com token habilitado                 ${pix.cpf_ct134}    ${pix.senha}
    Quando informo uma chave pix                                       ${pix.chave_email_valido}
    E sigo para a tela de revisão sem agendamento                      ${pix.valor_pix_100}
    Então vejo toggle "Salvar chave Pix nos contatos" habilitado por default

CT135 - Validar os lançamentos de débito após pagar QR Code Pix Saque / Pix Troco
    [Tags]     CT-135    SZERO-2511   renan.bortoletto    core
    Dado que estou na home do pix com token habilitado                  ${pix.cpf_ct135}             ${pix.senha}
    E acessei a tela de pix saque e troco
    E inseri o QR Code para pagar
    Quando eu clicar no botão "Continua para revisão"
    E efetivo o pagamento de QR Code Pix Saque e Pix Troco
    E acesso o meu extrato
    Então o app apresenta no extrato da conta corrente os valores que foram debitados referente ao Pix

CT136 - Permitir que o app tenha acesso à câmera na leitura do qr code
    [Tags]      CT-136   SZERO-2432  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct136}          ${pix.senha}
    Quando seleciona a opção pagar com QR code
    Então o app habilita a camera para a leitura de qr code

CT137 - Validar soma de valores das cápsulas
    [Tags]      CT-137   SZERO-2509  renan.bortoletto    core
    Dado que estou na home do pix                                     ${pix.cpf_ct137}          ${pix.senha}
    E selecionei um contato pix
    Quando clico nas cápsulas de valores
    Então o app realiza a soma entre os valores selecionados

CT141 - Habilitar FT Coresec e não permitir o login p/ score de 86 a 100
    [Tags]      CT-141   SZERO-234  renan.bortoletto    core
    Dado que estou na tela de login do Meu BMG
    Quando insiro meus dados                       ${pix.cpf_ct141}      ${login.senha}
    Então o app não permite que o login seja realizado

CT148 - Não permitir gerar QR Code sem possuir chave ativa
    [Tags]      CT-148   SZERO-2550      vinicius.franca    core
    Dado que estou na home do pix                                     ${pix.cpf_ct148}          ${pix.senha}
    Quando clico na opção "Receber Pix"
    Então visualizo a FAQ                                             ${mensagem.faq_receber_pix}
    E visualizo os botões "Cadastrar chave Pix" e "Deixar pra depois"

CT149 - Alterar o valor do QR Code Estático sem valor
    [Tags]    CT-149    SZERO-2391    riam.capibaribe    core
    Dado que estou na home do pix com token habilitado                ${pix.cpf_ct146}        ${pix.senha}
    Quando seleciona a opção pagar com QR code
    E informa um código do pix                                        ${pix.qr_code_pix_sem_valor}
    Então o app exibe a tela de valor, permitindo sua alteração

CT150 - Não realizar o envio do pix com conta bloqueada para débito
    [Tags]      CT-150   SZERO-2427  renan.bortoletto    core
    Dado que estou na home conta bloqueada      ${pix.cpf_ct150}      ${pix.senha}
    Quando clico no botão Enviar o pix
    Então devo visualizar a mensagem            ${pix.mensagem.conta_bloqueada_sucesso}

CT151 - Não validar o saldo na geração de QR Code
    [Tags]     CT-151    SZERO-2434   vinicius.franca    core
    Dado que estou na home do pix                                                                       ${pix.cpf_ct151}                      ${pix.senha}
    Quando insiro o valor do qr code a ser gerado maior do que o valor disponível na conta corrente     ${pix.valor_pix_10m}
    E preencho os dados do pagador                                                                      ${pix.nome_pagador}                        ${pix.cpf_chaves_pix}
    Então gero um QR Code dinâmico com sucesso                                                          ${mensagem.qr_code_com_sucesso}

CT152 - Validar o reconhecimento do tipo chave CNPJ com formatação
    [Tags]    CT-152    SZERO-2525    eduardo.bazevedo    core
    Dado que estou na tela para informa um favorecido pix        ${pix.cpf_ct152}      ${pix.senha}
    E insiro a chave "CNPJ válido com formatação"
    Então vejo o botão com o texto "Fazer Pix para este CNPJ"

CT153 - Validar o reconhecimento do tipo chave CNPJ sem formatação
    [Tags]    CT-153    SZERO-2523    eduardo.bazevedo    core
    Dado que estou na tela para informa um favorecido pix        ${pix.cpf_ct153}      ${pix.senha}
    E insiro a chave "CNPJ válido sem formatação"
    Então vejo o botão com o texto "Fazer Pix para este CNPJ"

CT154 - Não permitir gerar o qr code dinâmico sem valor
    [Tags]     CT-154    SZERO-2549   vinicius.franca    core
    Dado que estou na home do pix                             ${pix.cpf_ct154}                      ${pix.senha}
    Quando não insiro um valor para geração do qr code        ${pix.valor_pix_zerado}
    Então o botão "Continuar para pagador" não é habilitado

CT155 - Validar o reconhecimento do tipo de chave pix
    [Tags]    CT-155    SZERO-2521    eduardo.bazevedo    core
    Dado que estou na tela para informa um favorecido pix         ${pix.cpf_ct155}      ${pix.senha}
    E insiro a chave "celular"
    Quando clico no botão "Transferir para este número"
    Então o app permite que o usuário selecione se o número é uma chave CPF ou Celular

CT156 - Validar os dados do usuário no card “Minhas informações” sem chave cadastrada
    [Tags]     CT-156    SZERO-332   vinicius.franca
    Dado que estou na home do Pix                             ${pix.cpf_ct156}                      ${pix.senha}
    Quando verifico as informações do card Minhas informações
    Então o app apresenta os dados: “Nome do cliente” e a label “Chave não cadastrada”
    E a opção de compartilhar a chave desabilitada

CT158 - Pagar qr code estático - Copia e Cola
    [Tags]     CT-158    SZERO-2441   eduardo.bazevedo    core
    Dado que estou na home do pix com token habilitado     ${pix.cpf_ct146}       ${pix.senha}
    Quando seleciono a opção pagar com QR code
    E informo código o QR code estático - Copia e Cola      ${pix.qr_code}
    E clico no botão "Escolher forma de pagamento"
    E continuo para a revisão do pagamento com o saldo        ${PIX_REVISAO_ENVIAR_PIX}
    Então visualizo a tela de pagamento pix realizado com sucesso

CT159 - Pagar qr code dinâmico - Copia e Cola
    [Tags]     CT-159    SZERO-2437   eduardo.bazevedo    core
    Dado que tenho um QR code dinâmico                  ${pix.cpf_ct146}      ${pix.senha}
    E faço o login com outra conta                      ${pix.cpf_ct159}      ${pix.senha}
    Quando seleciono a opção pagar com QR code
    E informo o código do QR code dinâmico
    E confirmo o pagamento
    Então visualizo a tela de pagamento pix realizado com sucesso

CT160 - Excluir contato com única chave vinculada
    [Tags]      CT-160   SZERO-2537  renan.bortoletto    core
    Dado que estou na home do pix com token habilitado        ${pix.cpf_ct160}      ${pix.senha}
    E adiciono um contato com para excluir
    Quando excluo o contato com apenas uma chave cadastrada
    Então visualizo a notificação de exclusão

CT162 - Não permitir envio de pix para a mesma conta
    [Tags]      CT-162   SZERO-2548  renan.bortoletto    core
    Dado que estou na tela de enviar pix com token habilitado        ${pix.cpf_ct162}  ${pix.senha}
    Quando insiro o CPF da mesma conta e o valor do pix
    Então vejo a mensagem                                            ${pix.mensagem.pix_para_mesma_conta}

CT164 - Preencher campo descrição na geração do qr code
    [Tags]     CT-164    SZERO-2433   eduardo.bazevedo    core
    Dado que tenho um QR code dinâmico                  ${pix.cpf_ct146}      ${pix.senha}
    E faço o login com outra conta                      ${pix.cpf_ct164}      ${pix.senha}
    Quando seleciono a opção pagar com QR code
    E informo o código do QR code dinâmico
    E confirmo o pagamento
    Então visualizo a tela de pagamento pix realizado com sucesso
    E vejo a mensagem no comprovante                                   ${pix.descricao_qr_code}

CT165 - Ocultar o botão Cadastrar nova chave se tiver 5 chaves listadas
    [Tags]     CT-165   SZERO-2544  matheus.ciuffi    core
    Dado que estou na home do pix    ${pix.cpf_ct165}  ${pix.senha}
    Quando clico em 'Ver minhas chaves'
    E possuo 5 chaves ativas ou pendentes
    Então o app não apresenta o botão "Cadastrar nova chave"

CT168 - Não permitir alteração no valor do QR Code
    [Tags]     CT-168   SZERO-2547  renan.bortoletto    core
    Dado que estou na home do pix    ${pix.cpf_ct168}  ${pix.senha}
    Quando estou na tela de revisão do QR Code
    Então o app não permite que o cliente altere o valor do qr code

CT169 - Validar o reconhecimento do tipo de chave Aleatória sem formatação
    [Tags]     CT-169   SZERO-2615  matheus.ciuffi    core
    Dado que estou na tela Enviar Pix    ${pix.cpf_ct169}      ${pix.senha}
    Quando insiro uma chave aleatória sem formatação
    Então o app deve habilitar o botão “Fazer Pix para esta chave aleatória”.

CT170 - Validar o reconhecimento do tipo de chave celular sem o código do país
    [Tags]     CT-170   SZERO-2617  matheus.ciuffi    core
    Dado que estou na tela Enviar Pix    ${pix.cpf_ct170}      ${pix.senha}
    Quando insiro um <telefone> válido com o código do país
    Então o app habilita o botão “Fazer Pix para este Celular”.

CT174 - Clicar no ícone da lixeixa quando tiver mais de uma chave vinculada 
    [Tags]     CT-174   SZERO-2411  renan.bortoletto    core
    Dado que estou no "Meus contatos pix" com token habilitado       ${pix.cpf_ct174}      ${pix.senha}
    E cadastrei mais de uma chave pix do mesmo contato
    E entrei dentro do contato com duas chave pix
    Quando aparece o modal de apagar a chave pix
    Então vejo a mensagem    ${mensagem.chave_pix_excluida_sucesso}

CT178 - Validar permissão de cadastro de mais de uma chave email
    [Tags]     CT-178   SZERO-2478  renan.bortoletto    core
    Dado que estou na home do minhas chaves com token habilitado  ${pix.cpf_ct178}  ${pix.senha}
    Quando realizo o cadastro de mais de uma chave pix do tipo email
    Então o app permite que seja cadastrada mais uma chave tipo email
    
CT180 - Enviar Pix e validar o crédito no extrato da conta corrente do cliente recebedor
    [Tags]      CT-180   SZERO-2518  renan.bortoletto    core
    Dado que estou na home do pix com token cvv habilitado                ${pix.cpf_ct180}  ${pix.senha}    ${pix.cvv_ct180}
    Quando envio o pix para a outra conta
    Então quando acesso a outra conta vejo o registro no extrato

##Removido hml
#CT181 - Não permitir o pagamento de qr code se o limite por período estiver estourado.    
#    [Tags]      CT-181   SZERO-2551  riam.capibaribe    core
#    Dado que estou na home do pix com token SMS habilitado   ${pix.cpf_ct181}  ${pix.senha}
#    Quando faço o pagamento via QR code com o limite estourado    ${pix.qr_code_sem_valor}
#    Então visualizo a mensagem    ${mensagem.limite_insuficiente}
