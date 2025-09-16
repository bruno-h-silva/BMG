*** Settings ***
Resource    ../resources/base.robot
       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${boletos.mensagem}

*** Test Cases ***
CT01 - Validar no menu lateral Pagar de Pj não mostra a opção Boletos DDA
    [Tags]    CT-001    SZERO-877    iago.ramos   core
    Dado que cliente acessa o menu lateral conta PJ   ${boletos.pj_ct01}    ${boletos.senha}
    Quando clico no botão Pagar no Menu Lateral
    Então não visualizo o botão de “Boletos DDA” no menu lateral

CT02 - Validar na home de pagar de Pj não mostra a opção “Boletos- DDA”
    [Tags]    CT-002    SZERO-876    iago.ramos   core
    Dado que estou na home do aplicativo conta PJ    ${boletos.pj_ct02}    ${boletos.senha}
    Quando clico no botão Pagar
    Então não visualizo o botão de “Boletos DDA”

CT03 - Validar menu lateral Minha conta de Pj não mostra a opção Boletos DDA
    [Tags]    CT-003    SZERO-878    iago.ramos   core
    Dado que cliente acessa o menu lateral conta PJ   ${boletos.pj_ct03}    ${boletos.senha}
    Quando o cliente clica em "minha conta"
    Então não visualizo o botão de “Boletos DDA” na minha conta

CT04 - Validar desativar e ativar o DDA
    [Tags]    CT-004    SZERO-892    SZERO-893    iago.ramos  core
    Dado que estou na home do aplicativo    ${boletos.cpf_ct004}    ${extrato.senha}
    Quando realizo o fluxo de desativação do DDA com sucesso
    Então visualizo que desabilitei o DDA com sucesso
    E sou redirecionado à home de conta
    E Ativo novamente o DDA

CT05 - Validar pagar boleto em dia
    [Tags]    CT-005    SZERO-889    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct005}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    Então visualizo que foi feito o pagamento
    E consigo visualizar o comprovante de pagamento
    E consigo visualizar no extrato o meu pagamento realizado
    E consigo visualizar no extrato o meu pagamento

CT06 - Validar não pagar boleto em dia sem saldo
    [Tags]    CT-006    SZERO-891    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct006}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto até a seleção de pagamento
    Então sou direcionado a uma tela de saldo insuficiente

CT07 - Validar não pagar boleto em dia caso passe senha incorreta
    [Tags]    CT-007    SZERO-890    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct007}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto até a tela de senha
    E digito a senha errada
    Então recebo um pop-up de senha inválida

CT08 - Validar agendar pagamento de um boleto com saldo
    [Tags]    CT-008    SZERO-883    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto futuro em dia    ${boletos.cpf_ct008}    ${boletos.senha}
    Quando realizo o fluxo de agendamento do pagamento do boleto
    Então visualizo que foi agendado o pagamento
    E visualizo meu agendamento na aba Futuros do Extrato
    E consigo visualizar o comprovante de agendamento do boleto

CT09 - Validar agendar pagamento de boleto sem saldo
    [Tags]    CT-009    SZERO-902    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto futuro em dia    ${boletos.cpf_ct009}    ${boletos.senha}
    Quando realizo o fluxo de agendamento do pagamento do boleto
    Então visualizo que foi agendado o pagamento
    E visualizo meu agendamento na aba Futuros do Extrato
    E consigo visualizar o comprovante de agendamento do boleto

CT10 - Validar na home conta de Pj não mostra o banner de “Boletos- DDA”
    [Tags]    CT-010    SZERO-904    iago.ramos  core
    Dado que estou logado na home conta PJ
    Então não visualizo o banner de “Boletos DDA"

CT11 - Validar não agendar pagamento de um boleto ao digitar senha incorreta
    [Tags]    CT-011    SZERO-884    iago.ramos
    Dado que estou na página Boletos DDA após gerar boleto futuro em dia    ${boletos.cpf_ct011}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto até a tela de senha
    E digito a senha errada
    Então recebo um modal de senha inválida

