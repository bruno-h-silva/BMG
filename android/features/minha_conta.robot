*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${minha_conta.mensagem}

*** Test Cases ***
CT001 - Verificar a tela de portabilidade de salário com informações de como funciona
    [Tags]      CT-001   AUT-236  renan.bortoletto      core
    Dado acessei Minha conta no menu lateral com o token ativo      ${minha_conta.cpf_ct001}    ${minha_conta.senha}
    Quando clico no botão "Receber salário no Bmg"
    Então visualizo a tela de portabilidade de salário com as informações de como funciona a portabilidade de salário

CT002 - Validar verificacao das vantagens da portabilidade de salário
    [Tags]      CT-002   AUT-241  renan.bortoletto      core
    Dado acessei Minha conta no menu lateral com o token ativo      ${minha_conta.cpf_ct002}    ${minha_conta.senha}
    Quando clico no botão "Receber salário no Bmg"
    Então visualizo a tela de portabilidade de salário com as vantagens da portabilidade de salário

CT003 - Validar solicitacao Solicitar nova portabilidade de salário com CNPJ já utilizado
    [Tags]      CT-003   AUT-243  bruno.hsilva    core
    Dado acessei Minha conta no menu lateral com o token ativo      ${minha_conta.cpf_ct003}    ${minha_conta.senha}
    Quando clico no botão "Receber salário no Bmg"
    E clico em "solicitar nova portabilidade"
    E preencho as informacoes solicitadas     ${minha_conta.cnpj_ja_utilizado}     ${minha_conta.nome_empresa}
    E concordado com os termos
    E clico no botão "Confirmar portabilidade"
    E digito a senha eletrônica da conta   ${minha_conta.senha}
    Então visualizo uma mensagem informando que ja existe portabilidade em andamento para o cnpj informado

CT004 - Validar solicitacao de nova portabilidade com senha incorreta
    [Tags]      CT-004   AUT-326  bruno.hsilva    core
    Dado acessei Minha conta no menu lateral com o token ativo      ${minha_conta.cpf_ct004}    ${minha_conta.senha}
    Quando clico no botão "Receber salário no Bmg"
    E clico em "solicitar portabilidade"
    E preencho as informacoes solicitadas    ${minha_conta.cnpj}    ${minha_conta.nome_empresa}
    E concordado com os termos
    E clico no botão "Confirmar portabilidade"
    E digito a senha eletrônica da conta   ${minha_conta.senha_incorreta}
    Então visualizo a FAQ                  ${mensagem.senha_invalida}

CT005 - Validar solicitacao de nova portabilidade com cnpj invalido
    [Tags]      CT-005   AUT-331  bruno.hsilva    core
    Dado acessei Minha conta no menu lateral com o token ativo      ${minha_conta.cpf_ct005}    ${minha_conta.senha}
    Quando clico no botão "Receber salário no Bmg"
    E clico em "solicitar portabilidade"
    E preencho as informacoes solicitadas    ${minha_conta.cnpj_invalido}    ${minha_conta.nome_empresa}
    Então visualizo mensagem de senha invalida