*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${seguranca.mensagem}

*** Test Cases ***
CT01 - Cliente sem cartão - Acessar funcionalidade Esqueci minha senha – Modal esqueci minha senha
    [Tags]     CT-001    AUT-113    uilen.moreira
    Dado que informei meu CPF na tela de identificação        ${seguranca.cpf_ct001}
    Quando clico em "Esqueci a senha"
    Então é apresentado o modal com as mensagens    ${mensagem.texto_botao_vamos_comecar}    ${mensagem.esqueci_senha_prova_de_vida}    ${mensagem.esqueci_senha_info_cartoes}    ${mensagem.esqueci_senha_info_sem_cartao}

CT02 - Login através da tela "Abra sua conta"
    [Tags]     CT-002   AUT-114    vinicius.franca
    Dado que estou na home de abra sua Conta
    Quando informo um CPF ja cadastrado                    ${seguranca.cpf_ct002}
    Então irá exibir uma modal informando que já é um cliente

CT03 - Cliente com cartão – Modal ativar token
    [Tags]      CT-003   AUT-109  vinicius.franca    core
    Dado que acessei o APP
    Quando realizo o login com usuário cartão ativo           ${seguranca.cpf_ct002}   ${seguranca.senha}
    Então o sistema exibe a modal informativo “Ativar token”
    E o botão “Vamos começar!” estará habilitado

CT04 - Cliente sem cartão – Nova senha informada igual a anterior
    [Tags]     CT-004    AUT-110  vinicius.franca    core
    Dado que informei meu CPF na tela de identificação        ${seguranca.cpf_ct004}
    Quando clico em "Esqueci a senha"
    E informo uma senha igual a que está cadastrada
    Então apresentará uma mensagem informando que a senha é inválida

CT05 - Cliente sem cartão – Confirmação da nova senha diferente da digitada
    [Tags]     CT-005    AUT-111  vinicius.franca    core
    Dado que informei meu CPF na tela de identificação             ${seguranca.cpf_ct005}
    Quando clico em "Esqueci a senha"
    E redigito a senha diferente da informada
    Então a regra correspondente ficará com a label em vermelho
    E o botão continuar ficará desabilitado                        ${mensagem.mesma_senha}

CT06 - Cliente sem cartão – Validar formato da nova senha
    [Tags]     CT-006    AUT-112  vinicius.franca    core
    Dado que informei meu CPF na tela de identificação             ${seguranca.cpf_ct006}
    Quando clico em "Esqueci a senha"
    E digito a senha não respeitando as regras
    Então a regra correspondente ficará com a label em vermelho - números iguais
    E o botão continuar ficará desabilitado                        ${mensagem.senha_numeros_iguais}

CT07 - Cliente não possui cartão - Informar senha incorreta
    [Tags]    CT-007    AUT-98   vinicius.franca    core
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"650.00"    ${seguranca.cpf_ct007}    ${pagamentos.senha}
    Quando o cliente tenta finalizar o fluxo de pagamento sem validar o 3º fator
    Então recebe mensagem de senha invalida

CT08 - Cliente não possui cartão - Agendar pagamento
    [Tags]    CT-008    AUT-99    vinicius.franca    core
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "futuro" de R$"650.00"    ${seguranca.cpf_ct008}    ${seguranca.senha}
    Quando finalizo o fluxo de agendamento de pagamentos validando o 3º fator
    Então devo concluir o agendamento com sucesso

CT09 - Cliente não possui cartão - Pagamento
    [Tags]    CT-009    AUT-105    vinicius.franca    core
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"650.00"    ${seguranca.cpf_ct009}    ${seguranca.senha}
    Quando finalizo o fluxo de pagamentos validando o 3º fator
    Então devo concluir o pagamento com sucesso

CT010 - Cliente possui cartão - Agendar pagamento
    [Tags]    CT-010    AUT-101    vinicius.franca    core
    Dado que estou na home do aplicativo após gerar boleto de pagamento de R$650,00 token cvv   ${seguranca.cpf_ct010}    ${seguranca.senha}    ${seguranca.cvv_ct010}
    Quando finalizo o fluxo de agendamento de pagamentos com cartao
    Então devo concluir o agendamento com sucesso

