*** Settings ***
Resource    ../resources/base.robot


Test Setup        Open App
Test Teardown     Close App

*** Variables ***
${mensagem}         ${cartao.mensagem}

*** Test Cases ***
CT001 - CVV Correto - Troca de senha
    [Tags]      CT-001   AUT-119  renan.bortoletto    core
    Dado que acessei a home do cartao       ${cartao.cpf_ct001}    ${cartao.senha}
    Quando estou na tela de cvv
    E informo o cvv correto
    Então serei direcionado a tela de troca de senha

CT02 - Validar exibicao dos dados da fatura e lista de menus do Mais opcoes
    [Tags]    CT-002    TQA-484   thales.pavao    smoke
    Dado que estou na home de cartões sem token    ${cartao.cpf_ct002}    ${cartao.senha}
    E verifico os dados da fatura atual
    Quando Clicar no botão mais opções
    Então é exibido uma lista de itens de menus

CT003 - Senha do cartão na home de cartões
    [Tags]      CT-003   AUT-117  renan.bortoletto    core
    Dado que acessei a home do cartao       ${cartao.cpf_ct003}    ${cartao.senha}
    Quando clicar no botão Senha do cartão
    Então serei direcionado a tela de explicação da troca de senha

CT004 - CVV Incorreto - Troca de senha
    [Tags]      CT-004   AUT-120  renan.bortoletto    core
    Dado que acessei a home do cartao       ${cartao.cpf_ct004}    ${cartao.senha}
    Quando estou na tela de cvv
    E informo o cvv incorreto
    Então receberei a mensagem de CVV incorreto e as tentativas restantes

CT005 - Acionar botão Perda ou Roubo
    [Tags]      CT-005   AUT-123  renan.bortoletto    core
    Dado que acessei a home do cartao       ${cartao.cpf_ct005}    ${cartao.senha}
    E cliquei em mais opcoes
    Entao clico em Perda ou Roubo

CT06 - Menu Ajustar limite
    [Tags]    CT-006    AUT-179   renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct006}    ${extrato.senha}
    Quando Clicar no botão mais opções
    Então é exibida a opção "Ajustar limite"

CT07 - Acessar Programa MasterCard Surpreenda
    [Tags]    CT-007    AUT-166   renan.bortoletto    core
    Dado que cliente acessa o menu lateral de cartoes    ${cartao.cpf_ct007}    ${extrato.senha}
    Quando clico no "Banner" do MasterCard Surpreenda
    Então sou levado para a tela de informação do Programa MasterCard Surpreenda

CT08 - Ver valor da cotação do dia
    [Tags]    CT-008    AUT-164    renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct008}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E acessar a tela "Cotação Dólar"
    Então visualizo a cotacao após selecionar o dia

CT09 - Informar tipo de renda
    [Tags]    CT-009    AUT-188    renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct009}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E acessar a tela "Solicitar aumento de limite"
    Então serei direcionado a tela de informar tipo de renda (assalariado, aposentado/pensionista ou autônomo)

CT10 - Informar valor de renda
    [Tags]    CT-010    AUT-190    renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct010}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E acessar a tela "Solicitar aumento de limite"
    E selecionar tipo de renda
    Então serei direcionado a tela de informar o valor da renda

CT11 - Informar valor de renda
    [Tags]    CT-011    AUT-159    renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct011}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E acessar a tela "Solicitar aumento de limite"
    E selecionar tipo de renda
    E clico no botão confirmar após inserir a renda
    E clico em enviar renda
    Então será apresentada a tela de senha

CT12 - Selecionar cartão em alterar vencimento da fatura
    [Tags]    CT-012    AUT-200    renan.bortoletto    core
    Dado que estou na home de cartões com cartão ativo   ${cartao.cpf_ct012}    ${extrato.senha}    ${cartao.cvv_ct012}
    Quando Clicar no botão mais opções
    E clico em "Alterar vencimento"
    E seleciono o cartão desejado
    Então á apresentado a tela para alterar o vencimento

CT13 - Validar a alteração de arquivo do botão 'Regulamento' - Cashback
    [Tags]    CT-013    AUT-141    renan.bortoletto    core
    Dado que estou na home de cartões sem token   ${cartao.cpf_ct013}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E clico em "Meu cashback"
    E clico para abrir o regulamento
    Então é apresentado o PDF do cashback

