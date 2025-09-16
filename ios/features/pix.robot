*** Settings ***
Resource    ../resources/base.robot

       
Test Setup        Open App
Test Teardown     Close App 

*** Variables ***
${mensagem}         ${pix.mensagem}

*** Test Cases ***
CT01 - Realizar Agendamento com sucesso
    [Tags]    CT-001    SZERO-453    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct1}    ${pix.senha}
    Quando faço um pix e clico em agendar o pagamento
    Então realizo o agendamento do PIX com sucesso

CT02 - Cancelar agendamento com sucesso
    [Tags]    CT-002    SZERO-462    thiago.campos
    Dado que possuo um PIX agendado   ${pix.cpf_ct2}    ${pix.senha}
    Quando seleciono uma transação PIX que tenho agendada
    Então consigo cancelar o agendamento deste PIX

CT03 - Validar a busca da instituição
    [Tags]    CT-003    SZERO-470    thiago.campos
    Dado que estou no fluxo de cadastro "Contato Pix” por "Agência e Conta"    ${pix.cpf_ct3}    ${pix.senha}
    Quando pesquiso por nome ou código da instituição
    Então o app retorna a lista da(s) instituição(ões) conforme a pesquisa realizada

CT04 - Validar a ativação do botão "Cadastrar Chave" após preencher os campos da tela
    [Tags]    CT-004    SZERO-472    thiago.campos
    Dado que estou no fluxo de cadastro "Contato Pix” por "Agência e Conta"    ${pix.cpf_ct4}    ${pix.senha}
    Quando preencho todos os campos da tela
    Então o app habilita o botão "Cadastrar chave"

CT05 - Realizar Agendamento sem sucesso
    [Tags]    CT-005    SZERO-478    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct5}    ${pix.senha}
    Quando faço um pix e clico em agendar o pagamento
    E digito a senha do pix errada
    Então não consigo realizar meu agendamento PIX

CT06 - Validar o comprovante do agendamento após realizar o PIX
    [Tags]    CT-006    SZERO-479    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct6}    ${pix.senha}
    Quando realizo o agendamento do PIX com sucesso
    Então consigo visualizar o comprovante do meu PIX com os dados do agendamento

CT07 - Validar o comprovante do agendamento no Extrato da conta
    [Tags]    CT-007    SZERO-480    thiago.campos
    Dado que possuo um PIX agendado   ${pix.cpf_ct7}    ${pix.senha}
    Quando seleciono uma transação PIX que tenho agendada
    Então consigo visualizar o comprovante do meu PIX com os dados do agendamento pelo extrato

CT08 - Cancelar agendamento sem sucesso
    [Tags]    CT-008    SZERO-481    thiago.campos
    Dado que possuo um PIX agendado   ${pix.cpf_ct8}    ${pix.senha}
    Quando seleciono uma transação PIX que tenho agendada
    E digito minha senha incorretamente
    Então não consigo cancelar o agendamento deste PIX

CT09 - Validar o contato cadastrado na lista de contatos
    [Tags]    CT-009    SZERO-493    thiago.campos
    Dado estou na home do Pix   ${pix.cpf_ct9}    ${pix.senha}
    Quando clico no menu “Meus contatos Pix”
    Então vejo a lista de contatos cadastrados

CT10 - Validar extrato pix para clientes que já realizaram transações Pix
    [Tags]    CT-010    SZERO-503    thiago.campos
    Dado estou na home do Pix com cliente que realizou pix   ${pix.cpf_ct10}    ${pix.senha}
    Quando clico no botão "Extrato e Devolução" da home Pix
    Então o app apresenta o Extrato Pix com todas as transações realizadas

CT11 - Enviar Pix hoje informando agencia e conta
    [Tags]    CT-011    SZERO-568    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct11}    ${pix.senha}
    Quando seleciono o contato pix com a chave Agencia e Conta cadastrado
    Então consigo realizar um PIX com sucesso

CT12 - Validar agendar pagamento com valor acima do limite permitido na conta corrente
    [Tags]    CT-012    SZERO-490    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct12}    ${pix.senha}
    Quando faço um pix acima do valor limite da transação da conta e clico em agendar o pagamento
    Então realizo o agendamento do PIX com sucesso

CT13 - Validar agendar pagamento com valor acima do saldo na conta corrente
    [Tags]    CT-013    SZERO-491    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct13}    ${pix.senha}
    Quando faço um pix acima do valor na conta e clico em agendar o pagamento
    Então realizo o agendamento do PIX com sucesso