CT011 - Cliente não possui cartão - Agendar transferência
    [Tags]    CT-011    AUT-100    vinicius.franca   core
    Dado que eu acesse a opção "Transferir dinheiro"    ${seguranca.cpf_ct011}    ${seguranca.senha}
    Quando realizo um agendamento de transferência com valor para "ativar" o 3º fator
    E valido o 3º fator com sucesso
    Então o agendamento da transferência é realizado com sucesso

CT012 - Cliente não possui cartão - transferência
    [Tags]    CT-012    AUT-106    vinicius.franca    core
    Dado que eu acesse a opção "Transferir dinheiro"    ${seguranca.cpf_ct012}    ${seguranca.senha}
    Quando realizo transferência com valor para ativar o 3º fator
    E valido o 3º fator com sucesso
    Então transferência é realizada com sucesso

CT013 - Sem cartão ativo - Transferência
    [Tags]    CT-013    AUT-107    vinicius.franca    core
    Dado que eu acesse a opção "Transferir dinheiro"    ${seguranca.cpf_ct013}    ${seguranca.senha}
    Quando realizo transferência com valor para ativar o 3º fator
    E valido o 3º fator com sucesso
    Então transferência é realizada com sucesso

CT014 - Cartão ativo - Transferência
    [Tags]    CT-014    AUT-108    vinicius.franca    core
    Dado que eu acesse a opção "Transferir dinheiro" com cartao    ${seguranca.cpf_ct014}    ${seguranca.senha}    ${seguranca.cvv_ct014}
    Quando realizo transferência com valor para ativar o 3º fator
    E valido o 3º fator com cartao
    Então transferência é realizada com sucesso

CT015 - Cartão ativo - Agendar transferência - Editar agendamento
    [Tags]    CT-015    TQA-377    uilen.moreira    core
    Dado que tenha agendamento de transferencia que "ultrapasse" o limite diario - com cartao    ${seguranca.cpf_ct015}    ${seguranca.senha}    ${seguranca.cvv_ct015}
    E edito a transferencia para o valor de R$"700,00"
    E digito a senha do cartao
    Então o agendamento da transferência é realizado com sucesso

CT016 - Sem cartão ativo - Informar resposta incorreta
    [Tags]    CT-016    TQA-371   uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"650.00"   ${seguranca.cpf_ct016}    ${seguranca.senha}
    Quando o cliente tenta finalizar o fluxo de pagamento sem validar o 3º fator
    Então recebe mensagem de senha invalida

CT017 - Cartão ativo - Informar senha incorreta
    [Tags]    CT-017    TQA-443   uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token cartao" após gerar boleto de pagamento "em dia" de R$"650.00"   ${seguranca.cpf_ct017}    ${seguranca.senha}    ${seguranca.cvv_ct017}
    Quando o cliente tenta finalizar o fluxo de pagamento informando senha "invalida"
    Então recebe mensagem de senha invalida

CT018 - Cliente abaixo limite diário - Informar resposta incorreta
    [Tags]    CT-018    TQA-372   uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"10.00"   ${seguranca.cpf_ct018}    ${seguranca.senha}
    Quando o cliente tenta finalizar o fluxo de pagamento informando senha "invalida"
    Então recebe mensagem de senha invalida

CT019 - Sem cartão ativo – Modal ativar token - Pagamento
    [Tags]    CT-019    TQA-374    uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"650.00"    ${seguranca.cpf_ct019}    ${seguranca.senha}
    Quando finalizo o fluxo de pagamentos validando o 3º fator
    Então devo concluir o pagamento com sucesso

CT020 - Cliente não possui cartão - Retornar para a home - Transferência - Editar agendamento
    [Tags]    CT-020    TQA-373    uilen.moreira
    Dado que tenho uma transferencia realizada para "ativar" o 3º fator   ${seguranca.cpf_ct020}    ${seguranca.senha}
    E edito a transferencia para o valor de R$"600,00"
    E valido o 3º fator com sucesso
    Então o agendamento da transferência é realizado com sucesso

CT021 - Cliente abaixo limite diário - Agendar transferência - Editar agendamento
    [Tags]    CT-021    TQA-379    uilen.moreira
    Dado que tenho uma transferencia realizada para "nao ativar" o 3º fator   ${seguranca.cpf_ct021}    ${seguranca.senha}
    E edito a transferencia para o valor de R$"10,00"
    E digito a senha eletronica
    Então o agendamento da transferência é realizado com sucesso

