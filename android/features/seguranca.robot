*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${seguranca.mensagem}

*** Test Cases ***
CT001 - Login através da tela Abra sua conta
    [Tags]      CT-001   SZERO-2730  renan.bortoletto    core
    Dado que o CPF informado já possui conta
    Quando acesso a opção Abra sua Conta informando o CPF    ${seguranca.cpf_ct001}
    Então irá exibir uma modal informando que já é um cliente

CT002 - Login com CPF inválido
    [Tags]      CT-002   SZERO-2731  renan.bortoletto    core
    Dado que o CPF informado nao possui conta
    Quando acesso a opção Abra sua Conta informando o CPF invalido    ${seguranca.cpf_ct002}
    Entao ira mostrar mensagem informando que o CPF está inválido

CT003 - Cliente sem cartão – Validar formato da nova senha
    [Tags]      CT-003   SZERO-2727  matheus.ciuffi    core
    Dado que acessei o fluxo "esqueci a senha" com um usario sem cartão ativo    ${seguranca.cpf_ct003}   ${extrato.senha}
    Quando digito as senhas não respeitando as regras
    Então é exibida a mensagem "Erro ao cadastrar sua senha"

CT004 - Cliente sem cartão – Confirmação da nova senha diferente da digitada
    [Tags]      CT-004   SZERO-2728  matheus.ciuffi    core
    Dado que acessei o fluxo "esqueci a senha" com um usario sem cartão ativo    ${seguranca.cpf_ct004}   ${extrato.senha}
    Quando redigito a senha diferente da informada
    Então é exibida a mensagem "A senha deve ser a mesma digitada anteriormente"

#ESTÁ PEDINDO SELFIE COMO PROVA DE VIDA
CT005 - Cliente sem cartão – Validar formato da nova senha
   [Tags]      CT-005   SZERO-2729  matheus.ciuffi    core
   Dado que acessei o fluxo "esqueci a senha" com um usario sem cartão ativo    ${seguranca.cpf_ct005}   ${extrato.senha}
   Quando digito uma senha fora do padrão
   Então é exibida a mensagem "Deve conter seis numeros"

CT006 - Cliente com cartão – Senha do cartão validada com sucesso
    [Tags]      CT-006   SZERO-2732  renan.bortoletto    core
    Dado que o usuário tenha um cartão ativo    ${seguranca.cpf_ct006}
    E validei o CVV do cartão
    Quando visualizo a tela para informar a senha e insiro as informacoes
    Então exibe a tela com mensagem Cartão validado com sucesso e o botão

#HOUVE ALTERAÇÃO DE FLUXO
CT007 - Cliente com cartão – Aceite do Termo de uso de imagem
   [Tags]      CT-007   SZERO-2725  renan.bortoletto    core
   Dado que o usuário não esteja com token e cartao ativo
   Quando o aceite do termo não tenho sido dado anteriormente apresentando o modal Vamos Comecar
   Então é dado o aceite do termo

CT008 - Cliente com cartão – Validação do CVV
    [Tags]      CT-008   SZERO-2726  renan.bortoletto    core
    Dado que o usuário tenha um cartão ativo    ${seguranca.cpf_ct008}
    Quando visualizo a tela para informar o cvv e informo o cvv valido
    Então apresenta a mensagem informando que o CVV é válido e que precisa validar a senha do cartão

CT009 - Cartão ativo - Informar senha incorreta
    [Tags]     CT-009    SZERO-2722    matheus.ciuffi    core
    Dado que acessei a tela "Transferencia" com cartão ativo    ${seguranca.cpf_ct009}    ${extrato.senha}    ${seguranca.cvv_ct009}
    Quando transfiro valor fixo para outra conta    ${seguranca.banco}    ${seguranca.ag}    ${seguranca.conta}    ${seguranca.digito}
    Então é apresentado uma mensagem de erro ao concluir pagamento

CT010 - Cliente não possui cartão - Informar senha incorreta
    [Tags]      CT-010   SZERO-2717  renan.bortoletto    core
    Dado que estou na home do aplicativo com o token ativo     ${seguranca.cpf_ct010}     ${seguranca.senha}
    Quando efetuo uma transacao maior que o permitido no limite diario
    E informo a resposta de uma das perguntas inválida
    Então exibirá uma mensagem informando que a resposta está incorreta

CT11 - Cliente não possui cartão - Pagamento
    [Tags]    CT-011    AUT-97    vinicius.franca    core
    Dado que estou na home do aplicativo após gerar boleto de pagamento em dia de R$650,00    ${seguranca.cpf_ct011}    ${seguranca.senha}
    Quando finalizo o fluxo de pagamentos validando o 3º fator
    Então devo concluir o pagamento com sucesso

CT12 - Cliente não possui cartão - Agendar pagamento
    [Tags]    CT-012    AUT-78   vinicius.franca    core
    Dado que estou na home do aplicativo após gerar boleto de pagamento futuro   ${seguranca.cpf_ct012}    ${seguranca.senha}    ${seguranca.valor_boleto_limite}
    Quando finalizo o fluxo de agendamento de pagamentos validando o 3º fator
    Então devo concluir o agendamento com sucesso

CT13 - Cliente não possui cartão - Agendar transferência
    [Tags]    CT-013    AUT-79    renan.bortoletto    core
    Dado que estou na home do aplicativo com o token ativo    ${seguranca.cpf_ct013}    ${seguranca.senha}
    Quando finalizo o fluxo de agendamento validando o 3º fator
    Então devo concluir o agendamento de transferencia com sucesso

CT14 - Cliente possui cartão - Agendar pagamento
    [Tags]    CT-014    AUT-80    vinicius.franca    core
    Dado que estou na home do aplicativo após gerar boleto de pagamento futuro com token cvv  ${seguranca.cpf_ct014}    ${seguranca.senha}    ${seguranca.valor_boleto_limite}    ${seguranca.cvv_ct014}
    Quando finalizo o fluxo de agendamento de pagamentos com cartao
    Então devo concluir o agendamento com sucesso

CT15 - Cliente não possui cartão - Transferência
    [Tags]    CT-015    AUT-83    renan.bortoletto    core
    Dado que estou na home do aplicativo com o token ativo    ${seguranca.cpf_ct015}    ${seguranca.senha}
    Quando finalizo o fluxo de transferencia validando o 3º fator
    Então devo concluir a transferencia com sucesso

CT16 - Cartão ativo - Agendar transferência
    [Tags]    CT-016    AUT-81    vinicius.franca    core
    Dado que estou na home do aplicativo com o token cvv ativo                ${seguranca.cpf_ct016}    ${seguranca.senha}    ${seguranca.cvv_ct016}
    Quando finalizo o fluxo de agendamento de transferência com cartão ativo
    Então devo concluir o agendamento de transferencia com sucesso
    