CT14 - Informar CVV - Desbloquear Cartão
    [Tags]    CT-014    AUT-147    renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct014}    ${extrato.senha}
    Quando clico em Já recebi meu cartão
    E clico no botão "Começar"
    Então será apresentada a tela de CVV

CT015 - Acionar botão Perda ou Roubo
    [Tags]      CT-015   AUT-124  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct015}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Perda ou Roubo
    E selecionei o cartao perdido ou roubado
    E acionei a opção Roubaram Furtaram
    Então verifico as informações antes e bloquear o cartão

CT016 - Selecionar cartão em Perda ou Roubo
    [Tags]      CT-016   AUT-125  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct016}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Perda ou Roubo
    Então selecionei o cartão que foi perdido ou roubado

CT017 - Acionar botão Roubaram / Furtaram
    [Tags]      CT-017   AUT-127  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct017}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Perda ou Roubo
    E selecionei o cartao perdido ou roubado
    Então toco no botão para ir a próxima tela

CT018 - Confirmar endereço em Cartão adicional
    [Tags]      CT-018   AUT-130    renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct018}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em cartao adicional
    E cliquei em solicitar cartao adicional
    E preenchi as informações do cartao adicional
    Quando toco em continuar para senha eletronica
    Então é exibida uma tela para digitação da senha

CT019 - Portas de entrada do fluxo
    [Tags]      CT-019   AUT-133  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct019}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em cartao adicional
    Então o aplicativo exibe uma tela com a informação de que o cliente ainda não solicitou um adicional

CT020 - Informações cartão em Cartão virtual
    [Tags]      CT-020   AUT-137  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct020}    ${cartao.senha}
    E cliquei em gerar cartao virtual
    Então vejo as informações do cartao virtual criado

CT021 - Selecionar cartão em Cartão virtual
    [Tags]      CT-021   AUT-139  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct021}    ${cartao.senha}
    E cliquei em cartao virtual
    Então sou levado a tela de selecionar cartão

CT022 - Habilitar Contactless
    [Tags]      CT-022   AUT-143  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct022}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em compras por aproximação cartão fisico
    E selecionei o cartao para ativar o contactless
    Então eu ativo o cartão fisico para compras por aproximação

CT023 - Senha eletrônica incorreta em Ajustar limite de crédito
    [Tags]      CT-023   AUT-192  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct023}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em ajustar limite
    E ajusto o limite para um valor qualquer
    Quando digito a senha eletronica incorreta
    Então receberei um pop-up com a mensagem de senha inválida

CT024 - Ativar Token em Alterar senha do cartão
    [Tags]      CT-024   AUT-194  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct024}    ${cartao.senha}
    Quando estou na tela de cvv
    E informo o cvv correto sem ter ativado o token
    Então serei solicitado a ativar o token

CT025 - Data para nova alteração: 6 meses após a data da última alteração
    [Tags]      CT-025   AUT-198  renan.bortoletto      core
    Dado que acessei a home do cartao      ${cartao.cpf_ct025}    ${cartao.senha}
    E cliquei em mais opcoes
    E clico em "Alterar vencimento"
    E seleciono o cartão desejado
    E vejo a mensagem informando o dia da ultima alteração
    Então vejo a mensagem informando o dia para a proxima alteração

CT026 - Validação de valores de CashBack Menu Lateral
    [Tags]      CT-026   AUT-209  renan.bortoletto      core
    Dado que cliente acessa o menu lateral      ${cartao.cpf_ct026}    ${cartao.senha}
    E clico em "Meu cashback"
    Então é exibida a tela do Meu CashBack

CT027 - Desbloqueio Temporário Cartão Credito (Home Cartões) Sem Token Ativo
    [Tags]      CT-027   AUT-307  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct027}    ${cartao.senha}
    Quando clico em desbloquear cartao tocando no switch
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT028 - Desbloqueio Temporário Cartão Credito (Home Cartões) Token Ativo
    [Tags]      CT-028   AUT-308  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct028}    ${cartao.senha}
    Quando clico em desbloquear cartao tocando no switch com token ativo
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT029 - Inclusão dos cadastrais do adicional
    [Tags]      CT-029   AUT-202  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct029}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em cartao adicional
    E cliquei em solicitar cartao adicional
    Quando preencho as informações do cartao adicional
    Então o Continuar para Definição de limite ficará ativo e visualizo a proxima tela

