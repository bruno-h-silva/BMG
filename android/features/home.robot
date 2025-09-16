*** Settings ***
Resource    ../resources/base.robot
 
       
Test Setup        Open App
Test Teardown     Close App 

*** Variables ***
${mensagem}         ${home.mensagem}

*** Test Cases ***    

CT01 - Validar direcionamento do botao recarga celular da home
    [Tags]     CT-001    SZERO-510    rafael_marques
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct01}    ${home.senha}
    Quando o cliente clica em recarga celular
    Então deve ser direcionado para recarga de celular

CT02 - Validar direcionamento do botao pix da home
    [Tags]     CT-002    SZERO-512    bruno.hsilva
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct02}    ${home.senha}
    Quando o cliente clica em faça um pix
    Então deve ser direcionado para tela pix

CT03 - Validar direcionamento do botao extrato da home
    [Tags]     CT-003    SZERO-514    rafael_marques
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct03}    ${home.senha}
    Quando o cliente clica em extrato
    Então deve ser direcionado para tela de extrato

CT04 - Validar direcionamento do botao pagar da home
    [Tags]     CT-004    SZERO-516    bruno.hsilva
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct04}    ${home.senha}
    Quando o cliente clica em "pagar"
    Então deve ser direcionado para tela de pagar

CT05 - Validar direcionamento do botao transferir dinheiro da home
    [Tags]     CT-005    SZERO-520    bruno.hsilva
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct05}    ${home.senha}
    Quando o cliente clica em tranferir dinheiro
    Então deve ser direcionado para tela de transferencia

CT06 - Validar direcionamento do botao debito automatico da home
    [Tags]     CT-006    SZERO-522    bruno.hsilva
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct06}    ${home.senha}
    Quando o cliente clica em debito automatico
    Então deve ser direcionado para tela debito automatico

CT07 - Validar direcionamento do botao sacar dinheiro da home
    [Tags]     CT-007    SZERO-525    bruno.hsilva
    Dado que cliente acessa o menu lateral    ${home.cpf_ct07}    ${home.senha}
    Quando o cliente clica em sacar dinheiro
    Então deve ser direcionado para tela sacar dinheiro

CT08 - Validar direcionamento do botao ver comprovantes da home
    [Tags]     CT-008    SZERO-528    bruno.hsilva
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct08}    ${home.senha}
    Quando o cliente clica em ver comprovantes
    Então deve ser direcionado para tela de ver comprovantes

CT09 - Validar direcionamento do botao open finance da home
    [Tags]     CT-009    SZERO-530    rafael_marques
    Dado que cliente acessa o menu lateral após validar Token    ${home.cpf_ct09}    ${home.senha}
    Quando o cliente clica em open finance
    Então deve ser direcionado para tela de open finance

# CT10 - Validar direcionamento do botao trazer dinheiro da home( esta sendo analisado o direcionamento do botão)
#     [Tags]     CT-010        bruno.hsilva
#     Dado que cliente acessa o menu lateral    ${home.cpf_ct10}    ${home.senha}
#     Quando o cliente clica em trazer dinheiro
#     Então deve ser direcionado para tela de trazer dinheiro

CT11 - Validar direcionamento do botao abra sua conta bmg empresa da home
    [Tags]     CT-011        rafael_marques
    Dado que cliente acessa o menu lateral após validar Token    ${home.cpf_ct11}    ${home.senha}
    Quando o cliente clica em abra sua conta bmg empresa
    Então deve ser direcionado para tela de sua conta bmg empresa

CT12 - Validar direcionamento do botao cartao de credito consignado
    [Tags]     CT-012        rafael_marques
    Dado que cliente acessa o menu lateral após validar Token    ${home.cpf_ct12}    ${home.senha}
    Quando o cliente clica em "cartao de credito consignado"
    Então deve ser direcionado para tela cartao de credito consignado

CT13 - Validar direcionamento do botao minha conta da home
    [Tags]     CT-013        bruno.hsilva
    Dado que cliente acessa o menu lateral    ${home.cpf_ct13}    ${home.senha}
    Quando o cliente clica em "minha conta"
    Então deve ser direcionado para tela minha conta

CT14 - Validar direcionamento do botao emprestimo da home
    [Tags]     CT-014        bruno.hsilva
    Dado que cliente acessa o menu lateral    ${home.cpf_ct14}    ${home.senha}
    Quando o cliente clica em "emprestimo"
    Então deve ser direcionado para tela de emprestimo

CT15 - Validar a exibição dos dados pessoais da conta
    [Tags]     CT-015   SZERO-454    rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido  ${home.cpf_ct15}    ${home.senha}
    Quando o cliente clica em Alterar dados pessoais           
    Então deve visualizar seus dados pessoais