CT12 - Validar pagar boleto em atraso
    [Tags]    CT-012    SZERO-886    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto vencido      ${boletos.cpf_ct012}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em atraso com senha válida
    Então visualizo que foi feito o pagamento
    E consigo visualizar o comprovante de pagamento
    E consigo visualizar no extrato o meu pagamento realizado
    E consigo visualizar no extrato o meu pagamento

CT13 - Validar não pagar boleto em atraso sem saldo
    [Tags]    CT-013    SZERO-887    iago.ramos  core
    Dado que estou na página Boletos DDA após gerar boleto vencido    ${boletos.cpf_ct013}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em atraso até a seleção de pagamento
    Então sou direcionado a uma tela de saldo insuficiente

CT14 - Validar não pagar boleto em atraso caso passe senha incorreta
    [Tags]    CT-014    SZERO-888    iago.ramos
    Dado que estou na página Boletos DDA após gerar boleto vencido    ${boletos.cpf_ct014}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto boleto em atraso até a tela de senha
    E digito a senha errada
    Então recebo um modal de senha inválida

CT15 - Validar visualizar todos boletos cadastrados no DDA
    [Tags]    CT-015    SZERO-882    iago.ramos  core
    Dado que estou na home do aplicativo após gerar boleto em dia    ${boletos.cpf_ct015}    ${boletos.senha}
    Quando acesso a página de Boletos DDA
    Então sou direcionado a uma tela com todos os boletos cadastrados no meu CPF

CT16 - Validar cancelar agendamento de um boleto
    [Tags]    CT-016    SZERO-885    iago.ramos  core
    Dado que possuo um boleto agendado
    Quando realizo o fluxo de cancelar o agendamento do boleto
    Então o agendamento do boleto é cancelado
    E consigo reagendar este boleto

CT17 - Validar cliente com conta bloqueada não consegue acessar a tela de pagar através do Pagar na home Conta
    [Tags]    CT-017    SZERO-1577    iago.ramos  core
    Dado que estou na home do aplicativo    ${boletos.cpf_ct017}    ${boletos.senha}
    Quando clico no botão Pagar
    E clico no botão “Código de barras"
    Então devo visualizar uma mensagem que a conta esta bloqueada    ${mensagem.conta_bloqueada}

CT18 - Validar cliente com conta bloqueada não consegue acessar a tela de Pagar conta através do Pagar no menu lateral
    [Tags]    CT-018    SZERO-1578    iago.ramos  core
    Dado que cliente acessa o menu lateral    ${boletos.cpf_ct018}    ${boletos.senha}
    Quando clico no botão Pagar no Menu Lateral
    E clico no botão Pagar Conta no Menu Lateral
    Então devo visualizar uma mensagem que a conta esta bloqueada    ${mensagem.conta_bloqueada}

CT19 - Validar cliente com conta bloqueada não consegue acessar a tela de Pagar conta através do Minha conta no menu lateral
    [Tags]    CT-019   SZERO-1579   iago.ramos    core
    Dado que cliente acessa o menu lateral    ${boletos.cpf_ct019}    ${boletos.senha}
    Quando o cliente clica em "minha conta"
    E clico no botão Pagar no Menu Lateral
    E clico no botão Pagar Conta no Menu Lateral
    Então devo visualizar uma mensagem que a conta esta bloqueada    ${mensagem.conta_bloqueada}

CT20 - Validar na home de pagar de Pj não mostra a opção Fazer depósito
    [Tags]    CT-020    SZERO-1561    iago.ramos    core
    Dado que estou na home do aplicativo conta PJ    ${boletos.cpf_ct020}    ${boletos.senha}
    Então não deve mostrar a opção de Fazer Depósito

CT21 - Validar erro na digitação do código de barras do boleto
    [Tags]    CT-021   SZERO-1572   iago.ramos
    Dado que cliente acessa o menu lateral após validar Token resumido      ${boletos.cpf_ct021}    ${boletos.senha}
    E clico no botão Pagar no Menu Lateral diretamente
    E clico no botão Pagar Conta no Menu Lateral
    Quando o usuário informa o código de barra com erro de digitação    ${boletos.qr_code_invalido}
    Então devo visualizar a mensagem                                    ${mensagem.codigo_invalido}