CT14 - Informar CPF/CNPJ inválidos no cadastro de chave
    [Tags]    CT-014    SZERO-496    vinicius.franca
    Dado que estou no fluxo de cadastro "Contato Pix” por "Agência e Conta"    ${pix.cpf_ct14}    ${pix.senha}
    E seleciono um banco
    Quando informo um CPF/CNPJ inválidos
    Então o app exibe a mensagem "Número inválido"

CT15 - Validar as 3 telas Walkthrough do botão “Ajuda”
    [Tags]    CT-015    SZERO-2379    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct15}    ${pix.senha}
    Quando clico no botão “Ajuda”
    Então o app apresenta as 3 telas esperadas

CT16 - Validar as cápsulas, soma de valores e formatação na tela Valor do Pix
    [Tags]    CT-016    SZERO-2381    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct16}    ${pix.senha}
    Quando clico nas cápsulas de valores
    Então o app realiza a soma entre os valores selecionados mostrando o resultado com a formatação R$ X,XX
    E consigo limpar o valor clicando no icone X

CT17 - Validar a ativação do botão "Escolher forma de pagamento" após selecionar/inserir um valor para envio/agendamento
    [Tags]    CT-017    SZERO-2383    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct17}    ${pix.senha}
    Quando seleciono/insiro um valor maior de R$ 0,00
    Então o app habilita o botão “Continuar para revisão”

CT18 - Validar tipos de chave para cadastro
    [Tags]    CT-018    SZERO-498    thiago.campos
    Dado que estou na tela "Cadastrar novo contato Pix"    ${pix.cpf_ct18}    ${pix.senha}
    Então o app apresenta as opções de "Agência e Conta" e "Chave Pix"

CT19 - Enviar Pix hoje a partir da chave CPF
    [Tags]    CT-019    SZERO-560    thiago.campos
    Dado que acessei a home do PIX   ${pix.cpf_ct19}    ${pix.senha}
    Quando faço um pix hoje com chave CPF válida
    Então realizo o PIX com sucesso

CT20 - Validar os menus no carrossel
    [Tags]    CT-020    SZERO-501    thiago.campos
    Dado que acessei a home do PIX   ${pix.cpf_ct20}    ${pix.senha}
    Então o app apresenta os menus: Enviar Pix, Receber Pix, Pagar com QR Code, Pix Saque e Pix Troco, Pix Copia e Cola, Meus contatos Pix, Meus limites Pix

CT21 - Realizar pagamento pelo Pix Copia e Cola com valor
    [Tags]    CT-021    SZERO-523    thiago.campos
    Dado que estou na tela de informar o código Copia e Cola   ${pix.cpf_ct21}    ${pix.senha}
    Quando informo um código com valor de pagamento predefinido
    Então visualizo a tela de pagamento pix realizado com sucesso
    E consigo validar as informações do pix copia e cola e compartilhar o comprovante

CT22 - Realizar pagamento pelo Pix Copia e Cola sem valor
    [Tags]    CT-022    SZERO-527    thiago.campos
    Dado que estou na tela de informar o código Copia e Cola   ${pix.cpf_ct22}    ${pix.senha}
    Quando informo um código sem valor de pagamento predefinido
    Então visualizo a tela de pagamento pix realizado com sucesso

CT23 - Informar o código do pix a partir da tela de leitura de QR Code
    [Tags]    CT-023    SZERO-534    thiago.campos
    Dado que acessei a home do PIX    ${pix.cpf_ct23}    ${pix.senha}
    Quando seleciono a opção de pagar com QR code
    Então devo visualizar a tela de informar o código do pix a ser pago

CT24 - Ler novamente um código do pix sem valor
    [Tags]    CT-024    SZERO-535    thiago.campos
    Dado que estou na tela de informar o código Copia e Cola    ${pix.cpf_ct24}    ${pix.senha}
    Quando informo um código do pix sem valor
    E aciono a opção de "Ler novamente"
    Então visualizo a tela anterior onde deve ser possível informar novamente um código de QR Code

CT25 - Validar busca de favorecido pesquisando pelo nome ou parte do nome
    [Tags]    CT-025    SZERO-2407    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct25}    ${pix.senha}
    Quando pesquiso pelo nome ou parte do nome do contato
    Então o app lista o contato encontrado conforme a pesquisa realizada

CT26 - Validar ícone do QR Code
    [Tags]    CT-026    SZERO-2408    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct26}    ${pix.senha}
    Quando clico no ícone do qr code
    Então o app abre a câmera para a decodificação do qr code

CT27 - Clicar no ícone da lixeira quando só tem uma chave vinculada
    [Tags]    CT-027    SZERO-2415    thiago.campos
    Dado que estou na tela Informações do contato    ${pix.cpf_ct27}    ${pix.senha}    ${pix.carlos}
    Quando clico no lápis para editar o contato
    E clico na lixeira para deletar o contato
    Então o app apresenta a modal "Contato será excluído"