CT030 - Empty State Menu Mais opções
    [Tags]      CT-030   AUT-206  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct030}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em Meu CashBack
    Entao visualizo a tela do Meu CashBack no Empty State

CT031 - Datas 10, 29, 30 e 31 desabilitadas em Alterar vencimento da fatura
    [Tags]      CT-031   AUT-196    renan.bortoletto      core
    Dado que estou na home de cartões    ${cartao.cpf_ct031}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E clico em "Alterar vencimento"
    E seleciono o cartão desejado
    Então vejo os dias 10, 29, 30 e 31 desabilitados

CT032 - Validação de valores de CashBack Banner
    [Tags]    CT-032    AUT-207   renan.bortoletto    core
    Dado que cliente acessa o menu lateral de cartoes    ${cartao.cpf_ct032}    ${extrato.senha}
    E clico em "Meu cashback"
    Então a tela do Meu CashBack com os lançamentos

CT033 - Ativar compra online em Contactless
    [Tags]      CT-033   AUT-212  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct033}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em compras por aproximação cartão fisico
    E selecionei o cartao para ativar o contactless
    Então é exibido o popup dizendo "A configuração de compras online (cartão fisico)foi ativada com sucesso"

CT034 - Cartão bloqueado na home de cartões
    [Tags]    CT-034    AUT-174   renan.bortoletto    core
    Dado que estou na home de cartões    ${cartao.cpf_ct034}    ${extrato.senha}
    Então verei a home com as informações do meu novo cartão e seu status (bloqueado/em preparação)

CT035 - Botão solicitar limite na tela com cartão de débito
    [Tags]    CT-035    AUT-157   renan.bortoletto    core
    Dado que estou na home de cartões com cartão ativo    ${cartao.cpf_ct035}    ${extrato.senha}    ${cartao.cvv_ct035}
    Então o botão de "Solicitar função de crédito" estará visível

CT036 - Acessar o calendário de cotação
    [Tags]    CT-036    AUT-162   renan.bortoletto    core
    Dado que estou na home de cartões   ${cartao.cpf_ct036}    ${extrato.senha}
    Quando Clicar no botão mais opções
    E acessar a tela "Cotação Dólar"
    Então vejo o "Calendário de Cotação Dólar"

CT037 - Botão "Confirmar escolha do cartão"
    [Tags]    CT-037    AUT-170   renan.bortoletto    core
    Dado que estou na home de cartões sem token   ${cartao.cpf_ct037}    ${extrato.senha}
    Quando clico no Novo Cartão
    E escolho meu cartão
    Então visualizo a tela de pagamento

CT038 - Ajustar limite máximo do cartão adicional
    [Tags]    CT-038    AUT-178   renan.bortoletto    core
    Dado que estou na home de cartões sem token   ${cartao.cpf_ct038}    ${extrato.senha}
    Quando acessar a tela de Alterar limite
    E selecionar o cartão adicional
    Então ajusto o limite máximo do cartão adicional selecionado

CT039 - Cartão virtual - selecionar cartão
    [Tags]    CT-039    AUT-324   renan.bortoletto    core
    Dado que estou na home de cartões com cartão ativo    ${cartao.cpf_ct039}    ${extrato.senha}    ${cartao.cvv_ct039}
    Quando toco em Cartão virtual na home de cartões
    Então são é apresentada a tela com o cartão

CT040 - Desativar compras online
    [Tags]      CT-040   AUT-214  renan.bortoletto      core
    Dado que estou na home de cartoes com token cvv habilitado       ${cartao.cpf_ct040}    ${cartao.senha}    ${cartao.cvv_ct040}
    E cliquei em mais opcoes
    E cliquei em compras por aproximação cartão fisico
    E selecionei o cartao para ativar o contactless
    Então é exibido o popup dizendo "A configuração de compras online (cartão fisico)foi desativada com sucesso"

CT041 - Cadastrar Debito Automático
    [Tags]      CT-041   AUT-129  renan.bortoletto      core
    Dado que estou na home de cartoes com token cvv habilitado       ${cartao.cpf_ct041}    ${cartao.senha}     ${cartao.cvv_ct041}
    E cliquei em mais opcoes
    E cliquei em debito automatico
    E cliquei no botao cadastrar novo debito selecionando o cartao
    Entao vejo a tela de sucesso e o botao de compartilhar

