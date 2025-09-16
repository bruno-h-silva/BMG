# *** Settings ***
# Resource    ../resources/base.robot
# Test Setup        Open App
# Test Teardown     Fechar App

# *** Variables ***
# ${mensagem}                ${divide_conta.mensagem}

# *** Test Cases ***
# CT001 - Validar telas sem contas
#     [Tags]     CT-001    SZERO-1599    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta após validar Token Cartão       ${divide_conta.cpf_sem_divide_conta}    ${divide_conta.senha}    ${divide_conta.cvv_cpf_sem}
#     Quando visualizo a mensagem                         ${mensagem.sem_contas_dividir}
#     E o botão "Dividir nova conta" está habilitado
#     Entao visualizo esta mesma mensagem ao acessar a tela de contas pagas      ${mensagem.sem_contas_dividir}

# CT002 - Verificar a opção de compartilhamento
#     [Tags]     CT-002    SZERO-1505    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_detalhes}    ${divide_conta.senha}
#     Quando acesso os detalhes da conta
#     Então devo visualizar a opção de compartilhar a conta

# CT003 - Dividir conta por Valor
#     [Tags]     CT-003    SZERO-1495    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct003}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"                    ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
#     E clico para escolher "um" participante(s)
#     E informo o valor de cada participante      ${divide_conta.valor_contato1_50}        ${divide_conta.valor_contato2_50}
#     E escolho a data de pagamento
#     Então deve visualizar os detalhes da divisão          ${divide_conta.valor_total_100}     ${divide_conta.valor_contato1_revisao_50}    ${divide_conta.valor_contato2_revisao_50}

# CT004 - Dividir conta por porcentagem igual
#     [Tags]     CT-004    SZERO-1496    eduardo.bazevedo
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct004}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por percentual igual"                   ${divide_conta.nome_conta_1}      ${divide_conta.valor_total_100}
#     E clico para escolher "um" participante(s)
#     E escolho a data de pagamento
#     Então deve visualizar os detalhes da divisão          ${divide_conta.valor_total_100}     ${divide_conta.valor_porcentagem_50}    ${divide_conta.valor_porcentagem_50}

# CT005 - Dividir conta por porcentagem desigual
#     [Tags]     CT-005    SZERO-1497    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct005}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão "por percentual desigual"           ${divide_conta.nome_conta_1}      ${divide_conta.valor_total_100}
#     E escolho a data de pagamento
#     Então deve visualizar os detalhes da divisão por porcentagem          ${divide_conta.valor_porcentagem_75}    ${divide_conta.valor_porcentagem_25}

# CT006 - Valor somado dos participantes maior que o total da conta
#     [Tags]      CT-006   SZERO-1500  renan.bortoletto
#     Dado que estou na home do aplicativo    ${divide_conta.cpf_ct006}    ${divide_conta.senha}
#     E entrei em dividir contas
#     E inseri o nome da conta dividindo o valor total por valores
#     E informei os valores das pessoas na divisão
#     Quando insiro um valor superior ao total da conta
#     Então vejo a mensagem    ${mensagem.dividir_conta_valor_maior_erro}

# CT007 - Valor somado dos participantes menor que o total da conta
#     [Tags]      CT-007   SZERO-1499  renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct007}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"                    ${divide_conta.nome}     ${divide_conta.valor_total_dividir_20}
#     E clico para escolher "um" participante(s)
#     E informo o valor de cada participante menor que o total da conta
#     Então vejo a mensagem    ${mensagem.dividir_conta_valor_menor_erro}

# CT010 - Nova conta dividida por contatos, sem participação do titular
#     [Tags]      CT-010   SZERO-1498  renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct010}    ${divide_conta.senha}
#     E desejo dividir uma conta por valor sem participar da divisão
#     Quando informo os participantes com o valor
#     E escolho a data de pagamento
#     Então não deve exibir o nome do cliente nos detalhes

# CT011 - Editar uma conta
#     [Tags]    CT-011    SZERO-1501    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta   ${divide_conta.cpf_ct011}     ${divide_conta.senha}
#     Quando o cliente acessa “Ver detalhes” para editar as informações
#     E acessa a opção “Editar conta”
#     Então deve conseguir realizar alterações na conta

# CT012 - Validar label conta atrasada e salvar edição de conta pela seta de sair
#     [Tags]      CT-012   SZERO-1598  rafael_marques
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct012}    ${divide_conta.senha}
#     E visualizo que possuo uma conta atrasada
#     E clico em ver detalhes fazendo algumas alterações na conta sem salvar
#     Quando volto para a tela anterior
#     Então nenhuma alteração foi feita na minha conta

# CT013 - Validar mensagens de erro na tela de revisão da conta
#     [Tags]     CT-013    SZERO-1603    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta                        ${divide_conta.cpf_ct013}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"          ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
#     E clico para escolher "um" participante(s)
#     E informo o valor de cada participante      ${divide_conta.valor_contato1_50}        ${divide_conta.valor_contato2_50}
#     E escolho a data de pagamento
#     Quando clico no campo "Pagamento até"
#     Então visualizo a tela de data para pagamento