CT28 - Validar botão "Cadastrar nova chave Pix"
    [Tags]      CT-028   SZERO-2419  vinicius.franca
    Dado estou na home do Pix                      ${pix.cpf_ct28}        ${pix.senha}
    Quando clico no botão "Cadastrar nova chave Pix"
    Então sou direcionado ao fluxo de Cadastro de chave na tela "Tipo Chave"

CT29 - Validar a lista de chaves vazia
    [Tags]    CT-029    SZERO-2416    thiago.campos
    Dado que acessei a home do PIX    ${pix.cpf_ct29}    ${pix.senha}
    Quando clico no botão "Ver minhas chaves"
    Então o app apresenta a tela Minhas chaves vazia
    E o botão "Cadastrar nova chave"

CT30 - Validar a lista de chaves vinculadas a um contato
    [Tags]    CT-030    SZERO-2425    thiago.campos
    Dado que estou na tela Informações do contato    ${pix.cpf_ct30}    ${pix.senha}    ${pix.carlos}
    Quando verifico a label "Selecione a chave para enviar"
    Então o app apresenta a chave vinculada ao contato selecionado

CT31 - Pesquisar pelo nome ou parte da chave não cadastrada
    [Tags]    CT-031    SZERO-2431    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct31}    ${pix.senha}
    Quando insiro o nome, parte do nome ou parte dos dados de um chave na qual o favorecido não encontra-se na lista
    Então o app apresenta as mensagens “Não foi encontrada nenhuma chave Pix” e “Verifique se os dados estão corretos e tente novamente”

CT32 - Não realizar o cadastro da chave E-mail informando o código incorreto
    [Tags]    CT-032    SZERO-2435    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct32}    ${pix.senha}
    Quando clico para cadastrar chave E-mail
    E tento cadastrar a chave com código do e-mail errado
    Então o app apresenta a modal "O Token digitado não é válido"

CT33 - Validar a lista de favorecidos vazia
    [Tags]      CT-033   SZERO-2423  vinicius.franca
    Dado que acessei a home do PIX                    ${pix.cpf_ct33}           ${pix.senha}
    Quando acesso a tela Enviar Pix
    Então visualizo a mensagem                        ${mensagem.massa_sem_chave}

CT34 - Não realizar o cadastro da chave Número de Celular informando o SMS incorreto
    [Tags]    CT-034    SZERO-2466    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct34}    ${pix.senha}
    Quando clico para cadastrar chave Número de Celular
    E tento cadastrar a chave com código sms errado
    Então o app apresenta a modal "O Token digitado não é válido"

CT35 - Pular a exibição do Walkthrough
    [Tags]    CT-035    SZERO-2470    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct35}    ${pix.senha}
    Quando clico no botão “Ajuda”
    E clico no botão "Pular"
    Então o app deve fechar a exibição do walkthrough

CT36 - Não realizar o cadastro da chave E-mail com formato incorreto
    [Tags]    CT-036    SZERO-2491    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct36}    ${pix.senha}
    Quando clico para cadastrar chave E-mail
    E informo o <email> com formato incorreto
    Então o app realiza a validação e exibe a mensagem "Email inválido."

CT37 - Validar toggle "Agendar pagamento" desabilitado
    [Tags]    CT-037    SZERO-2497    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct37}    ${pix.senha}
    Então o app apresenta o toggle Agendar pagamento desabilitado por default

CT38 - Validar toggle "Salvar chave Pix nos contatos" habilitado por default
    [Tags]    CT-038    SZERO-2498    thiago.campos
    Dado que estou na tela de Revisão   ${pix.cpf_ct38}    ${pix.senha}
    Então o app apresenta o toggle "Salvar chave Pix nos contatos" habilitado por default

CT39 - Não realizar o cadastro da chave E-mail com espaços em branco
    [Tags]    CT-039    SZERO-2495    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct39}    ${pix.senha}
    Quando clico para cadastrar chave E-mail
    E informo o E-mail com espaços em branco
    Então o app realiza a validação e exibe a mensagem "Email inválido."

CT40 - Não realizar a exclusão da chave informando a senha eletrônica incorreta
    [Tags]    CT-040    SZERO-2500    thiago.campos
    Dado que estou na tela Informações do contato    ${pix.cpf_ct40}    ${pix.senha}    ${pix.leonardo}
    Quando clico para excluir a chave
    E informo a senha eletrônica INCORRETA
    Então o app não realiza a exclusão da chave selecionada