CT042 - Cadastrar fatura em débito automático
    [Tags]      CT-042   AUT-145  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo      ${cartao.cpf_ct042}    ${cartao.senha}
    E cliquei em mais opcoes
    E cliquei em debito automatico
    Então consigo ativar o debito automatico

CT043 - Informar CVV do Adicional - Desbloqueio cartão
    [Tags]      CT-043   AUT-149  renan.bortoletto      core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct043}    ${cartao.senha}
    E cliquei em ja recebi meu cartao
    Quando informo o cvv correto para desbloquear o cartao
    Entao sigo para proxima etapa de desbloqueio cartao adicional

CT44 - Acionar botão Perdi
    [Tags]    CT-044    AUT-276    renan.bortoletto    core
    Dado que acessei a home do cartao   ${cartao.cpf_ct044}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico em "Perda ou roubo"
    E seleciono o cartão desejado
    Então verifico que o botão "Perdi" está habilitado

CT45 - Menu Perda ou Roubo
    [Tags]    CT-045    AUT-294    renan.bortoletto    core
    Dado que acessei a home do cartao   ${cartao.cpf_ct045}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E sigo o fluxo de Perda ou roubo "Roubaram/Furtaram"
    Então sou encaminhado a digitar a senha eletrônica

CT46 - Senha eletrônica Incorreta - Contactless
    [Tags]    CT-046    AUT-335    renan.bortoletto    core
    Dado que estou na home de cartoes com token cvv habilitado   ${cartao.cpf_ct046}    ${cartao.senha}     ${cartao.cvv_ct046}
    Quando Clicar no botão mais opções
    E sigo o fluxo de “Compras por aproximação”
    E digito a senha eletrônica INCORRETA
    Então é exibida modal "senha inválida, tente novamente"

CT047 - Alterar vencimento da fatura - selecionar cartão e data
    [Tags]    CT-047    AUT-273   renan.bortoletto    core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct047}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico em "Alterar vencimento"
    E seleciono o cartão desejado
    Então ao clicar em uma data diferente sou redirecionado para outra tela

CT048 - Alterar vencimento da fatura - selecionar cartão e data
    [Tags]    CT-048    AUT-274   renan.bortoletto    core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct048}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico em "Alterar vencimento"
    E seleciono o cartão desejado
    E "Clico" no Confirmar Alteração
    Então será solicitado para eu colocar minha senha eletrônica

CT49 - Menu de cartões Com a Tela de 20 reais
    [Tags]    CT-049    AUT-339    renan.bortoletto    core
    Dado que acessei a home do cartao   ${cartao.cpf_ct049}    ${cartao.senha}
    Quando visualizo na tela informações sobre a necessidade de depositar 20 reais
    Então consigo visualizar o botão "Fazer depósito"

CT050 - Senha eletrônica incorreta Titular
    [Tags]    CT-050    AUT-341   renan.bortoletto    core
    Dado que estou na home de cartoes com token cvv habilitado   ${cartao.cpf_ct050}    ${cartao.senha}     ${cartao.cvv_ct050}
    Quando clico no botão "Senha do Cartão"
    E sigo o fluxo inserindo a senha eletrônica INCORRETA        ${cartao.cvv_ct050}
    Então visualizo a mensagem "senha inválida, tente novamente"

CT051 - Desbloqueio Temporário Cartão Debito (Home Cartões) Sem Token Ativo
    [Tags]    CT-051    AUT-313   renan.bortoletto    core
    Dado que estou na home de cartões sem token       ${cartao.cpf_ct051}    ${cartao.senha}
    Quando faço o desbloqueio do cartão ativando o token    ${cartao.cvv_ct051}
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT052 - Desbloqueio Temporário Cartão Debito (Menu mais Opções) Sem Token Ativo
    [Tags]    CT-052   AUT-315    renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct052}    ${cartao.senha}
    Quando clico em desbloquear cartao pelo menu mais opcoes    ${cartao.cvv_ct052}
    Então sou direcionado para a home de cartões com o cartão Desbloqueado para débito