CT22 - Validar não gerar boleto depósito com uma data anterior à atual
    [Tags]    CT-022   SZERO-1570   iago.ramos
    Dado que estou na tela Depósito via boleto bancário                         ${boletos.cpf_ct022}    ${boletos.senha}
    Quando informo um valor para depósito                                       ${boletos.valor_minimo_deposito}
    Então não consigo informar uma data retroativa à data atual

CT23 - Validar não gerar boleto com uma data 35 dias superior à atual
    [Tags]    CT-023   SZERO-1571   iago.ramos
    Dado que estou na tela Depósito via boleto bancário                         ${boletos.cpf_ct023}    ${boletos.senha}
    Quando informo um valor para depósito                                       ${boletos.valor_minimo_deposito}
    Então não consigo informar uma data superior a 35 dias ante a data atual

#CT24 - Validar detalhes de boleto com valor de multa
#    [Tags]    CT-024    SZERO-1576    rafael_marques     core
#    Dado que estou na home do aplicativo após gerar boleto com multa de 10%    ${boletos.cpf_ct024}    ${boletos.senha}
#    Quando acesso a tela de pagar por código de barras pelo menu lateral
#    E informo um codigo de barras com valor de multa
#    Então visualizo nos seus detalhes o resumo da conta e o valor da multa

CT25 - Validar pagar boleto depósito através da digitação do código de barras
    [Tags]    CT-025   SZERO-1563   iago.ramos    core
    Dado que cliente acessa o menu lateral após validar Token resumido     ${boletos.cpf_ct025}    ${boletos.senha}
    E clico no botão Pagar no Menu Lateral diretamente
    E clico no botão Pagar Conta no Menu Lateral
    Quando insiro um código de barras válido                      ${boletos.cpf_ct012}
    E confirmo o pagamento do boleto
    Então visualizo o comprovante de pagamento
    E o botão "Compartilhar comprovante" estará habilitado

CT26 - Validar ícone X após pagar um boleto
    [Tags]    CT-026    SZERO-1595    iago.ramos
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct026}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    E clico no ícone “X” da tela boleto pago com sucesso
    Então sou direcionado para a tela Meus Boletos - DDA

CT27 - Validar novo pagamento após pagar boleto
    [Tags]    CT-027    SZERO-1594    iago.ramos     core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct027}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    E clico no botão “Novo Pagamento” da tela boleto pago com sucesso
    Então sou direcionado para a tela Meus Boletos - DDA

CT28 - Validar mais detalhes de boleto e acessar home Conta após pagar boleto
    [Tags]    CT-028    SZERO-1592    iago.ramos     core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct028}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia validando detalhes com senha válida
    E clico no botão “Minha conta” da tela boleto pago com sucesso
    Então sou direcionado para a home da conta

CT29 - Validar voltar após pagar boleto e visualizar os detalhes deste na aba saída no Extrato
    [Tags]    CT-029    SZERO-1593    iago.ramos     core
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct029}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    E clico no botão “Voltar” da tela boleto pago com sucesso
    Então sou direcionado para a tela Meus Boletos - DDA
    E consigo visualizar meu pagamento feito na opção “Saída” no Extrato

CT30 - Validar ver extrato após realizar pagamento de um boleto
    [Tags]    CT-030    SZERO-1596    iago.ramos     core
    Dado que estou na página Boletos DDA após gerar boleto futuro em dia    ${boletos.cpf_ct030}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    E clico no botão “Ver meu extrato” da tela boleto pago com sucesso
    Então sou direcionado para a tela de Extrato
    E consigo ver meu pagamento quando clico na opção “Tudo” do Extrato

CT31 - Validar não gerar boleto depósito com valor abaixo do mínimo
    [Tags]    CT-031    SZERO-1566    iago.ramos     core
    Dado que estou na tela Depósito via boleto bancário    ${boletos.cpf_ct031}    ${boletos.senha}
    Quando informo um valor menor do que o mínimo
    Então visualizo uma mensagem informando que o "Valor deve ser maior que o mínimo"