CT022 - Cliente abaixo limite diário - Transferência
    [Tags]    CT-022    TQA-381    uilen.moreira
    Dado que eu acesse a opção "Transferir dinheiro"   ${seguranca.cpf_ct022}    ${seguranca.senha}
    Quando realizo uma transferência com valor para "nao ativar" o 3º fator
    E digito a senha eletronica
    Então transferência é realizada com sucesso

CT023 - Cartão ativo - Modal validação da senha do cartão - Retornar para a home - Pagamento 
    [Tags]    CT-023    TQA-376   uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token cartao" após gerar boleto de pagamento "em dia" de R$"650.00"   ${seguranca.cpf_ct023}    ${seguranca.senha}    ${seguranca.cvv_ct023}
    Quando o cliente tenta finalizar o fluxo de pagamento informando senha "valida"
    Então devo concluir o pagamento com sucesso

CT024 - Cliente abaixo limite diário - Realizar pagamento
    [Tags]    CT-024    TQA-378   uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"10.00"   ${seguranca.cpf_ct024}    ${seguranca.senha}
    Quando o cliente tenta finalizar o fluxo de pagamento informando senha "valida"
    Então devo concluir o pagamento com sucesso

CT025 - Cliente abaixo limite diário - Agendar pagamento
    [Tags]    CT-025    TQA-483    uilen.moreira
    Dado que estou na home do aplicativo autenticado por "token sms" após gerar boleto de pagamento "em dia" de R$"10.00"    ${seguranca.cpf_ct025}    ${seguranca.senha}
    Quando o cliente tenta finalizar o fluxo de pagamento informando senha "valida"    Agendar
    Então devo concluir o agendamento com sucesso

CT026 - Sem cartão ativo - Agendar transferência - Editar Agendamento
    [Tags]    CT-026    TQA-486    uilen.moreira
    Dado que tenho uma transferencia realizada para "ativar" o 3º fator   ${seguranca.cpf_ct026}    ${seguranca.senha}
    E edito a transferencia para o valor de R$"700,00"
    E valido o 3º fator com sucesso
    Então o agendamento da transferência é realizado com sucesso

CT027 - Cliente com cartão – Modal esqueci minha senha
    [Tags]     CT-027    TQA-582    uilen.moreira
    Dado que informei meu CPF na tela de identificação        ${seguranca.cpf_ct027}
    Quando clico em "Esqueci a senha"
    Então é apresentado o modal com as mensagens    ${mensagem.texto_botao_vamos_comecar}    ${mensagem.esqueci_senha_prova_de_vida}    ${mensagem.esqueci_senha_info_cartoes}    ${mensagem.esqueci_senha_info_sem_cartao}

CT028 - Cliente digital sem senha – Modal primeiro acesso
    [Tags]     CT-028    TQA-361   uilen.moreira    core
    Dado que informei meu CPF na tela de identificação        ${seguranca.cpf_ct028}
    Então é apresentado o modal com as mensagens    ${mensagem.texto_botao_vamos_comecar}    ${mensagem.primeiro_acesso_tirar_selfie}    ${mensagem.primeiro_acesso_codigo_sms}    ${mensagem.primeiro_acesso_cadastrar_senha}

CT029 - Realizar login com cliente reprovado
    [Tags]     CT-029    TQA-597   uilen.moreira
    Dado que informei meu CPF na tela de identificação        ${seguranca.cpf_ct029}
    Então é apresentado o modal com as mensagens    ${mensagem.texto_botao_entendi}    ${mensagem.mesa_cliente_reprovado}

CT030 - Realizar login com cliente reprovado
    [Tags]     CT-030    TQA-598   uilen.moreira    core
    Dado que informei meu CPF na tela de identificação        ${seguranca.cpf_ct030}
    Então é apresentado o modal com as mensagens    ${mensagem.mesa_cliente_pendente}

CT031 - Cliente sem cartão – Retornar para o login
    [Tags]     CT-031    TQA-585   uilen.moreira    core
    Dado que seleciono a opcao de "Esqueci a senha" ao logar     ${seguranca.cpf_ct031}
    Quando insiro uma nova senha
    Então sou direcionado para a tela com o texto "Digite seu CPF"