CT41 - Não permitir realizar o envio do pix sem ativação de token
    [Tags]    CT-041    SZERO-2504    thiago.campos
    Dado que acessei a home do PIX sem token válido   ${pix.cpf_ct41}    ${pix.senha}
    Quando tento realizar um pix
    Então o app apresenta a tela do fluxo de ativação de token

CT42 - Validar o título da tela "Revisão"
    [Tags]    CT-042    SZERO-2516    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct42}    ${pix.senha}
    Quando informo um valor e clico no botão "Continuar para revisão"
    Então o app apresenta a tela Revisão

CT43 - Validar o reconhecimento do tipo chave E-mail
    [Tags]    CT-043    SZERO-2558    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct43}    ${pix.senha}
    Quando insiro um email válido
    Então o app habilita o botão “Fazer Pix para este E-mail”

CT44 - Não exibir o toggle "Salvar chave Pix nos contatos" para contatos já salvos
    [Tags]    CT-044    SZERO-2546    thiago.campos
    Dado que estou na tela de Revisão com contato cadastrado    ${pix.cpf_ct44}    ${pix.senha}
    Quando verifico o card "Chave selecionada"
    Então o app não apresenta o toggle "Salvar chave Pix nos contatos" por default

CT45 - Realizar agendamento de PIX sem saldo e limite zerado
    [Tags]    CT-045    SZERO-2555    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct45}    ${pix.senha}
    Quando faço um pix e clico em agendar o pagamento
    Então sou direcionado para tela de "Revisão"
    E consigo agendar o Pix

CT46 - Excluir chave Aleatória
    [Tags]    CT-046    SZERO-2530    thiago.campos
    Dado que possuo uma chave aleatória cadastrada   ${pix.cpf_ct46}    ${pix.senha}
    Quando excluo a chave
    Então a chave aleatoria é removida da listagem

CT47 - Validar o reconhecimento do tipo de chave em um número que pode ser chave CPF ou CNPJ
    [Tags]    CT-047    SZERO-2540    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct47}    ${pix.senha}
    Quando insiro um <número> que esteja na formatação de uma chave CPF
    E visualizo que ele se apresenta como uma chave CPF
    E acrescento dígitos para entrar na formatação de CNPJ
    Então o app verifica que o tipo da chave se transformou em CNPJ, conforme a quantidade de dígitos inseridos

CT48 - Validar cadastrar chave Aleatória
    [Tags]    CT-048    SZERO-2404    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix sem chave aletória cadastrada  ${pix.cpf_ct48}    ${pix.senha}
    Quando cadastro uma chave aleatória
    Então consigo ver o card "Chave solicitada para cadastro" com as devidas informações

CT49 - Não realizar o envio do pix com conta bloqueada para débito
    [Tags]    CT-049    SZERO-2428    thiago.campos
    Dado que estou na home do app com conta bloqueada para débito   ${pix.cpf_ct49}    ${pix.senha}
    Quando abro a funcionalidade de Enviar Pix
    Então o app apresenta a modal com o título "Sua conta está bloqueada para realizar transações"

CT50 - Validar o reconhecimento do tipo chave CNPJ com formatação
    [Tags]    CT-050    SZERO-2526    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct50}    ${pix.senha}
    Quando insiro um cnpj válido com formatação
    Então o app habilita o botão “Fazer Pix para este CNPJ”

CT51 - Validar o reconhecimento do tipo chave CNPJ sem formatação
    [Tags]    CT-051    SZERO-2527    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct51}    ${pix.senha}
    Quando insiro um cnpj válido sem formatação
    Então o app habilita o botão “Fazer Pix para este CNPJ”

CT52 - Validar o reconhecimento do tipo de chave pix
    [Tags]    CT-052    SZERO-2522    bruno.herique
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct52}    ${pix.senha}
    Quando insiro uma chave que pode ser numero celular ou CPF
    Então app permite que o usuário selecione se o número é uma chave CPF ou Celular

CT53 - Validar card "Resumo da operação" com preenchimento da Descrição
    [Tags]    CT-053    SZERO-309    thiago.campos
    Dado que estou na tela de Revisão do PIX   ${pix.cpf_ct53}    ${pix.senha}    ${pix.chave_aleatoria}
    Quando preencho a descrição
    E finalizo o PIX
    Então o app apresenta o card com as informações: Nome e chave do cliente, nome e dados do banco do cliente, valor da transação, Descrição

CT54 - Editar a chave selecionada
    [Tags]    CT-054    SZERO-743    thiago.campos
    Dado que estou na tela de Revisão com contato cadastrado    ${pix.cpf_ct54}    ${pix.senha}
    Quando clico no link Editar do card “Chave selecionada”
    Então sou redirecionado para a lista de contatos