CT32 - Validar não gerar boleto depósito com valor acima do máximo
    [Tags]    CT-032    SZERO-1567    iago.ramos     core
    Dado que estou na tela Depósito via boleto bancário    ${boletos.cpf_ct032}    ${boletos.senha}
    Quando informo um valor maior do que o máximo
    Então visualizo uma mensagem informando que o "Valor deve ser menor que o máximo"

CT33 - Validar gerar boleto depósito com sucesso
    [Tags]    CT-033    SZERO-1565    iago.ramos   core
    Dado que estou na tela Depósito via boleto bancário               ${boletos.cpf_ct033}      ${boletos.senha}
    Quando informo um valor e seleciono a data de vencimento atual    ${boletos.valor_minimo_deposito}
    Então consigo gerar meu boleto depósito com sucesso
    E devo validar o código de barras, botão copiar e botão baixar

CT34 - Validar não gerar mais de 2 boletos por dia
    [Tags]    CT-034   SZERO-1597   iago.ramos
    Dado que estou na tela Depósito via boleto bancário após gerar dois boletos em um dia    ${boletos.cpf_ct034}    ${boletos.senha}
    Quando informo um valor para depósito via boleto                            ${boletos.valor_minimo_deposito}
    Então visualizo uma mensagem informando que “Não é possível gerar mais que dois boletos por dia“       ${mensagem.limite_boletos_dia}

CT35 - Validar não gerar boleto depósito aos finais de semana
    [Tags]    CT-035    SZERO-1568    iago.ramos
    Dado que estou na tela Depósito via boleto bancário    ${boletos.cpf_ct035}    ${boletos.senha}
    Quando informo um valor e informo uma data que cai no final de semana
    Então visualizo uma mensagem informando "A data de vencimento não pode ser em finais de semana"

CT36 - Validar o botão Boletos DDA em pagamentos cliente com conta bloqueada
    [Tags]    CT-036    SZERO-2683    iago.ramos
    Dado que cliente acessa o menu lateral                        ${boletos.cpf_ct036}    ${boletos.senha}
    E clico no botão Pagar no Menu Lateral diretamente
    Entao devo ser direcionado a um menu com várias opções de pagamentos

CT37 - Realizar o agendamento D+2
    [Tags]    CT-037    SZERO-2692    iago.ramos      core
    Dado que estou na home do aplicativo após gerar boleto de pagamento de dois dias uteis   ${boletos.cpf_ct037}    ${boletos.senha}
    Quando seleciono a opção agendar data especifica com dois dias uteis
    Então deve mostrar a opção de ativar o token

CT38 - Realizar o agendamento D+1
    [Tags]    CT-038    SZERO-2691    iago.ramos     core
    Dado que estou na home do aplicativo após gerar boleto de pagamento   ${boletos.cpf_ct038}    ${boletos.senha}
    Quando seleciono a opção agendar data especifica
    Então deve mostrar a tela efetivação

CT39 - Validar que o valor do desconto seja aplicado quando realizar o agendamento antes do vencimento
    [Tags]    CT-039    SZERO-2685    iago.ramos
    Dado que estou na página Boletos DDA após gerar boleto em dia    ${boletos.cpf_ct039}    ${boletos.senha}
    Quando realizo o fluxo de pagamento do boleto em dia com senha válida
    Então visualizo que foi feito o pagamento
    E consigo visualizar o comprovante de pagamento
    E consigo visualizar no extrato o meu pagamento realizado
    E consigo visualizar no extrato o meu pagamento

CT40 - Validar que o valor do desconto seja aplicado quando realizar o agendamento antes do vencimento
    [Tags]    CT-040    AUT-290    iago.ramos    core
    Dado que estou na página Home do APP após gerar boleto futuro com desconto    ${boletos.cpf_ct040}    ${boletos.senha}
    Quando sigo o fluxo de agendamento de boletos DDA até a tela Detalhes do Pagamento
    Então deve mostrar a tela de detalhes com o valor total com o desconto aplicado
