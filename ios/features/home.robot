*** Settings ***
Resource    ../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App 

*** Variables ***
${mensagem}         ${home.mensagem}

*** Test Cases ***

CT001 - Validar direcionamento do botao recarga celular da home
    [Tags]     CT-001    SZERO-511    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct001}    ${home.senha}
    Quando o cliente clica em "Recarregar celular" da home
    Então deve ser direcionado para recarga de celular

CT002 - Validar direcionamento do botao pix da home
    [Tags]     CT-002    SZERO-513    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct002}    ${home.senha}
    Quando o cliente clica em "Faça um Pix" da home
    Então deve ser direcionado para tela pix

CT003 - Validar direcionamento do botao extrato da home
    [Tags]     CT-003    SZERO-515    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct003}    ${home.senha}
    Quando o cliente clica em "Ver extrato" da home
    Então deve ser direcionado para tela de extrato

CT004 - Validar direcionamento do botao pagar da home
    [Tags]     CT-004    SZERO-517    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct004}    ${home.senha}
    Quando o cliente clica em "Pagar" da home
    Então deve abrir novo menu pagar

CT006 - Validar direcionamento do botao transferir dinheiro da home
    [Tags]     CT-006    SZERO-521    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct006}    ${home.senha}
    Quando o cliente clica em "Transferir dinheiro" da home
    Então deve ser direcionado para tela de transferencia

CT007 - Validar direcionamento do botao debito automatico da home
    [Tags]     CT-007    SZERO-524    uilen.moreira   
    Dado que cliente acessa o menu lateral    ${home.cpf_ct007}    ${home.senha}
    Quando o cliente clica em "Débito automático" da home
    Então deve ser direcionado para tela debito automatico

CT008 - Validar direcionamento do botao sacar dinheiro da home
    [Tags]     CT-008    SZERO-526    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct008}    ${home.senha}
    Quando o cliente clica em "Sacar dinheiro" da home
    Então deve ser direcionado para tela sacar dinheiro

CT009 - Validar direcionamento do botao ver comprovantes da home
    [Tags]     CT-009    SZERO-529    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct009}    ${home.senha}
    Quando o cliente clica em "Ver comprovantes" da home
    Então deve ser direcionado para tela de ver comprovantes

CT010 - Validar direcionamento do botao open finance da home
    [Tags]     CT-010    SZERO-531    uilen.moreira
    Dado que cliente acessa o menu lateral    ${home.cpf_ct010}    ${home.senha}
    Quando o cliente clica em "Open Finance" da home
    E valido token na duda
    Então deve ser direcionado para tela de open finance

CT011 - Validar direcionamento do botao abra sua conta bmg empresa da home
    [Tags]     CT-011    SZERO-565    uilen.moreira    
    Dado que cliente acessa o menu lateral com token ativo   ${login.cpf_ct13}    ${login.senha}
    Quando o cliente clica em abra sua conta bmg empresa
    Então deve ser direcionado para tela de sua conta bmg empresa

CT012 - Validar direcionamento do botao cartao de credito consignado
    [Tags]     CT-012    SZERO-570    uilen.moreira  
    Dado que cliente acessa o menu lateral com token ativo    ${login.cpf_ct14}    ${login.senha}
    Quando o cliente clica em "cartao de credito consignado"
    Então deve ser direcionado para tela cartao de credito consignado

CT013 - Validar direcionamento do botao minha conta da home
    [Tags]     CT-013    SZERO-567    uilen.moreira  
    Dado que cliente acessa o menu lateral    ${login.cpf_ct15}    ${login.senha}
    Quando o cliente clica em "minha conta"
    Então deve ser direcionado para tela minha conta

CT014 - Validar direcionamento do botao emprestimo da home
    [Tags]     CT-014    SZERO-572    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct16}    ${login.senha}
    Quando o cliente clica em "emprestimo"
    Então deve ser direcionado para tela de emprestimo

CT015 - Validar a exibição dos dados pessoais da conta
    [Tags]     CT-015    SZERO-455    uilen.moreira    
    Dado que cliente acessa o menu lateral com token ativo    ${login.cpf_ct18}    ${login.senha}
    Quando o cliente clica em Alterar dados pessoais           
    Então deve visualizar seus dados pessoais