CT55 - Validar o compartilhamento do comprovante na tela de sucesso
    [Tags]    CT-055    SZERO-2406    thiago.campos
    Dado que estou na tela de sucesso do envio do Pix    ${pix.cpf_ct55}    ${pix.senha}    ${pix.chave_cpf2}
    Quando clico no botão Compartilhar comprovante
    Então sistema disponibiliza as opções de compartilhamento

CT56 - Validar o layout da tela de sucesso após o agendamento do qr code
    [Tags]    CT-056    SZERO-550    thiago.campos
    Dado que estou na tela de sucesso de um agendamento de qr code    ${pix.cpf_ct56}    ${pix.senha}
    Então o app apresenta a tela com o título "Seu Pix foi agendado com sucesso!"

CT57 - Ocultar a opção de chave CPF e aleatória para cadastro quando já se possui uma
    [Tags]    CT-057    SZERO-2474    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct57}    ${pix.senha}
    Então o app não apresenta as chaves Aleatória e CPF como uma opção de cadastro

CT58 - Enviar Pix e validar o débito no extrato da conta corrente
    [Tags]    CT-058    SZERO-820    thiago.campos
    Dado que realizo um PIX de valor aleatório com sucesso    ${pix.cpf_ct58}    ${pix.senha}    ${pix.chave_cpf2}
    Quando eu acesso o extrato da conta corrente
    Então o app apresenta o registro de débito do pix

CT59 - Validar a formatação da máscara da chave abaixo do nome do banco
    [Tags]    CT-059    SZERO-2421    thiago.campos
    Dado que estou na tela Informações do contato    ${pix.cpf_ct59}    ${pix.senha}    ${pix.maria}
    Então o app apresenta em qual banco se encontra a chave
    E a mesma é apresentada com máscara, conforme o tipo de chave selecionada

CT60 - Ocultar o valor do saldo
    [Tags]    CT-060    SZERO-2468    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct60}    ${pix.senha}
    Quando clico na label “Toque para mostrar”
    E clico no ícone do “olho”
    Então o app oculta o valor e apresenta a label Toque para mostrar

CT61 - Validar link “Ver minhas chaves” no card “Minhas chaves Pix”
    [Tags]    CT-061    SZERO-2608    thiago.campos
    Dado estou na home do Pix   ${pix.cpf_ct61}    ${pix.senha}
    Quando clico no botão "Ver minhas chaves"
    Então o app redireciona a tela “Minhas chaves”

CT62 - Validar a exibição do card "Minhas chaves" com o ícone
    [Tags]    CT-062    SZERO-2609    thiago.campos
    Dado estou na home do Pix   ${pix.cpf_ct62}    ${pix.senha}
    Então o app apresenta o card com o subtítulo “Cadastre e gerencie suas chaves Pix”
    E o botão “Ver minhas chaves”

CT63 - Validar tela "Extrato e Devolução" sem transações realizadas
    [Tags]    CT-063    SZERO-2610    thiago.campos
    Dado estou na home do Pix   ${pix.cpf_ct63}    ${pix.senha}
    Quando clico no botão "Extrato e Devolução" da home Pix
    Então o app apresenta a mensagem “Não existem lançamentos”

# CT comentado pois o card “Última transação” foi removido e o SZERO-2610 foi alterado pra cobrir o novo fluxo.
# Iremos manter no projeto caso haja algum problema em prod e esse fluxo tenha que ser restaurado.
# CT64 - Validar card “Última transação” sem transações realizadas
#     [Tags]    CT-064    SZERO-2611    thiago.campos
#     Dado estou na home do Pix   ${pix.cpf_ct64}    ${pix.senha}
#     Então o app apresenta o card “Última transação” sem nenhum dado a ser exibido

CT65 - Validar opções de cadastro de chave - Conta PJ
    [Tags]    CT-065    SZERO-2514    thiago.campos
    Dado estou na home do Pix conta PJ   ${pix.cpf_ct65}    ${pix.senha}
    Quando acesso a tela de "Cadastrar nova chave"
    Então o app apresenta a tela Escolha qual tipo de chave você quer criar"
    E exibe as opções "E-mail", "Número de celular", "Chave aleatória" e "CNPJ"

CT66 - Enviar Pix e validar o crédito no extrato da conta corrente do cliente recebedor
    [Tags]    CT-066    SZERO-2524    thiago.campos
    Dado que realizo um PIX de valor aleatório com sucesso    ${pix.cpf_ct66}    ${pix.senha}    ${pix.chave_cpf}
    Quando eu realizo o login com o usuário recebedor
    Então o app apresenta o registro de crédito do pix