# CT014 - Validar avisos de erro na de parte do valor na tela de revisão da conta
#     [Tags]     CT-014    SZERO-1606    renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta                        ${divide_conta.cpf_ct014}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"          ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
#     E clico para escolher "um" participante(s)
#     E informo o valor de cada participante      ${divide_conta.valor_contato1_50}        ${divide_conta.valor_contato2_50}
#     E escolho a data de pagamento
#     E altero o valor do participante excedente 1            ${divide_conta.valor_contato1_40}
#     Então vejo a mensagem                       ${mensagem.valor_faltante}
#     E altero o valor do participante excedente 2            ${divide_conta.valor_contato1_70}
#     Então vejo a mensagem                       ${mensagem.valor_excedente}

# CT015 - Validar não adicionar contato já na divisão
#     [Tags]     CT-015    SZERO-1605    rafael_marques
#     Dado que acessei a funcionalidade do Divide conta                        ${divide_conta.cpf_ct015}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"          ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
#     E clico para escolher "um" participante(s)
#     E informo o valor de cada participante      ${divide_conta.valor_contato1_50}        ${divide_conta.valor_contato2_50}
#     E escolho a data de pagamento
#     E adiciono um contato já selecionado para dividir
#     Então visualizo o botão "Contato já adicionado"

# CT016 - Recalcular a porcentagem da conta(Por valor)
#     [Tags]     CT-016    SZERO-1508    rafael_marques
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct016}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"          ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
#     E clico para escolher "dois" participante(s)
#     E informo o valor dos "dois" participante(s)
#     E escolho a data de pagamento
#     Então deve visualizar os detalhes da divisão por três         ${divide_conta.valor_total_100}     ${divide_conta.porcentagem_33_34}    ${divide_conta.porcentagem_33_33}      ${divide_conta.porcentagem_33_33}
#     Quando clico para remover integrante e redistribuir os valores
#     Então deve visualizar os detalhes da divisão por porcentagem     ${divide_conta.porcentagem_50}    ${divide_conta.porcentagem_50}

# CT017 - Recalcular a porcentagem da conta (divisão por porcentagem igual)
#     [Tags]     CT-017    SZERO-1506   rafael_marques
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct017}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por percentual igual"                   ${divide_conta.nome_conta_1}      ${divide_conta.valor_total_100}
#     E clico para escolher "dois" participante(s)
#     E escolho a data de pagamento
#     Então deve visualizar os detalhes da divisão por três         ${divide_conta.valor_total_100}     ${divide_conta.porcentagem_33_34}    ${divide_conta.porcentagem_33_33}      ${divide_conta.porcentagem_33_33}
#     E removo um integrante
#     Então deve visualizar os detalhes da divisão por porcentagem     ${divide_conta.porcentagem_50}    ${divide_conta.porcentagem_50}

# CT018 - Recalcular a porcentagem da conta(divisão por porcentagem desigual)
#     [Tags]     CT-018    SZERO-1507    rafael_marques
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct018}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão "por percentual desigual"           ${divide_conta.nome_conta_1}      ${divide_conta.valor_total_100}
#     E escolho a data de pagamento
#     E clico para remover integrante e redistribuir os valores
#     Então vejo os detalhes na tela                        ${divide_conta.valor_porcentagem_100}

# CT019 - Mudar status de um participante da divisão (Conta paga)
#     [Tags]      CT-019   SZERO-1503  renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct019}    ${divide_conta.senha}
#     Quando acesso ver detalhes editando o status de pagamento
#     Então deve conseguir modificar a situação do integrante

# CT020 - Excluir uma conta
#     [Tags]      CT-020   SZERO-1502  rafael_marques
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct020}    ${divide_conta.senha}
#     Quando crio uma conta
#     E excluo a conta cadastrada
#     Então devo visualizar a mensagem “Conta excluída com sucesso! :)”

# CT021 - Mudar status de um participante da divisão (Conta pendente)
#     [Tags]      CT-021   SZERO-1504  renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta     ${divide_conta.cpf_ct021}    ${divide_conta.senha}
#     Quando acesso ver detalhes editando o status de pagamento de pago para pendente
#     Então deve conseguir modificar a situação do integrante de pago para pendente

# CT022 - Validar não adicionar contato já na divisão
#     [Tags]     CT-022    SZERO-1604    eduardo.bazevedo     
#     Dado que acessei a funcionalidade do Divide conta                        ${divide_conta.cpf_ct022}    ${divide_conta.senha}
#     Quando seleciono as pessoas que irão participar da divisão com "por valores"          ${divide_conta.nome_conta_1}     ${divide_conta.valor_total_100}
#     E clico no contato já selecionado 
#     Então não vejo o botão "Adicionar na divisão" selecionado

# CT023 - Acrescentar integrante na tela de revisão
#     [Tags]      CT-023   SZERO-1509  renan.bortoletto
#     Dado que acessei a funcionalidade do Divide conta                        ${divide_conta.cpf_ct023}    ${divide_conta.senha}
#     Quando estou na tela de revisão
#     Então adiciono um novo integrante