CT16 - Validar tela Alterar email
    [Tags]     CT-016   SZERO-473    rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido  ${home.cpf_ct16}    ${home.senha}
    Quando o cliente clica em Alterar dados pessoais           
    Então deve visualizar a tela de alterar email

CT17 - Validar alteração de telefone
    [Tags]     CT-017   SZERO-484    rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido  ${home.cpf_ct17}    ${home.senha}
    Quando o cliente clica em Alterar dados pessoais           
    Então deve alterar seu telefone                                     ${mensagem.validacao_seguranca}

CT18 - Validar alteração de endereço
    [Tags]     CT-018   SZERO-486    rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido   ${home.cpf_ct18}    ${home.senha}
    Quando o cliente clica em Alterar dados pessoais          
    Então deve alterar seu endereço                                      ${home.cep}              ${mensagem.validacao_seguranca}

CT19 - Validar alterar/cadastrar Whatsapp
    [Tags]     CT-019   SZERO-482   rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido  ${home.cpf_ct19}    ${home.senha}
    Quando o cliente clica em Alterar dados pessoais          
    Então deve conseguir Alterar ou Cadastrar seu whatsapp              ${mensagem.validacao_seguranca}

CT20 - Validar direcionamento do botao minhas configurações da home
    [Tags]     CT-020        rafael_marques
    Dado que cliente acessa o menu lateral            ${home.cpf_ct20}    ${home.senha}
    Quando o cliente clica em minhas configurações
    Então deve retornar opções de minhas configurações 
    
CT21 - Validar direcionamento do botao ajuda da home 
    [Tags]     CT-021   SZERO-2566     leonardo.mesquita
    Dado que cliente acessa o menu lateral    ${home.cpf_ct21}    ${home.senha}
    Quando o cliente clica em ajuda
    Então deve retornar opção de ajuda

CT22 - Validar direcionamento do botao Planos de benefícios
    [Tags]     CT-022    SZERO-577    rafael_marques    
    Dado que cliente acessa o menu lateral                          ${home.cpf_ct22}    ${home.senha}
    Quando o cliente clica em Planos de benefícios
    Então deve ser direcionado para tela de Planos de benefícios    ${mensagem.menu_tela_planos_benefícios}

# CT23 - Validar direcionamento do botao Loja Virtual Bmg
#     [Tags]     CT-023    SZERO-579    eduardo.azevedo    
#     Dado que cliente acessa o menu lateral                      ${login.cpf_ct23}    ${home.senha}
#     Quando o cliente clica em Loja Virtual Bmg
#     Então deve ser direcionado para tela de Loja Virtual Bmg    ${mensagem.menu_tela_loja_virtual_bmg}

CT24 - Validar direcionamento do botao Segurança
    [Tags]     CT-024    SZERO-600    eduardo.azevedo
    Dado que cliente acessa o menu lateral após validar Token resumido   ${home.cpf_ct24}    ${home.senha}
    Quando o cliente clica em Segurança
    Então deve ser direcionado para tela de Dicas de Segurança        ${mensagem.menu_dicas_seguranca}

CT25 - Validar direcionamento do botao Informes - Imposto de Renda
    [Tags]     CT-025        eduardo.azevedo
    Dado que cliente acessa o menu lateral                          ${home.cpf_ct25}    ${home.senha}
    Quando o cliente clica em Imposto de Renda
    Então deve ser direcionado para tela de Imposto de Renda        ${mensagem.menu_imposto_renda}

CT26 - Validar direcionamento do botao Informes - Extratos consolidados
    [Tags]     CT-026        eduardo.azevedo
    Dado que cliente acessa o menu lateral                               ${home.cpf_ct26}    ${home.senha}
    Quando o cliente clica em Extratos consolidados
    Então deve ser direcionado para tela de Extratos consolidados        ${mensagem.menu_extrato_consolidado}

CT27 - Validar direcionamento do Configurar biometria
    [Tags]     CT-027    SZERO-588    rafael_marques
    Dado que cliente acessa o menu lateral                              ${home.cpf_ct27}    ${home.senha}
    Quando o cliente clica em configurar biometria
    Então deve ser direcionado para tela de configurar biometria        ${mensagem.menu_config_biometria} 

CT28 - Validar direcionamento do Meus limites de Pix
    [Tags]     CT-028    SZERO-590    rafael_marques
    Dado que cliente acessa o menu lateral                              ${home.cpf_ct28}    ${home.senha}
    Quando o cliente clica em meus limites de Pix
    Então deve ser direcionado para tela de meus limites de Pix         ${mensagem.menu_meus_limites_pix}

CT29 - Validar direcionamento do Revisar meus dados
    [Tags]     CT-029    SZERO-592    rafael_marques
    Dado que cliente acessa o menu lateral                        ${home.cpf_ct29}    ${home.senha}
    Quando o cliente clica em Revisar meus dados
    Então deve ser direcionado para tela de Revisar meus dados