CT67 - Não permitir realizar o pagamento do mesmo QR Code dinâmico mais de uma vez
    [Tags]    CT-067    SZERO-2502    thiago.campos
    Dado que estou na tela de informar o código Copia e Cola   ${pix.cpf_ct67}    ${pix.senha}
    Quando realizo a decodificação do QR Code
    Então o app não permite que seja feito o pagamento outra vez

CT68 - Validar o layout da tela de sucesso após o pagamento do qr code
    [Tags]    CT-068    SZERO-549    thiago.campos
    Dado que estou na tela de sucesso de um pagamento de qr code   ${pix.cpf_ct68}    ${pix.senha}
    Então visualizo a tela de pagamento pix realizado com sucesso

CT69 - Pagar qr code estático - Copia e Cola
    [Tags]    CT-069    SZERO-2442    thiago.campos
    Dado que estou na tela de informar o código Copia e Cola   ${pix.cpf_ct69}    ${pix.senha}
    Quando colo o código do qr code estático
    E confirmo o pagamento
    Então visualizo a tela de pagamento pix realizado com sucesso

CT70 - Não realizar o envio do pix para contato em que o número da conta não pertence ao CPF
    [Tags]      CT-070   SZERO-2624    bruno.hsilva
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct70}    ${pix.senha}
    Quando seleciono o contato pix
    Então consigo realizar um PIX com sucesso
    E acesso o extrato da conta corrente
    E o envio não foi realizado

CT71 - Validar Ocultar o botão "Cadastrar nova chave" se tiver 5 chaves listadas
    [Tags]     CT-071   SZERO-2630  bruno.hsilva
    Dado que acessei a home do PIX    ${pix.cpf_ct71}    ${pix.senha}
    Quando clico no botão "Ver minhas chaves"
    E possuo 5 chaves ativas ou pendentes
    Então o app não apresenta o botão "Cadastrar nova chave"

CT72 - Validar o reconhecimento do tipo de chave Aleatória sem formatação
    [Tags]    CT-072    SZERO-2614    bruno.hsilva
    Dado que estou na tela inserir chave pix                ${pix.cpf_ct72}    ${pix.senha}
    Quando insiro uma chave aleatória sem formatação        ${pix.chave_aleatoria_sem_formatacao}
    Então o app deve habilitar o botão “Fazer Pix para esta chave aleatória”.

CT73 - Validar o reconhecimento do tipo de chave celular com o código do país.
    [Tags]    CT-073    SZERO-2616    bruno.herique
    Dado que acessei a funcionalidade de Enviar PIX               ${pix.cpf_ct73}    ${pix.senha}
    Quando insiro um telefone válido com o código do país         ${pix.numero_celular_cod_pais}
    Então o app habilita o botão “Fazer Pix para este Celular”

# CT comentado pois o card “Última transação” foi removido e o SZERO-503 foi alterado pra validar o novo fluxo.
# Iremos manter no projeto caso haja algum problema em prod e esse fluxo tenha que ser restaurado.
# CT74 - Validar Enviar Pix e validar o débito no extrato da conta corrente
#     [Tags]    CT-074    SZERO-504    bruno.hsilva
#     Dado que realizo um PIX de valor aleatório com sucesso    ${pix.cpf_ct74}    ${pix.senha}    ${pix.chave_cpf2}
#     Quando verifico o card “Última transação”
#     Então o app apresenta a data e valor da última transação realizada

CT75 - Gerar QR Code Dinâmico com dados do pagador
    [Tags]    CT-075    SZERO-537    thiago.campos
    Dado que acessei a funcionalidade de Receber PIX    ${pix.cpf_ct75}    ${pix.senha}
    Quando cadastro um QR code dinâmico
    Então gero um QR Code dinâmico com sucesso e consigo copiar o código
    
CT76 - Gerar QR Code Dinâmico sem dados do pagador
    [Tags]    CT-076    SZERO-538    thiago.campos
    Dado que acessei a funcionalidade de Receber PIX    ${pix.cpf_ct76}    ${pix.senha}
    Quando cadastro um QR code dinâmico sem dados do pagador
    Então gero um QR Code dinâmico com sucesso e consigo compartilhar o código

CT77 - Validar compartilhar o comprovante a partir do extrato da conta corrente
    [Tags]    CT-077    SZERO-2619    thiago.campos
    Dado que possuo um PIX agendado    ${pix.cpf_ct77}    ${pix.senha}
    Quando seleciono uma transação PIX que tenho agendada
    E clico no botão "Compartilhar"
    Então sistema disponibiliza as opções de compartilhamento