CT016 - Validar direcionamento do botao minhas configurações da home
    [Tags]     CT-016    SZERO-587       uilen.moreira   
    Dado que cliente acessa o menu lateral    ${login.cpf_ct23}    ${login.senha}
    Quando o cliente clica em minhas configurações
    Então deve retornar opções de minhas configurações 
    
CT017 - Validar direcionamento do botao ajuda da home 
    [Tags]     CT-017    SZERO-2567       uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct24}    ${login.senha}
    Quando o cliente clica em ajuda
    Então deve retornar opção de ajuda

# FT desligada, agora há uma nova ft
# link conversa: https://teams.microsoft.com/l/message/19:meeting_NGZmNmYzNzktNDg2Ny00ZTQxLWFkODQtMTY5MDZhZTI0MWJj@thread.v2/1714392246344?context=%7B%22contextType%22%3A%22chat%22%7D
# CT018 - Validar direcionamento do botao Planos de benefícios
#     [Tags]     CT-018    SZERO-578    uilen.moreira    
#     Dado que cliente acessa o menu lateral    ${home.cpf_ct025}    ${home.senha}
#     Quando o cliente clica em Planos de benefícios
#     Então deve ser direcionado para tela de Planos de benefícios pela home

CT019 - Validar direcionamento do botao Loja Virtual Bmg
    [Tags]     CT-019    SZERO-580    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${home.cpf_ct026}    ${login.senha}
    Quando o cliente clica em Loja Virtual Bmg
    Então deve ser direcionado para a tela de Loja virtual Bmg

CT020 - Validar direcionamento do botao Segurança
    [Tags]     CT-020    SZERO-601    uilen.moreira    
    Dado que cliente acessa o menu lateral com token ativo   ${login.cpf_ct28}    ${login.senha}
    Quando o cliente clica em Segurança
    Então deve ser direcionado para tela de Dicas de Segurança        ${mensagem.menu_dicas_seguranca}

CT021 - Validar direcionamento do botao Informes - Imposto de Renda
    [Tags]     CT-021    SZERO-2569    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct29}    ${login.senha}
    Quando o cliente clica em Imposto de Renda
    Então deve ser direcionado para tela de Imposto de Renda        ${mensagem.menu_imposto_renda}

CT022 - Validar direcionamento do botao Informes - Extratos consolidados
    [Tags]     CT-022    SZERO-2570      uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct30}    ${login.senha}
    Quando o cliente clica em Extratos consolidados
    Então deve ser direcionado para tela de Extratos consolidados        ${mensagem.menu_extrato_consolidado}

CT023 - Validar direcionamento do Configurar biometria
    [Tags]     CT-023    SZERO-2568       uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct31}    ${login.senha}
    Quando o cliente clica em configurar biometria
    Então deve ser direcionado para tela de configurar biometria        ${mensagem.menu_config_biometria}

CT024 - Validar direcionamento do Meus limites de Pix
    [Tags]     CT-024    SZERO-591    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf}    ${login.senha}
    Quando o cliente clica em meus limites de Pix
    Então deve ser direcionado para tela de meus limites de Pix         ${mensagem.menu_meus_limites_pix}

CT025 - Validar redirecionamento Revisar meus dados
    [Tags]     CT-025    SZERO-593    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${home.cpf_ct033}    ${login.senha}
    Quando o cliente clica em Revisar meus dados
    Então deve ser direcionado para tela de Revisar meus dados

CT026 - Validar direcionamento do botao Informes
    [Tags]     CT-026    SZERO-2572    bruno.hsilva    
    Dado que cliente acessa o menu lateral                ${login.cpf}    ${login.senha}
    Quando o cliente clica em Informes
    Então deve ser apresentado as opções de informes

CT027 - Validar redicionamento do botão fale com a duda
    [Tags]     CT-027    SZERO-603    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct36}    ${login.senha}
    Quando o cliente clica em fale com a duda
    Então sou redirecionado para a duda

CT028 - Validar redicionamento do botão fale com a duda via whatsapp
    [Tags]     CT-028    SZERO-605    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct37}    ${login.senha}
    Quando o cliente clica em fale com a duda via whatsapp
    Então sou redirecionado para a tela via whatsapp

CT029 - Validar redicionamento do botão fale com a duda por telefone
    [Tags]     CT-029    SZERO-607    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${login.cpf_ct38}    ${login.senha}
    Quando o cliente clica em fale com a duda via telefone
    Então sou redirecionado para a tela central relacionamento