CT30 - Validar direcionamento do botao Fale com o BMG
    [Tags]     CT-030        vinicius.franca
    Dado que cliente acessa o menu lateral                 ${home.cpf_ct30}    ${home.senha}
    Quando o cliente clica em fale com o BMG
    Então deve ser apresentado os canais de atendimento

CT31 - Validar direcionamento do botao Informes
    [Tags]     CT-031        rafael_marques
    Dado que cliente acessa o menu lateral                ${home.cpf_ct31}    ${home.senha}
    Quando o cliente clica em Informes
    Então deve ser apresentado as opções de informes

CT32 - Validar redicionamento do botão fale com a duda
    [Tags]     CT-032        bruno.hsilva
    Dado que cliente acessa o menu lateral                ${home.cpf_ct32}    ${home.senha}
    Quando o cliente clica em fale com a duda
    Então sou redirecionado para a duda

CT33 - Validar redicionamento do botão fale com a duda via whatsapp
    [Tags]     CT-033        rafael_marques
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct33}    ${home.senha}
    Quando o cliente clica em fale com a duda via whatsapp
    Então sou redirecionado para a tela via whatsapp           ${mensagem.atendimento_whatsapp}

CT34 - Validar redicionamento do botão fale com a duda por telefone
    [Tags]     CT-034        bruno.hsilva
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct34}    ${home.senha}
    Quando o cliente clica em fale com a duda via telefone
    Então sou redirecionado para a tela central relacionamento

CT35 - Validar redirecionamento Poupa pra mim 
    [Tags]     CT-035     SZERO-573      rafael_marques
    Dado que cliente acessa o menu lateral                ${home.cpf_ct35}    ${home.senha}
    Quando o cliente clica em Poupa pra mim
    Então deve ser direcionado para a tela de Poupa pra mim

CT36 - Validar redirecionamento Configurar minhas notificações
    [Tags]     CT-036   SZERO-594    rafael_marques
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct36}    ${home.senha}
    Quando o cliente clica em minhas configurações
    E clica na opção Configurar Notificações
    Então deve ser direcionado para a tela Mensagens Transacionais

CT37 - Validar redirecionamento Encerramento da conta
    [Tags]     CT-037   SZERO-596    rafael_marques
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct37}    ${home.senha}
    Quando o cliente clica em minhas configurações
    E clica na opção Encerramento da conta
    Então deve ser direcionado para a tela de Cancelamento de conta

CT38 - Validar redirecionamento Duvidas frequentes
    [Tags]     CT-038  SZERO-598      leonardo.mesquita
    Dado que cliente acessa o menu lateral                        ${home.cpf_ct38}    ${home.senha}
    Quando o cliente clica no Duvidas frequentes
    Então deve ser direcionado para a tela de Duvidas frequentes

CT39 - Validar redirecionamento Alterar dados pessoais
    [Tags]     CT-039   SZERO-586    rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido  ${home.cpf_ct39}    ${home.senha}
    Quando o cliente clica em minhas configurações
    E clica na opção Configuração da Conta
    E clica na opção Alterar Dados Pessoais
    Então deve ser direcionado para a tela de Alterar dados pessoais

CT40 - Validar redirecionamento Atualização cadastral
    [Tags]     CT-040   SZERO-611    rafael_marques
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct40}     ${home.senha}
    Quando o cliente clica em minhas configurações
    E clica na opção Configuração da Conta
    E clica na opção Atualização cadastral
    Quando realiza a ativação do token CVV                    ${home.token_cvv_cpf_ct40}
    Então deve ser direcionado para a tela de Atualização cadastral

CT41 - Validar redirecionamento Meu cashback
    [Tags]     CT-041  SZERO-575      leonardo.mesquita
    Dado que cliente acessa o menu lateral                    ${home.cpf_ct41}    ${home.senha}
    Quando o cliente clica no Meu cashback
    Então deve ser direcionado para a tela de Meu cashback

CT42 - Validar direcionamento dos itens do Menu Lateral da home - Compartilhar
    [Tags]     CT-042    SZERO-506    rafael_marques
    Dado que cliente acessa o menu lateral                        ${home.cpf_ct42}    ${home.senha}
    Quando visualizar o botão compartilhar
    Então devo conseguir clicar no botão compartilhar

CT43 - Validar direcionamento dos itens do Menu Lateral da home - Trazer dinheiro
    [Tags]    CT-043   SZERO-532   rafael_marques
    Dado que cliente acessa o menu lateral após validar Token resumido   ${home.cpf_ct43}    ${home.senha}
    Quando o cliente clica no Trazer dinheiro
    Então deve ser direcionado para a tela de Trazer dinheiro