CT78 - Validar a data selecionada na tela de Revisão
    [Tags]    CT-078    SZERO-2620    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct78}    ${pix.senha}
    Quando agendo um PIX e pego a data do agendamento
    Então deverá apresentar a data do agendamento na tela de revisão

CT79 - Gerar QR Code Estático sem valor
    [Tags]    CT-079    SZERO-539    bruno.hsilva
    Dado que acessei a funcionalidade de Receber PIX no app do BMG        ${pix.cpf_ct79}    ${pix.senha}
    Quando clico para realizar um QR Code estático
    E realizo o fluxo sem passar um valor para o PIX
    Então gero um QR Code com sucesso
    
CT80 - Gerar QR Code Estático com valor
    [Tags]    CT-080    SZERO-540    bruno.hsilva
    Dado que acessei a funcionalidade de Receber PIX no app do BMG        ${pix.cpf_ct80}    ${pix.senha}
    Quando clico para realizar um QR Code estático
    E informo um valor para o QR code
    Então gero um QR Code com sucesso

CT81 - Validar os dados do usuário no card “Minhas informações” com chave cadastrada
    [Tags]     CT-081    SZERO-502    thiago.campos
    Dado que acessei a home do PIX    ${pix.cpf_ct81}    ${pix.senha}
    Então o app apresenta os dados “Nome do cliente”, "Chave cadastrada" e "Compartilhar chave"

CT82 - Não permitir selecionar datas passadas
    [Tags]    CT-082    SZERO-475    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct82}    ${pix.senha}
    Quando clico para agendar o pagamento
    Então não consigo selecionar uma data menor do que a atual

CT83 - Não permitir gerar QR Code sem possuir chave ativa
    [Tags]    CT-083    SZERO-2625    bruno.hsilva
    Dado que acessei a funcionalidade de Receber PIX no app do BMG        ${pix.cpf_ct83}    ${pix.senha}
    Então o app apresenta a tela "Cadastre sua chave Pix"
    E os botões "Cadastrar chave Pix" e "Deixar pra depois"

CT84 - Alterar a chave na geração do QR Code
    [Tags]    CT-084    SZERO-541    bruno.hsilva
    Dado que acessei a funcionalidade de Receber PIX no app do BMG        ${pix.cpf_ct84}    ${pix.senha}
    Quando clico para realizar um "QR Code dinâmico"
    E informo um valor para o QR code com pagador
    E clico no link "Editar" na tela de revisão
    Então sou redirecionado à tela "Minhas chaves"

CT85 - Não permitir gerar o qr code dinâmico sem valor.
    [Tags]    CT-085    SZERO-2627    bruno.hsilva
    Dado que acessei a funcionalidade de Receber PIX no app do BMG        ${pix.cpf_ct85}    ${pix.senha}
    Quando clico para realizar um "QR Code dinâmico"
    Entao botao continuar fica desabilitado

CT88 - Permitir que o app tenha acesso à câmera na leitura do qr code
    [Tags]    CT-088    SZERO-2626    thiago.campos
    Dado que acessei a home do PIX   ${pix.cpf_ct88}    ${pix.senha}
    Quando clico no botão Pagar com QR Code da home PIX
    Então o app habilita a câmera para a leitura do qr code

CT89 - Não permitir alteração no valor do QR Code
    [Tags]    CT-089    SZERO-2629    thiago.campos
    Dado que estou na tela de informar o código Copia e Cola   ${pix.cpf_ct89}    ${pix.senha}
    Quando informo um código com valor de pagamento predefinido e sigo até a tela de revisão
    Então verifico o valor do QR Code no formato de um link branco e não consigo alterar o valor

CT90 - Não permitir que a data do agendamento seja maior que 120 dias a partir da data atual
    [Tags]    CT-090    SZERO-474    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct90}    ${pix.senha}
    Quando clico para agendar o pagamento
    Então não consigo selecionar uma data maior que 120 dias a partir da data atual

CT91 - Validar o limite de transação
    [Tags]    CT-091    SZERO-2612    thiago.campos
    Dado que estou na tela “Valor do Pix”   ${pix.cpf_ct91}    ${pix.senha}
    Então o app apresenta os valores conforme configurado em Meus Limites Pix

CT92 - Excluir chave de contato quando tiver mais de uma chave vinculada
    [Tags]    CT-092    SZERO-2414    thiago.campos
    Dado que estou na tela Informações do contato    ${pix.cpf_ct92}    ${pix.senha}    ${pix.maria}
    Quando faço a exclusão de uma das duas chaves
    Então a chave é removida
    E consigo adicionar a chave novamente