CT053 - Desbloqueio Temporário Cartão Debito (Menu mais Opções) Token Ativo
    [Tags]    CT-053   AUT-316    renan.bortoletto      core
    Dado que estou na home de cartoes com token cvv habilitado       ${cartao.cpf_ct053}    ${cartao.senha}    ${cartao.cvv_ct053}
    Quando clico em desbloquear cartao pelo menu mais opcoes com token ativo
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT054 - Desbloqueio Temporário Cartão Debito (Home Cartões) Token Ativo
    [Tags]    CT-054    AUT-314   renan.bortoletto    core
    Dado que estou na home de cartoes com token cvv habilitado      ${cartao.cpf_ct054}    ${cartao.senha}    ${cartao.cvv_ct054}
    Quando faço o desbloqueio do cartão
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT055 - Desbloqueio Temporário Cartão Credito (Menu mais Opções) Sem Token Ativo
    [Tags]      CT-055   AUT-309  renan.bortoletto      core
    Dado que acessei a home do cartao       ${cartao.cpf_ct055}    ${cartao.senha}
    Quando clico em desbloquear cartao pelo menu mais opcoes     ${cartao.cvv_ct055}
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT056 - Desbloqueio Temporário Cartão Credito (Menu mais Opções) Token Ativo
    [Tags]      CT-056   AUT-310  renan.bortoletto      core
    Dado que estou na home de cartoes com token cvv habilitado      ${cartao.cpf_ct056}    ${cartao.senha}    ${cartao.cvv_ct056}
    Quando clico em desbloquear cartao pelo menu mais opcoes com token ativo
    Então sou direcionado para a home de cartões com o cartão Desbloqueado

CT57 - Cancelar débito automático
    [Tags]    CT-057    AUT-320    renan.bortoletto    core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct057}    ${cartao.senha}
    Quando Clicar no botão mais opções
    E clico em debito automatico
    Então excluo debito automatico

CT059 - Bloquear Cartão Credito Sem Token ativo
    [Tags]    CT-059    AUT-311   renan.bortoletto    core
    Dado que estou na home de cartões sem token       ${cartao.cpf_ct059}    ${cartao.senha}
    Quando faço o bloqueio temorário do cartão ativando o token    ${cartao.cvv_ct059}
    Então sou direcionado a home de cartões com a mensagem "Cartão bloqueado temporariamente" e o botão "Desbloquear o cartão"

CT060 - Bloquear Cartão Debito Token ativo
    [Tags]    CT-060    AUT-318   renan.bortoletto    core
    Dado que estou na home de cartoes com token cvv habilitado        ${cartao.cpf_ct060}    ${cartao.senha}     ${cartao.cvv_ct060}
    Quando faço o bloqueio temorário do cartão
    Então sou direcionado a home de cartões com a mensagem "Cartão bloqueado temporariamente" e o botão "Desbloquear o cartão"

CT061 - Bloquear Cartão Debito Sem Token ativo
    [Tags]    CT-061    AUT-317   renan.bortoletto    core
    Dado que estou na home de cartões sem token       ${cartao.cpf_ct061}    ${cartao.senha}
    Quando faço o bloqueio temorário do cartão ativando o token     ${cartao.cvv_ct061}
    Então sou direcionado a home de cartões com a mensagem "Cartão bloqueado temporariamente" e o botão "Desbloquear o cartão"

CT062 - Cartão titular Status Em preparação
    [Tags]      CT-062   AUT-352  renan.bortoletto      core
    Dado que estou na home do aplicativo       ${cartao.cpf_ct062}    ${cartao.senha}
    Quando acesso a home de cartões
    Então vejo o cartão com o Status Em preparação

CT063 - Copiar número cartão virtual
    [Tags]    CT-063    AUT-135   renan.bortoletto    core
    Dado que estou na home de cartoes com o token ativo       ${cartao.cpf_ct063}    ${cartao.senha}
    Quando toco no botão "Copiar numero do cartão" na parte inferior da tela
    Então o numero do cartão virtual na tela é copiado para o Clipboard do celular

CT064 - Cartão titular Status Em preparação
    [Tags]      CT-064   AUT-351  renan.bortoletto
    Dado que estou na home do aplicativo       ${cartao.cpf_ct064}    ${cartao.senha}
    Quando acesso a home de cartões
    Então vejo o cartão com o Status Coletado

CT065 - Cartão titular Status Entregue
    [Tags]      CT-065   AUT-346  renan.bortoletto
    Dado que estou na home do aplicativo       ${cartao.cpf_ct065}    ${cartao.senha}
    Quando acesso a home de cartões
    Então vejo o cartão com o Status Entregue