CT030 - Validar redirecionamento Poupa pra mim 
    [Tags]     CT-030    SZERO-574    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${home.cpf_ct039}    ${login.senha}
    Quando o cliente clica em Poupa pra mim
    E clica na opção “Aderir"
    Então deve ser direcionado para a tela de adesão do Poupa pra mim

CT031 - Validar redirecionamento Configurar minhas notificações
    [Tags]     CT-031   SZERO-595    uilen.moreira     
    Dado que cliente acessa o menu lateral    ${home.cpf_ct040}    ${login.senha}
    Quando o cliente clica em Configurar minhas notificações
    Então deve ser direcionado para a tela de Configurar minhas notificações

CT032 - Validar redirecionamento Encerramento da conta
    [Tags]     CT-032    SZERO-597    uilen.moreira     
    Dado que cliente acessa o menu lateral    ${home.cpf_ct041}    ${login.senha}
    Quando o cliente clica em Encerramento da Conta
    Então deve ser direcionado para a tela de Cancelamento de conta

CT033 - Validar redirecionamento Duvidas frequentes
    [Tags]    CT-033    SZERO-599    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${home.cpf_ct042}    ${login.senha}
    Quando o cliente clica em Duvidas frequentes
    Então deve ser direcionado para a tela de Duvidas frequentes

CT034 - Validar redirecionamento Atualização cadastral
    [Tags]     CT-034   SZERO-612    uilen.moreira   
    Dado que cliente acessa o menu lateral com token ativo    ${home.cpf_ct044}    ${home.senha}
    Quando o cliente clica em Configurações da Conta
    E clica em Atualização cadastral
    Então deve ser direcionado para a tela de Atualização cadastral

CT035 - Validar redirecionamento Meu cashback
    [Tags]     CT-035    SZERO-576    uilen.moreira 
    Dado que cliente acessa o menu lateral    ${home.cpf_ct045}    ${login.senha}
    Quando o cliente clica em Meu cashback
    Então deve ser direcionado para a tela de Meu cashback

CT036 - Validar direcionamento dos itens do Menu Lateral da home - Compartilhar
    [Tags]     CT-036    SZERO-508    uilen.moreira    
    Dado que o cliente clica em compartilhar no menu lateral     ${home.cpf_ct046}    ${home.senha}
    Então deve ser direcionado para a tela de Compartilhamento

CT037 - Validar direcionamento dos itens do Menu Lateral da home - Trazer dinheiro
    [Tags]     CT-037   SZERO-533    uilen.moreira    
    Dado que cliente acessa o menu lateral com token ativo    ${home.cpf_ct047}    ${home.senha}
    Quando o cliente clica em Trazer dinheiro
    Então deve ser direcionado para a tela de Trazer dinheiro

CT038 - Validar direcionamento dos itens do Menu Lateral da home - Acesso Rápido
    [Tags]     CT-038    SZERO-509    uilen.moreira    
    Dado que cliente acessa o menu lateral    ${home.cpf_ct049}    ${home.senha}
    Quando o cliente clica em Acesso rápido
    Então deve ser direcionado para a tela de Acesso rápido

CT039 - Validar redirecionamento Configurações da Conta
    [Tags]     CT-039    SZERO-587    uilen.moreira    
    Dado que cliente acessa o menu lateral com token ativo    ${home.cpf_ct050}    ${home.senha}
    Quando o cliente clica em Configurações da Conta
    E clica em Alterar dados pessoas    
    Então deve ser direcionado para a tela de Alterar dados pessoas

CT040 - Validar acesso fluxo recarga de celular Home Minha conta
    [Tags]     CT-040    SZERO-1494    uilen.moreira    
    Dado que estou na home do aplicativo    ${home.cpf_ct051}    ${home.senha}
    Quando clico na opção Recarga de Celular
    Então sou direcionado para o fluxo de recarga de celular

CT041 - Acessar fluxo de atualização cadastral pelo aplicativo
    [Tags]     CT-041   AUT-231    uilen.moreira    
    Dado que cliente acessa o menu lateral com token ativo    ${home.cpf_ct052}    ${home.senha}
    Quando o cliente clica em Configurações da Conta
    E clica em Atualização cadastral
    Então deve ser direcionado para a tela de Atualização cadastral
    