CT93 - Excluir única chave vinculada ao contato
    [Tags]    CT-093    SZERO-2621    thiago.campos
    Dado estou na tela Meus contatos PIX    ${pix.cpf_ct93}    ${pix.senha}
    Quando faço a exclusão de uma chave única do contato
    Então o contato é excluido
    E consigo adicionar o contato com chave novamente

CT94 - Excluir contato com única chave vinculada
    [Tags]    CT-094    SZERO-2622    thiago.campos
    Dado estou na tela Meus contatos PIX    ${pix.cpf_ct94}    ${pix.senha}
    Quando faço a exclusão do contato
    Então o contato é excluido
    E consigo adicionar o contato com chave novamente

CT95 - Não permitir envio de pix para a mesma conta
    [Tags]    CT-095    TQA-405    thiago.campos
    Dado que acessei a funcionalidade de Enviar PIX   ${pix.cpf_ct95}    ${pix.senha}
    Quando faço um pix para o mesmo CPF da conta      ${pix.cpf_ct95}
    Então o app deve apresentar a mensagem dizendo não ser possível fazer pix para a mesma conta

CT96 - Cadastrar chave CPF
    [Tags]    CT-096    TQA-400    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix sem chave CPF cadastrada  ${pix.cpf_ct96}    ${pix.senha}
    Quando cadastro uma chave CPF
    Então o app apresenta a tela "Solicitação de Chave Pix enviada com sucesso!"

CT97 - Excluir chave CPF
    [Tags]    CT-097    TQA-391    thiago.campos
    Dado que possuo uma chave CPF cadastrada   ${pix.cpf_ct97}    ${pix.senha}
    Quando excluo a chave
    Então a chave CPF é removida da listagem

CT98 - Não permitir o cadastro de chave CPF sem token ativo
    [Tags]    CT-098    TQA-401    thiago.campos
    Dado que acessei a home do PIX sem token válido    ${pix.cpf_ct98}    ${pix.senha}
    Quando tento cadastrar uma chave CPF
    Então o app apresenta a tela do fluxo de ativação de token

CT99 - Não realizar o cadastro da chave informando a senha eletrônica incorreta
    [Tags]    CT-099    TQA-394    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct99}    ${pix.senha}
    Quando clico para cadastrar chave E-mail
    E tento cadastrar a chave com senha invalida
    Então visualizo a mensagem "Senha inválida. Tente novamente."

CT100 - Não validar o saldo na geração de QR Code
    [Tags]    CT-100    TQA-446    thiago.campos
    Dado que acessei a funcionalidade de Receber PIX no app do BMG        ${pix.cpf_ct100}    ${pix.senha}
    Quando clico para realizar um "QR Code dinâmico"
    E insiro o valor maior do que o valor disponível na conta corrente
    Então gero um QR Code com sucesso

CT101 - Não realizar o cadastro da chave E-mail sem informar o código enviado por email
    [Tags]    CT-101    TQA-393    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct101}    ${pix.senha}
    Quando clico para cadastrar chave E-mail
    E tento cadastrar a chave sem inserir o código do e-mail
    Então visualizo a mensagem "Campo obrigatório"

CT102 - Não realizar o cadastro da chave Número de Celular sem informar o código enviado por SMS
    [Tags]    CT-102    TQA-392    thiago.campos
    Dado que estou na tela de Cadastro de chave Pix   ${pix.cpf_ct102}    ${pix.senha}
    Quando clico para cadastrar chave Número de Celular
    E tento cadastrar a chave sem inserir o código do SMS
    Então visualizo a mensagem "Campo obrigatório"

CT103 - Validar cadastrar e excluir chave Numero de Celular
    [Tags]    CT-103    TQA-398    thiago.campos    core
    Dado que estou na tela de Cadastro de chave Pix sem chave numero de celular cadastrada  ${pix.cpf_ct103}    ${pix.senha}
    Quando cadastro uma chave numero de celular
    Então visualizo a mensagem "Solicitação de Chave Pix enviada com sucesso!"
    E valido que seja possivel criar uma nova chave celular
    E excluo a chave pix    ${PIX_BTN_CHAVE_CELULAR_ATIVA}

CT104 - Validar cadastrar e excluir chave Email
    [Tags]    CT-104    TQA-399    thiago.campos    core
    Dado que estou na tela de Cadastro de chave Pix sem chave email cadastrada  ${pix.cpf_ct104}    ${pix.senha}
    Quando cadastro uma chave email
    Então visualizo a mensagem "Solicitação de Chave Pix enviada com sucesso!"
    E valido que seja possivel criar uma nova chave email
    E excluo a chave pix    ${PIX_BTN_CHAVE_EMAIL_ATIVA}
