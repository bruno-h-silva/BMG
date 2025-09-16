*** Settings ***
Resource    ../resources/base.robot

*** Keywords ***
##### DADO
Dado que realizei uma pesquisa na duda
    [Arguments]         ${cpf}      ${senha}    ${pesquisar}
    Fechar permissoes app
    Fazer login            ${cpf}      ${senha}
    Seguir para a home
    Acessar duda
    Log    PESQUISAR NA DUDA
    Pesquisar na Duda      ${pesquisar}

Dado que realizei um pagamento pix
    Dado que estou na tela de enviar pix com token habilitado        ${pix.cpf_com_saldo_conta}      ${pix.senha}
    Quando insiro o valor     ${pix.valor_pix_01}                                                            
    Clicar no botao      ${PIX_BTN_CONTINUAR_REVISAO}
    Clicar no botão enviar pix    
    Clicar em fechar comprovante 

##### QUANDO
Quando clico no botão
    [Arguments]              ${botao}   
    ${opcao}              Set Variable        xpath=//android.widget.TextView[@text="${botao}"]
    Clicar no botao    ${opcao}  

Quando clico no botão com Swipe
    [Arguments]              ${botao}   
    Sleep    10s
    Swipe para baixo
    ${opcao}              Set Variable        xpath=//android.widget.TextView[@text="${botao}"]
    Clicar no botao    ${opcao} 

Quando digito "Ver comprovantes"    
    Acessar duda
    Log    PESQUISAR NA DUDA
    Pesquisar na Duda Comprovantes      "Ver comprovantes"

Quando clico na opção "${opcao}" da lista
    Sleep    5s
    Swipe para baixo
    ${opcao}              Set Variable        xpath=//android.widget.TextView[@text="${opcao}"]
    Clicar no elemento    ${opcao}

Quando clico na opção "${opcao}" da lista com swipe
    sleep    5
    ${opcao}              Set Variable        xpath=//android.widget.TextView[@text="${opcao}"]
    Swipe para baixo
    Clicar no elemento    ${opcao}

Quando clico na opção "${opcao}" Button
    ${opcao}              Set Variable        xpath=//android.widget.Button[@text="${opcao}"]
    Swipe para baixo
    Clicar no botao    ${opcao}    

Quando clico na opção "finalizar"
    Verificar se elemento está visível    ${DUDA_OPCAO_FINALIZAR}
    Clicar no botao        ${DUDA_OPCAO_FINALIZAR}
    
Quando clico no botão "Outros investimentos"
    Clicar na opcao Outros investimentos

Quando clico no botão "voltar ao menu principal"
    Clicar na opcao voltar ao menu principal

Quando faço um swipe para clicar o elemento
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    Swipe para encontrar elemento    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}

Quando clico no botão "Cartão Consignado"
    clicar no botao    ${DUDA_BTN_CARTAO_CONSIGNADO}

Quando clico no botão "Empréstimo Consignado"
    clicar no botao    ${DUDA_BTN_EMPRESTIMO_CONSIGNADO}

Quando clico no botão "Portabilidade"
    Swipe para encontrar elemento      90    90    10    90    1000    ${DUDA_BTN_PORTABILIDADE}

Quando clico em "${opcao}" de debito automatico
    Clicar na opcao da lista    ${opcao}

Quando clico em "${opcao}" de cartao consignado
    Clicar na opcao de cartao consignado    ${opcao}

Quando clico em "${opcao}" de transbordo
    Clicar na opcao da lista     ${opcao}

Quando clico em "${opcao}" de tarifas
    Clicar na opcao de tarifa     ${opcao}

Quando clico em Tarifa para transações bancárias de tarifas
    Swipe para encontrar elemento     90    89   5    89     3000    ${DUDA_BTN_TARIFA_TRANSACOES_BANCARIAS}

Quando clico em "${opcao}" de pix
    Clicar na opcao de tarifa     ${opcao}

Quando clico na opção "Mais informações"
    Verificar se elemento está visível    ${DUDA_BTN_MAIS_INF}
    Clicar no botao    ${DUDA_BTN_MAIS_INF}

Quando clico na opção "Ver investimentos"
    Swipe para baixo
    Sleep    1
    Clicar no botao    ${DUDA_BTN_VER_INVESTIMENTOS}

Quando clico na opção "falar com consultor"
    Swipe para baixo
    Sleep    1
    Clicar no botao    ${DUDA_BTN_FALAR_CONSULTOR}

Quando clico na opção "Pausar Poupa pra mim"
    Clicar no botao    ${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}

Quando clico na opção "Cancelar Poupa pra mim"
    Sleep               5    
    Do Swipe By Percent     50    50    10    10    2000       
    Clicar no botao    ${DUDA_BTN_CANCELAR_POUPAPRAMIM}
Quando seleciono a opção do menu Pedir cartão adicional
    Pedir cartão adicional
    
Quando clico na opção "Resgatar benefício"
    Sleep               5
    Do Swipe By Percent     50    50    10    10    2000     
    Clicar no botao    ${DUDA_BTN_RESGATAR_BENEFICIO}

Quando clico em "Cancelar"
    Clicar no botao    ${DUDA_BTN_CANCELAR}

Quando clico em "Cartão de Crédito"
    Clicar no botao    ${DUDA_BTN_CARTAO_DE_CREDITO}
    
Quando clico no botão "Quero falar com atendente"
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_QUERO_FALAR_ATENDENTE}
    
Quando clico em "Veja o Regulamento"
    Clicar no botao    ${DUDA_BTN_VEJA_O_REGULAMENTO}
    
Quando clico em "Conhecer cartões BMG"
    Clicar no botao    ${DUDA_BTN_CONHECER_CARTOES_FARMACIA}
Quando o cliente seleciona Auxilio Brasil
    Acessar auxilio Brasil
 
Quando o cliente seleciona um valor para o deposito
    Clicar no botao    ${DUDA_BTN_VALOR}  

Quando o cliente seleciona Auxilio Emergencial
    Acessar o Auxilio Emergencial

Quando clico em "Conta Digital"
    Clicar no botao    ${DUDA_CONTA_POUPANCA_CONTADIGITAL}

Quando clico "Ir para área de cartões"
    Clicar no botao    ${DUDA_CARTOES_IR_PARA_CARTOES}

Quando clico "Mais informações sobre meus cartões"
    Clicar no botao    ${DUDA_CARTOES_MAIS_INFORMACOES}
Quando clico em "Falar com um especialista"
    Clicar no botao    ${RECUPERAR_BTN_FALAR_ESPECIALISTA}

Quando clico em "Alterar senha"
    Clicar no botao    ${RECUPERAR_BTN_ALTERAR_SENHA}

Quando clico em "Problemas com PIX"
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_PIX}
    
Quando clico na opção "Ir pro site" 
    [Arguments]                                                          ${texto}
    Swipe para validar o texto na tela  90    88    10    88     1000    ${texto}
    Click Text                                                           ${texto}

Quando clico na opção "Ir pro site" lojas help
    Sleep    3s
    Swipe para validar elemento   90    96    10    96    3000    ${DUDA_BTN_IR_SITE_HELP}
    Verificar se elemento está visível    ${DUDA_BTN_IR_SITE_HELP}
    Clicar no botao    ${DUDA_BTN_IR_SITE_HELP}
    
Quando clico em "Problemas com app"
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_APP}
    
Quando clico em "${opcao}" Cartão do Futebol Feminino
    Clicar na opcao da lista de cartão feminino   ${opcao}

Quando clico em "Dicas de segurança"
    Clicar no botao com sleep    ${DUDA_SUPORTE_DICAS_SEGURANCA}    2s

Quando clico em "Falar com atendente"
    Clicar no botao com sleep    ${DUDA_SUPORTE_FALAR_ATENDENTE}    2s

Quando clico em "Atendimento presencial"
    Clicar no botao com sleep    ${DUDA_SUPORTE_ATENDIMENTO_PRESENCIAL}    2s

Quando clico em “Site CAIXA" 
    [Arguments]              ${botao}
    Swipe para baixo    
    Quando clico no botão    ${botao}

Quando clico no botão "Finalizar"
    Sleep  5
    Click Element    ${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}

Quando clico no botão "Voltar ao menu inicial"
    Sleep    5
    Click Element   ${DUDA_BTN_VOLTAR_MENU}

Quando clico na opção "Ativar Poupa pra mim"
    Clicar no botao    ${DUDA_BTN_ATIVAR_POUPA_PEDAGIO}

Quando clico em "Cancelar”
    Clicar no botao    ${DUDA_BTN_CANCELAR_PAGAR}

Quando clico em "Ler o código de barras"
    Clicar no botao    ${DUDA_BTN_LER_CODIGO_BARRAS}

Quando clico em "Quero investir"
    Clicar no botao com sleep    ${DUDA_BTN_QUERO_INVESTIR}    2s

Quando clico em "Falar com especialista"
    Clicar no botao com sleep    ${DUDA_BTN_ESPECIALISTA_INVESTIR}    2s

Quando clico em "Super Poup BMG"
    Clicar no botao com sleep    ${DUDA_BTN_SUPER_POUP}    2s

Quando clico na opção "Agora não" 
    [Arguments]                                                          ${texto}
    ${opcao}              Set Variable        xpath=//android.widget.Button[@text="${texto}"]
    Swipe para validar o texto na tela   90    96    10    96    3000    ${texto}
    Clicar no botao    ${opcao}    

Quando clico na opção "Alterar dados cadastrais"
    Sleep    5
    Clicar no elemento     ${DUDA_BTN_ALTERAR_DADOS_CADASTRAIS}

Quando seleciono a opção Compartilhar chave PIX
    Swipe para baixo
    Sleep    1s
    Swipe para encontrar elemento     90    90    10      40     100		${DUDA_PIX_BTN_COMPARTILHAR_CHAVE_PIX}

Quando seleciono a opção Cancelar agendamento PIX
    Swipe para baixo
    Sleep    1s
    Swipe para encontrar elemento     90    90    10      40     100		    ${DUDA_PIX_BTN_CANCELAR_AGENDAMENTO}

Quando seleciono a opção "Preciso de ajuda"
    Swipe para encontrar elemento     90    90     10    40    500       ${DUDA_BTN_PRECISO_AJUDA}

Quando acesso o Conta Especialista
    Verificar se elemento está visível com tempo de espera    ${DUDA_BTN_ACESSAR_CONTA_ESPECIALISTA}        10s
    Sleep    2s
    Clicar no botao        ${DUDA_BTN_ACESSAR_CONTA_ESPECIALISTA}

Quando clico em Finalizar
    Quando faço um swipe para clicar o elemento               90    97    10    97    500    ${DUDA_BTN_FINALIZAR}

Quando clico no botão "Limites dos Cartões"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_OPCOES_LIMITE_CARTOES}

Quando clico no botão "Melhor dia de compra dos Cartões"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_OPCOES_MELHOR_DIA_COMPRA}

Quando clico no cartão Em preparação
    Clicar no botao    ${DUDA_CARTOES_CARTAO_CREDITO} 

Quando clico no botão "Saiba Mais"
    Swipe para baixo
    Clicar no botao    ${DUDA_CONTA_POUPANCA_SABERMAIS}

Quando clico no botão "Saldo dos meus investimentos"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_OPCOES_SALDO_DOS_INVESTIMENTOS}

Quando clico no botão "Empréstimo com garantia"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_BTN_EMPRESTIMO_GARANTIA}

Quando clico no botão "Fazer transferência"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_OPCOES_FAZER_TRANSFERENCIA}  

Quando clico no botão "Extrato da conta corrente"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_OPCOES_EXTRATO_DA_CONTA} 

Quando clico no botão "Consultar saldo"
    Swipe para encontrar elemento      90    98    10    98     3000    ${DUDA_OPCOES_CONSULTAR_SALDO}

Quando clico no botão "Extrato do cartão"
    Swipe para encontrar elemento      90    98    10    98     3000    ${DUDA_OPCOES_EXTRATO_DO_CARTAO}

Quando seleciono a opção “Saber mais”
    Clicar no botao com sleep    ${DUDA_CARTAO_VIRTUAL_SABER_MAIS}    3

Quando seleciono a opção “Solicitar cartão de crédito”
    Clicar no botao com sleep    ${DUDA_CARTAO_VIRTUAL_SOLICITAR_CARTAO}    3

Quando clico no botão quero saber mais LGPD
    Swipe para baixo
    Sleep    1
    Clicar no botao    ${DUDA_BTN_QUERO_SABER_MAIS_LGPD}

Quando seleciono a opção "Saber mais sobre Bmg Chip"
    Wait Until Page Contains    ${duda.bmg_chip.mensagem.faq_chip}
    Swipe para validar elemento      50    70    50    10    1000    ${DUDA_CHIP_SABER_MAIS}
    Swipe para baixo
    Clicar no botao     ${DUDA_CHIP_SABER_MAIS}

Quando seleciono a opção "Colocar crédito no Bmg Chip"
    Wait Until Page Contains    ${duda.bmg_chip.mensagem.faq_chip}
    Swipe para validar elemento      50    70    50    10    1000    ${DUDA_CHIP_COLOCAR_CREDITO}
    Swipe para baixo
    Clicar no botao     ${DUDA_CHIP_COLOCAR_CREDITO}

Quando seleciono a opção "Pedir 2° via do cartão"
    Clicar no botao com sleep    ${DUDA_CARTAO_VIRTUAL_2VIA}    3

Quando clico na opção "Investir"
    Sleep    5
    Clicar no botao    ${MINHA_CONTA_BTN_INVESTIR}  

Quando clico no botão "Empréstimo Pessoal"
    Swipe para encontrar elemento      90    90    10    90    1000    ${DUDA_BTN_EMPRESTIMO_PESSOAL}

Quando clico no botão "Consultar contratos"
    Swipe para encontrar elemento      90    90    10    90    1000    ${DUDA_BTN_CONSULTAR_CONTRATOS}

Quando clico no botão "Antecipação do Saque Aniversário"
    Swipe para baixo
    Clicar no botao        ${DUDA_BTN_ANTECIPACAO_ANIVERSARIO}

Quando clico em "${opcao}" de emprestimos
    Clicar na opcao de emprestimo     ${opcao}

Quando clico no botão "Refinanciamento"
    Swipe Up to element    ${DUDA_BTN_REFINANCIAMENTO}
    Clicar no botao        ${DUDA_BTN_REFINANCIAMENTO}

Quando clico em "${opcao}" ver comprovantes
    Clicar na opcao de ver comprovantes     ${opcao}

Quando clico num comprovante   
    Swipe para baixo
    Clicar no botao              ${DUDA_BTN_COMPROVANTE_15_DIAS} 
    Swipe para baixo
    sleep  5
    Tap With Positions    100    ${211, 562}

Quando clico no botão "Cancelar"
    Swipe para encontrar elemento    90    98    10    98     3000    ${DUDA_BTN_CANCELAR_VER_COMPROVANTES}

Quando clico no hint
    clicar no botao hint

Quando clico na opção "Minha conta"
    Swipe para baixo
    Sleep    15s
    Clicar no elemento    ${DUDA_BTN_OPCAO_MINHA_CONTA}

Quando clico na opção "Limite do cartão"
    Swipe para baixo
    Sleep    15s
    Clicar no elemento    ${DUDA_CARTOES_TXT_VIEW_LIMITE_CARTAO}

Quando clico na opção "Fatura"
    Swipe para baixo
    Sleep    15s
    Clicar no elemento    ${DUDA_CARTOES_TXT_FATURA}

Quando clico na opção "Cartão"
    Swipe para baixo
    Sleep    15s
    Clicar no elemento    ${DUDA_CARTOES_TXT_CARTAO}

##### ENTÃO ##################################################################
Então visualizo todos meus comprovantes no período informado
    [Arguments]        ${mensagem}
    Verificar se o texto está visível        ${mensagem}
    Verificar se elemento está visível       ${VER_COMPROVANTES_COMPROVANTES}
 
Então visualizo todos meus comprovantes nos últimos 3 dias
    [Arguments]        ${mensagem}
    Verificar se o texto está visível        ${mensagem}
    Verificar se elemento está visível       ${VER_COMPROVANTES_COMPROVANTES} 

Então vejo opções para compartilhar nas redes sociais
    Verificar se o texto está visível        Compartilhar comprovante
    Verificar se o texto está visível        Teams

Então visualizo um FAQ
    [Arguments]                       ${mensagem}
    Então devo visualizar a mensagem  ${mensagem}

Então visualizo um FAQ com swipe
    [Arguments]                       ${mensagem}
    Swipe Down
    Então devo visualizar a mensagem  ${mensagem}

Então visualizo um FAQ sem cartao melhor dia de compra
    Verificar se elemento está visível com tempo de espera      ${DUDA_TXT_FAQ_MELHOR_DIA_SEM_CART}     30s

Então visualizo um FAQ com cartao melhor dia de compra
    Verificar se elemento está visível com tempo de espera      ${DUDA_TXT_FAQ_MELHOR_DIA_COMPRAS}      30s

Então visualizo um FAQ sem cartao
    Sleep    6
    Verificar se elemento está visível    ${DUDA_TXT_FAQ_SEM_CARTAO}
    
Então visualizo a FAQ mastercard surpreenda
    Verificar se elemento está visível    ${DUDA_TXT_FAQ_MASTERCARD}

Então não visualizo mais o FAQ
    [Arguments]                           ${mensagem}
    Então não devo visualizar a mensagem  ${mensagem}

Então a Duda me direciona para o atendimento humano pelo WhatsApp
    Clicar no botao           ${DUDA_BTN_LOJA_VIRTUAL}
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_OK_CONTINUAR} 
    Verificar se elemento está visível       ${DUDA_TRANSBORDO_TXT_VIEW_SUCESSO} 

Então sou redirecionado para a tela
    [Arguments]                         ${tela}
    Validar acesso a tela               ${tela}

Então sou redirecionado para a tela cartoes
    [Arguments]                         ${tela}
    Sleep    1
    Clicar no botao    ${DUDA_BTN_MASTERCARD_SABER_MAIS}
    Validar acesso a tela               ${tela}

Então sou redirecionado para a tela como funciona mastercard
    [Arguments]                         ${tela}
    Sleep    10s
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_MASTERCARD_COMO_FUNCIONA}
    Validar acesso a tela               ${tela}

Então sou redirecionado para a tela limites do pix
    Verificar se elemento está visível    ${DUDA_TXT_MEUS_LIMITES_PIX}

Então devo visualizar o menu principal
    Validar se os botões do menu estão visiveis 

Então sou direcionado para a funcionalidade de Transbordo Humano com as opções: "Continuar atendimento" e "Agora não"
    Verificar se elemento está visível        ${DUDA_CARTOES_CONTINUAR_ATENDIMENTO}
    Verificar se elemento está visível        ${DUDA_CARTOES_BTN_AGORA_NAO} 

Então visualizo o menu anterior de cartões
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_VER_EXTRATO_CARTAO}              
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_LIMITE_CARTAO}                 
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_COMPRA_NAO_RECONHECIDA}          
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_BLOQUEAR_DESBOQUEAR}          
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_RASTREIO_ENTREGA}          
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_1}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL2}		 

Então sou direcionado para a tela do app "Cartão adiconal"
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}
 
Então visualizo a FAQ "${mensagem}"
    [Arguments]             ${mensagem}
    Validar mensagem        ${mensagem}

Então visualizo a FAQ LCI LCA
    Verificar se elemento está visível    ${DUDA_TXT_FAQ_LCI_LCA}
    
Então visualizo a mensagem da Duda "Qual é o código do débito automático"
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_CODIGO_DBT_AUTOMATICO}  

Então sou redirecionado para a Home de Cartões do app
    Verificar se elemento está visível	  ${DUDA_TEXT_VIEW_HOME_CARTOES}
    
Então visualizo a FAQ: "vi aqui e você não está poupando com o Poupa pra Mim."
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_FAQ}  
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_SABIA}

Então visualizo a FAQ: "Quer um jeito mais fácil para guardar dinheiro?
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_COMO_ASSIM}
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_A_CADA_COMPRA}
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_QUER_UM_JEITO}

Então sou direcionado para a tela de Termos de adesão para aderir ao Poupa pra Mim dentro do App
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_NOVO_POUPA_PRA_MIM} 
    Clicar no botao                       ${DUDA_BTN_PULA_ADESAO}
    Verificar se elemento está visível    ${DUDA_BTN_TERMO_ADESAO}

Então visualizo a FAQ: "Tem certeza de que quer cancelar o Poupa pra Mim?
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_CERTEZA_CANCELAR} 
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_SO_COM_POUPA_PRA_MIM}

Então visualizo a FAQ explicando em quais farmácias tenho desconto em compras presenciais
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_DESCONTO_PRESENCIAL}

Então sou direcionado para a tela de Cancelamento dentro do App
    Clicar no botao                       ${DUDA_TXT_HINT_LAYOUT}
    Swipe para baixo        
    Verificar se elemento está visível    ${DUDA_BTN_CONFIRMAR_CANCELAMENTO}

Então sou direcionado para a tela de Arredondar transações dentro do app
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_ARREDONDAMENTO} 
     
Então sou direcionado pra a tela de Ajustes do PPM dentro do App
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_AJUSTE} 

Então sou redirecionado para o YouTube, em um vídeo de "Como ativar o Poupa Pra Mim no meu_BMG" 
    Verificar se elemento está visível    ${VIDEO_YOUTUBE}

Então sou redirecionado para a funcionalidade Alterar dia do vencimento da Duda Logada
    Verificar se elemento está visível	  ${DUDA_FATURA_TXT_VIEW_CARTAO_ALTERAR_VENCIMENTO}

Então visualizo a FAQ: "Toda vez que você faz uma transação, arredondamos para o próximo valor cheio
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_QUER_UM_JEITO}
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_A_CADA_COMPRA}
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_COMO_ASSIM}

Então visualizo a FAQ
    [Arguments]    ${mensagem}
    Wait Until Page Contains        ${mensagem}    40s

Então visualizo a FAQ LGPD
    Sleep    3
    Verificar se elemento está visível com tempo de espera    ${DUDA_TEXTO_FAQ}     30s

Então sou direcionado pra a tela de Resgatar dinheiro dentro do App
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_RESGATE} 

Então visualizo os botões com a lista
    [Arguments]    ${lista}
    Validar lista  ${lista}
 
Então sou redirecionado para a tela do site "${site}"
    Então sou redirecionado para a url    ${site}

Então visualizo a mensagem da Duda "Cadastro em andamento do débito automático foi cancelado com sucesso"
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}

Então visualizo a mensagem da Duda "Você não possui cartões que possa cadastrar em débito automático"
    [Arguments]                           ${mensagem}
    Wait Until Page Contains              ${mensagem}    60s

Então vejo a mensagem de despedida da Duda
    [Arguments]              ${mensagem}
    Clicar no botao          ${DUDA_BTN_AGORA_NAO}
    Validar mensagem         ${mensagem}

Então sou redirecionado para a tela da funcionalidade Empréstimo consignado 
    Verificar se elemento está visível    ${DUDA_TXT_EMPRESTIMO_CONSIGNADO} 

Então visualizo a FAQ explicando sobre o Conta especialista
    Verificar se elemento está visível    ${DUDA_CONTA_ESPECIALISTA_FAQ}

Então finalizo minha conversa com a Duda
    [Arguments]         ${mensagem}
    Então visualizo a FAQ        ${mensagem}

Então finalizo minha conversa com a Duda conta especialista
    Verificar se elemento está visível com tempo de espera    ${DUDA_TXT_DESPEDIDA}     10s

Então visualizo a FAQ explicando sobre a LGPD 
    Verificar se elemento está visível    ${DUDA_CONTA_ESPECIALISTA_FAQ}

Então o boleto depósito deve ser gerado com sucesso
    Validar cod de barras
    Validar botão baixar boleto
    Validar botão copiar cod de barras
    
Então deve ser possível selecionar quatro opções de dias úteis
    Validar dias uteis para emissão do boleto

Então deve ser possível escolher outra data
    Validar escolher outra data 

Então deve ser possível cancelar
    Validar botão cancelar emissão de boleto deposito pela duda
    
Então visualizo que o Hint fechou
    Verificar se elemento está visível    ${DUDA_BTN_HINT} 

Então visualizo a FAQ explicando sobre as vantagens da Conta Digital BMG
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}

Então sou redirecionado para a tela de Digite a senha   
    Verificar se elemento está visível    ${LOGIN_INPUT_SENHA}

Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"        
    [Arguments]        ${mensagem}
    Validar mensagem com tempo de espera    ${mensagem}    90s

Então sou redirecionado para a funcionalidade de Loja Virtual
    Clicar no botao    ${DUDA_BTN_IR_LOJA_VIRTUAL}
    Sleep    1s
    Verificar se elemento está visível    ${DUDA_FUNCIONALIDADE_LOJA_VIRTUAL}

Então visualizo a faq com dicas de segurança
    Sleep    10s
    Verificar se elemento está visível    ${DUDA_LOGADA_FAQ_DICAS_SEGURANCA}

Então visualizo a FAQ explicando informações do cartão
    Então visualizo um FAQ      ${duda.cartoes.mensagem.informacoes_cartao_faq}

Então visualizo o Hint Cartões de crédito e débito
    Validar mensagem    ${duda.cartoes.mensagem.informacoes_cartao_hint}

Então sou redirecionado para o menu de cartões da Duda Logada
    Validar mensagem com tempo de espera    ${duda.cartoes.mensagem.mais_informacoes}    60s

Então sou redirecionado para a Home de cartões
    Verificar se elemento está visível    ${DUDA_CARTOES_LABEL_HOME_CARTOES}

Então sou redirecionado para a Home de Investimentos
    Verificar se elemento está visível    ${DUDA_TXT_VIEW_HOME_INVESTIMENTOS}	

Então visualizo a mensagem "Selecione o cartão que deseja colocar em débito automático:"
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}          
 
Então sou redirecionado para a funcionalidade de Cesta de serviços no app
    Verificar se elemento está visível      ${DUDA_TXT_VIEW_CESTA_SERVICOS} 
    Verificar se elemento está visível      ${DUDA_TXT_VIEW_CESTA_DIGITAL} 

Então sou redirecionado para a funcionalidade de Ajuda no app
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}    
    Verificar se elemento está visível    ${DUDA_TXT_VIEW_AJUDA_APP}

Então sou redirecionado a Transbordo Humano da Duda Logada
    [Arguments]        ${mensagem}
    Verificar se o texto está visível   ${mensagem}

Então sou redirecionado a Transbordo Humano da Duda Logada investimentos
    Verificar se elemento está visível    ${DUDA_TXT_WHATSAPP_TRANSBORDO}
    
Então consulto os comprovantes
    Verificar se elemento está visível    ${VER_COMPROVANTES_COMPROVANTES}    
Então sou redirecionado para a funcionalidade de Saque pelo App no app
    [Arguments]			 ${tela}
    Fechar Modal Saque pelo App
    Validar acesso a tela               ${tela}

Então sou redirecionado para a tela de Ativar Token pré funcionalidade Alterar senha do cartão no app
    Wait Until Page Contains    Digite a senha
    Inserir texto no elemento selecionado    ${duda.recuperar_senha.senha}

Então sou redirecionado para o vídeo no canal do Youtube da Corinthians TV de título "Não é não #RespeitaAsMinas"
	Verificar se elemento está visível    ${VIDEO_YOUTUBE_CORINTHIANS_TV}

Então sou redirecionado para a funcionalidade Falar com o BMG da Duda Logada
    Validar mensagem    ${duda.suporte_tecnico.mensagem.falar_bmg}

Então sou redirecionado para a funcionalidade Reclamações da Duda Logada
    Validar mensagem    ${duda.suporte_tecnico.mensagem.reclamacoes}

Então visualizo a FAQ dizendo o que fazer caso eu esteja com problemas no meu app
    Validar mensagem    ${duda.suporte_tecnico.mensagem.problemas_app}

Então sou redirecionado para a tela Compras por aproximação
    ${TELA_COMPRAS}    Run Keyword And Return Status   Wait Until Page Contains Element     ${DUDA_MODAL_COMPRAS_APROXIMACAO}  timeout=5
    ${MODAL_FAQ}       Run Keyword And Return Status   Wait Until Page Contains Element     ${DUDA_OK_ENTENDI}                 timeout=5
    IF                                    ${MODAL_FAQ}
    Clicar no botao                       ${DUDA_OK_ENTENDI}  
    Verificar se elemento está visível    ${DUDA_MODAL_COMPRAS_APROXIMACAO}
    ELSE IF                               ${TELA_COMPRAS}
    Verificar se elemento está visível    ${DUDA_MODAL_COMPRAS_APROXIMACAO} 
    END
Então visualizo o menu Ver opções da Duda Logada
    Verificar se elemento está visível    ${DUDA_TXT_CORINTHIANS_MENU)OPCOES}
 
Então visualizo a FAQ de portabilidade de crédito
    Verificar se elemento está visível    ${DUDA_FAQ_PORTABILIDADE_DE_CREDITO}

Então visualizo a FAQ de sistemas operacionais
    Verificar se elemento está visível    ${DUDA_FAQ_SISTEMA_OPERACIONAL}

Então visualizo a pesquisa de satisfação da Duda Logada
    Verificar se elemento está visível      ${DUDA_TXT_CORINTHIANS_AVALIAR}

Então visualizo uma mensagem de "Pagamento cancelado com sucesso."
    Verificar se o texto está visível    ${duda.pagar_conta.mensagem.pagamento_cancelado}

Então sou redirecionado para a funcionalidade de Leitor de código de barras no app
    Validar mensagem    ${duda.pagar_conta.mensagem.leitor_barras}

Então sou redirecionado para a Home de Invest do app
    Verificar se elemento está visível com tempo de espera    ${DUDA_TITULO_TELA_INVESTIMENTO}      30s

Então sou direcionado para a tela de Super Poup Bmg
    Verificar se elemento está visível    ${DUDA_TITULO_SUPER_POUP}
    
Então visualizo informações da conta como por exemplo saldo disponível, Poupa pra mim, investimentos, entre outros
   Verificar se elemento está visível		${DUDA_CONTA_DIGITAL_TEXT_INFORMACOES_CONTA}

Então visualizo uma mensagem informando meu saldo em conta corrente atual
    [Arguments]		                    ${mensagem}
    Então devo visualizar a mensagem		${mensagem} 

Então sou direcionado para a tela do Poupa pra Mim
    Verificar se elemento está visível    ${DUDA_TXT_EXTRATO_POUPA}

Então visualizo o documento de Saldo anual da conta corrente
    Verificar se elemento está visível    ${DUDA_DOC_SALDO_ANUAL}

Então sou redirecionado para a funcionalidade Pagar Conta da Duda Logada
    Verificar se elemento está visível      ${DUDA_BTN_LER_COD_BARRAS}

Então sou redirecionado para a funcionalidade Investimentos da Duda Logada
    [Arguments]		                    ${mensagem}
    Então devo visualizar a mensagem		${mensagem}

Então sou redirecionado para a funcionalidade Fatura do cartão da Duda Logada
    [Arguments]		                    ${mensagem}
    Sleep    5s
    Verificar se o texto está visível		${mensagem}

Então sou direcionado para a home de cartões dentro do app com cartão bloqueado
    Verificar se o texto está visível    ${duda.cartoes.mensagem.bloq_roubo}

Então visualizo todos meus comprovantes
    Wait Until Element Is Visible         ${VER_COMPROVANTES_BTN_ULTIMOS_15_DIAS}        ${TIMEOUT}
    Verificar se elemento está visível    ${VER_COMPROVANTES_TXT_COMPROVANTES}

Então recebo a FAQ de pesquisa de satisfação
    Wait Until Page Contains    Essa informação foi útil pra você?

Então abre uma modal com um calendário no qual posso clicar em qualquer dia para ser a data de vencimento pro meu Boleto
    [Arguments]    ${selecione_data}
    Verificar se elemento está visível    ${DUDA_BTN_ESCOLHA_OUTRA_DATA}
    Clicar no botao    ${DUDA_BTN_ESCOLHA_OUTRA_DATA}
    Verificar se o texto está visível  ${selecione_data}
     
Então sou direcionado para a tela de Atualização Cadastral dentro do app Bmg
    Input Text Into Current Element       ${pix.senha}
    Seguir para o token
    Inserir token SMS    4
    Verificar se elemento está visível    ${TOKEN_MSG_SUCESSO}
    Clicar no botao                       ${TOKEN_BTN_CONTINUAR_SUCESSO}
    Verificar se elemento está visível    ${DUDA_TXT_DADOS_PESSOAIS}

##### E
E clico em "Compartilhar"
    Clicar no botao   ${DUDA_BTN_COMPARTILHAR} 

E clico em "Saiba mais"
    Clicar no botao    ${DUDA_BTN_CANCELAR}

E seleciono a opção "Agora não"
    Recusar operação
 
E seleciono a opção "Consultar meu empréstimo"   
    Clicar no elemento     ${DUDA_TRANSBORDO_TXT_VIEW_CONSULTAR_EMPRESTIMO} 

E seleciono a opção "Solicitar função de crédito"
    Clicar no elemento      ${DUDA_TRANSBORDO_TXT_VIEW_SOLICITAR_FUNCAO_CREDITO} 
   
E seleciono a opção "Informações sobre serviços/produtos"
    Clicar no elemento      ${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_SOBRE_SEVICOS} 

E seleciono a opção "Mundo Bmg Loja virtual"
    Clicar no elemento      ${DUDA_TRANSBORDO_TXT_VIEW_MUNDOBMG_LOJA}   
E seleciono para prosseguir com a operação
    Clicar no botao         ${DUDA_BTN_LOJA_VIRTUAL}

E seleciono a opção "Meu cartão não chegou"
    Clicar no elemento           ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_MEU_CARTAO_NAO_CHEGOU}

E seleciono a opção "Solicitar 2 via de fatura"
    Clicar no elemento               ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_2_VIA_FATURA} 

E seleciono a opção "Aumentar limite de crédito"
    Clicar no elemento               ${DUDA_TRANSBORDO_TXT_VIEW_AUMENTAR_LIMITE_CREDITO}
 
E seleciono a opção "Outro motivo"
    Clicar no elemento     ${DUDA_TRANSBORDO_OUTRO_MOTIVO}    

E seleciono a opção "Empréstimo consignado"
    Clicar no elemento     ${DUDA_TRANSBORDO_TXT_VIEW_EMPRESTIMO_CONSIGNADO}

E seleciono a opção "Solicitar novo empréstimo"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_NOVO_EMPRESTIMO}

E seleciono a opção "Perdi meu cartão"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_PERDI_MEU_CARTAO}

E seleciono a opção "Contestar compra"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_CONTESTAR_COMPRA}

E seleciono a opção "Valor diferente do contratado"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_VALOR_DIFERENTE}

E seleciono a opção "Não reconheço um empréstimo"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_NAO_RECONHECO}

E seleciono a opção "Cartão de crédito"
    Clicar no elemento           ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_CARTAO_CREDITO}  

E seleciono a opção "Renegociação"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_RENEGOCIACAO} 

E seleciono a opção "Opções de investimento do Bmg"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_INVESTIMENTO_BMG}

E seleciono a opção "Cartão adicional não chegou"
    Clicar no elemento        ${DUDA_CARTOES_TXT_VIEW_CARTAO_ADICIONAL_NAO_CHEGOU}

E seleciono a opção "Serviços básicos da conta"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_SERV_BASICOS_CONTA}

E seleciono a opção "Meu plano"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_MEU_PLANO} 

E seleciono a opção "Boleto depósito"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_BOLETO_DEPOSITO}

E seleciono a opção "Poupa pra mim"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_POUPA_PRA_MIM}         

E seleciono a opção "Cashback"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_CASHBACK}          

E seleciono a opção "Cancelar conta"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_CANCELAR_CONTA}

E seleciono a opção "Falar com atendente"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_FALAR_COM_ATENDENTE}

E visualizo as opções "Falar com atendente", "Menu de cartões", "Menu inicial" e "Finalizar"
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_FALAR_COM_ATENDENTE}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_CARTOES}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_FINALIZAR}

E visualizo as opções "Voltar ao menu principal" e "Finalizar"
    Verificar se elemento está visível      ${DUDA_INVESTIR_TXT_VIEW_VOLTAR_AO_MENU_PRINCIPAL}
    Verificar se elemento está visível      ${DUDA_INVESTIR_TXT_VIEW_FINALIZAR}
 
E clico no botão
    [Arguments]                 ${botão}
    Wait Until Page Contains    text=${botão}
    Click Text                  text=${botão}
 
E visualizo as opções "Menu de cartões", "Menu Principal" e "Finalizar"
    Verificar se elemento está visível	    ${DUDA_CARTOES_TXT_VIEW_MENU_CARTOES}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_PRINCIPAL}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_FINALIZAR}
 
E visualizo as opções "Ir para a home de cartões", Menu de cartões", "Menu principal" e "Finalizar"
    Verificar se elemento está visível	    ${DUDA_CARTOES_TXT_VIEW_IR_PARA_CARTOES}    
    Verificar se elemento está visível	    ${DUDA_CARTOES_TXT_VIEW_MENU_CARTOES}
    Verificar se elemento está visível	    ${DUDA_CARTOES_TXT_VIEW_MENU_PRINCIPAL}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_FINALIZAR}
 
E clico em qualquer empresa
    Clicar no botao    ${DUDA_BTN_1_EMPRESA}
E seleciono a opção "Preciso de orientações para investir"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_ORIENTACOES_INVESTIR}

E seleciono a opção de "Agora não"
    [Arguments]              ${botão}
    Quando clico no botão    ${botão}

E seleciono a opção de "Informações sobre meu investimento"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_INVESTIMENTO}

E seleciono a opção de "Não consigo sacar investimento"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_SACAR}

E seleciono a opção de "Como sacar um investimento"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_COMO_SACAR}

E clico em "Ver limite do cartão"
    Clicar no elemento       ${DUDA_FATURA_TXT_VIEW_VER_LIMITE_CARTAO}

E visualizo as opções "Mais informações" e "Sair"
    Verificar se elemento está visível    ${DUDA_BTN_SAIR}
    Verificar se elemento está visível    ${DUDA_BTN_MAIS_INF}

E visualizo as opções "Ativar Poupa pra Mim", "Saber mais" e "Sair"
    Verificar se elemento está visível    ${DUDA_BTN_ATIVAR_POUPA_PRA_MIM}  
    Verificar se elemento está visível    ${DUDA_BTN_SABER_MAIS}
    Swipe para validar elemento    90    89   5    89     3000    ${DUDA_BTN_POUPA_SAIR}

E clico em "Ativar Poupa pra Mim”
    Clicar no botao    ${DUDA_BTN_ATIVAR_POUPA_PRA_MIM}

E visualizo as opções "Mais informações", "Pausar Poupa pra mim", "Resgatar benefício", "Cancelar Poupa pra mim" e "Sair"
    Swipe para baixo
    Verificar se elemento está visível    ${DUDA_BTN_MAIS_INF}
    Verificar se elemento está visível    ${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}
    Verificar se elemento está visível    ${DUDA_BTN_CANCELAR_POUPA_PRA_MIM}
    Swipe para baixo
    Verificar se elemento está visível    ${DUDA_BTN_SAIR}

E clico na opção "Cancelar Poupa pra mim"
    Swipe para encontrar elemento    90    98    10    98     3000    ${DUDA_BTN_POUPAPRAMIM_CANCELAR}
    Sleep                            5
    Swipe para baixo
E seleciono a opção de "Dúvidas no Cadastro"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_DUVIDAS_CADASTRO}

E seleciono a opção de "Não consigo investir"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_INVESTIR}

E clico em "Alterar dia do vencimento"
    Wait Until Element Is Visible             ${DUDA_FATURA_TXT_VIEW_VER_FATURA}  
    Clicar no elemento                        ${DUDA_FATURA_TXT_VIEW_ALTERAR_DIA_VENCIMENTO}

E clico em "Saber mais"
    Clicar no botao    ${DUDA_BTN_SABER_MAIS}

E clico na opção "Pausar Poupa pra mim"
    Clicar no botao    ${DUDA_BTN_POUPA_PRA_MIM_PAUSAR}

E clico na opção "Resgatar benefícios"
    Swipe para encontrar elemento    90    98    10    98     3000    ${DUDA_BTN_BENEFICIO_RESGATAR}

E seleciono a opção "Ver sobre benefícios"
    Clicar no elemento       ${DUDA_CARTOES_TXT_VIEW_VER_SOBRE_BENEFICIOS}

E seleciono a opção "Atendimento por WhatsApp"
    Clicar no elemento                        ${DUDA_TRANSBORDO_TXT_VIEW_ATENDIMENTO_WHATSAPP}

E visualizo o menu inicial da Duda Logada
    Verificar se elemento está visível        ${DUDA_LOGADA_MENU_INICIAL}

E clico na opção "${opcao}" com swipe lateral
    ${opcao}              Set Variable        xpath=//android.widget.Button[@content-desc="${opcao}"]
    Swipe para encontrar elemento   90    96    10    96    3000    ${opcao}

E clico na opção cartoes de limite cartoes
    Swipe para encontrar elemento    30    96    90    96    1000    ${DUDA_BTN_CARTOES_LIMITES_CARTOES}


E visualizo o menu final da Duda Logada
    Verificar se elemento está visível        ${DUDA_LOGADA_MENU_FINAL}

E devo visualizar o botão "Falar com a Duda" 
    Verificar se elemento está visível        ${ONBOARDING_BTN_OK_ESTOU_PRONTO}

E seleciono a opção "Exclusivo para Investimento"
    Swipe para encontrar elemento    90    98    10    98     3000    ${DUDA_TRANSBORDO_BTN_EXCLUSIVO_INVESTIMENTOS}

E seleciono a opção "Falar com especialista"
    Clicar no elemento						  ${DUDA_TRANSBORDO_BTN_FALAR_ESPECIALISTA}

E clico em "Energia elétrica e gás"
    Swipe para encontrar elemento    90    98    10    98     3000    ${DUDA_BTN_ENERGIA_GAS}

E clico em "Órgãos governamentais"
    Swipe para encontrar elemento    90    98    10    98     3000    ${DUDA_BTN_ORGAOS_GOVERNAMENTAIS}

E clico em "${opcao}" de cartao consignado
    Clicar no botão de cartao consignado    ${opcao}

E escolhe uma data de vencimento
    Clicar no botao    ${DUDA_BTN_DIA_UTIL4}

E escolhe uma data copiando o código de barras
    Clicar no botao    ${DUDA_BTN_DIA_UTIL4}
    Copiar código de barras

E seleciona a opção site da Caixa
    Acessar o site da Caixa

E seleciona a opção “Auxilio Brasil”
     Acessar auxilio Brasil

E seleciona a opção "Saiba mais"
    Acessar o saiba mais auxilio

E visualizo novamente a FAQ que informa sobre o Empréstimo Consignado BMG e suas vantagens
    [Arguments]         ${mensagem}
    Verificar se o texto está visível    ${mensagem}

E clico no hint ao lado da FAQ
   Clicar no botao				${DUDA_BTN_HINT}

E clico no "X" no canto superior direito
    Clicar no botao    ${ONBOARDING_BTN_FECHAR_PQ_INF_DADOS}

E clico em "Avaliar informação"
    Clicar no botao    ${DUDA_BTN_AVALIAR_INFORMACAO}

E clico em "Entendi"
    Clicar no botao    ${DUDA_PIX_BTN_ENTENDI}

E clico em "Solicitar Bmg Card"
    Clicar no botao    ${DUDA_BTN_SOLICITAR_BMG_CARD}

E clico em "Perguntas frequentes"
    Swipe para encontrar elemento    10    87    90    87    500    ${DUDA_BTN_PERGUNTAS_FREQUENTES}

E clico em "Mais sobre Bmg Card"
    Swipe para encontrar elemento    10    87    90    87    500    ${DUDA_BTN_MAIS_SOBRE_BMG_CARD}

E clico em "Saiba mais" com swipe
    Swipe para encontrar elemento    10    87    90    87    500    ${DUDA_BTN_SAIBA_MAIS}

E clico em "Conhecer cartão consignado"
    Swipe para encontrar elemento    10    87    90    87    500    ${DUDA_BTN_CONHECER_CARTAO_CONSIG}

E clico em "Contratar Empréstimo consignado"
    Clicar no botao    ${DUDA_BTN_CONTRATAR_EMPRESTIMO_CONSIGNADO}

E clico em "Portabilidade de crédito"
    Clicar no botao    ${DUDA_BTN_PORTABILIDADE_DE_CREDITO}

E clico em "Baixar app Meu INSS"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_BAIXAR_APP_INSS}

E clico em "Simular empréstimo"
    Swipe para encontrar elemento    10    87    90    87    500    ${DUDA_BTN_SIMULAR_EMPRESTIMO}

E clico em "Menu anterior"
    Swipe para encontrar elemento    80    98    20    98    1000    ${DUDA_BTN_MENU_ANTERIOR}

E clico em "Saiba mais" de empréstimos
    Swipe para encontrar elemento    90    87    10    87     1000    ${DUDA_BTN_EMPRESTIMO_SAIBA_MAIS}

E clico em "Portabilidade de salário"
    Swipe para encontrar elemento    10    90    90    90     3000    ${DUDA_BTN_PORTABILIDADE_DE_SALARIO}

E clico em "Portabilidade do Pix"
    Swipe para encontrar elemento    10    90    90    90     3000    ${DUDA_BTN_PORTABILIDADE_DO_PIX}
    
E botões que direcionam para a Google Pay e Apple Store
    Verificar se elemento está visível    ${DUDA_BTN_GOOGLE_PLAY}
    #Verificar se elemento está visível    ${DUDA_BTN_APPLE_STORE}
    

E seleciona a opção “Auxilio Emergencial”
    Acessar o Auxilio Emergencial

E selecionar a opção site da Caixa Auxilio Brasil
    Acessar site o site da Caixa Auxilio Brasil 

E clico em "Alterar senha do cartão"
    Clicar no botao            ${DUDA_CARTOES_TXT_VIEW_ALTERAR_SENHA_CARTAO} 

E clico em um dos meus cartões		
    Clicar no botao            ${DUDA_CARTOES_CARTAO_CREDITO}  

E clico em "Alterar senha agora"
    Clicar no botao            ${DUDA_CARTOES_ALTERAR_SENHA_AGORA}

E clico em "Alterar mais tarde"
    Clicar no botao            ${DUDA_CARTOES_ALTERAR_SENHA_DEPOIS}
  
E visualizo o botão "Falar com a Duda" 
    Verificar se elemento está visível       ${DUDA_CARTOES_FALAR_DUDA}

E visualizo as opções "Menu inicial" e "Finalizar"
    [Arguments]    ${botao1}    ${botao2}
    Wait Until Page Contains    ${botao1}
    Wait Until Page Contains    ${botao2}

E clico em "Cancelar conta"
   Clicar no botao			    ${DUDA_ENCERRAMENTO_CONTA_BTN_CANCELAR_CONTA}

E clico em "${opcao}" de tarifas
    Clicar na opcao de tarifa     ${opcao}

E clico em "${opcao}" de pix
    Clicar na opcao de pix        ${opcao}

E clico em Ver minha cesta de serviços de tarifas
    Clicar no botao                ${DUDA_BTN_CESTA_DE_SERVIÇO}    
     
E clico em "Buscar caixa eletrônico"
  Clicar no botao 				  ${DUDA_SAQUE_BTN_BUSCAR_CAIXA_ELETRONICO}

E clico em "Solicitar saque pelo app"
  Clicar no botao				  ${DUDA_SAQUE_BTN_SOLICITAR_CARTAO_APP}

E clico no cartão para recuperar senha
    Clicar no botao    ${RECUPERAR_CARTAO_EXIBIDO}

E clico em "Falar com o BMG"
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_PIX_FALAR_BMG}

E clico em "Reclamações"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_PIX_RECLAMACOES}

E clico em "Falar com atendente"
    Clicar no botao com sleep    ${DUDA_SUPORTE_FALAR_ATENDENTE}    2s

E visualizo os botões "Configurar biometria", "Voltar ao menu principal" e "Finalizar"
   Verificar se elemento está visível      ${DUDA_INVESTIR_TXT_VIEW_VOLTAR_AO_MENU_PRINCIPAL}
   Verificar se elemento está visível      ${DUDA_INVESTIR_TXT_VIEW_FINALIZAR}
   Verificar se elemento está visível      ${DUDA_BIOMETRIA_BTN_CONFIGURAR_BIOMETRIA}

E clico em "Buscar agência ou loja"
    Clicar no botao com sleep    ${DUDA_SUPORTE_BUSCAR_AGENCIA}    2s

E clico em "Ver opções"
    Verificar se elemento está visível    ${DUDA_BTN_VER_OPCOES}
    Sleep    1
    Clicar no botao    ${DUDA_BTN_VER_OPCOES}

E seleciono a opcao "Saber mais"
   Swipe para encontrar elemento     90    90    10      40     100 	    ${DUDA_MAQUININHA_BMG_GRANITO_BTN_SABER_MAIS}	 

E clico em "Atendimento via WhatsApp"
    Swipe para baixo 		
    Clicar no botao    ${DUDA_MAQUININHA_BMG_GRANITO_BTN_ATENDIMENTO_WHATSAPP}

E visualizo os botões "Alterar dados cadastrais", "Voltar ao menu inicial" e "Finalizar"
    Verificar se elemento está visível    ${DUDA_BTN_ALTERAR_DADOS} 
    Verificar se elemento está visível    ${DUDA_BTN_VOLTAR_MENU} 
    Verificar se elemento está visível    ${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}  

E visualizo os botões "Ver meu extrato", "Voltar ao menu principal" e "Finalizar"
    Verificar se elemento está visível    ${DUDA_BTN_VER_MEU_EXTRATO}
    Verificar se elemento está visível    ${DUDA_BTN_VOLTAR_AO_MENU_PRINCIPAL}
    Verificar se elemento está visível    ${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}

E clico em "Avaliar atendimento"
    Verificar se elemento está visível    ${DUDA_BTN_AVALIAR_ATENDIMENTO}
    Sleep    1
    Clicar no botao    ${DUDA_BTN_AVALIAR_ATENDIMENTO}

E visualizo a lista de opções
    [Arguments]                        @{opcoes}
    Validar lista de opções            @{opcoes}

E clico em "Falar no WhatsApp"
    Clicar no botao com sleep    ${DUDA_BTN_FALAR_WHATSAPP}    2s

Então visualizo a lista de opções
    [Arguments]                        @{opcoes}
    Validar lista de opções            @{opcoes}

E visualizo a lista de valores possíveis
    [Arguments]    ${lista}
    Validar lista de valores possíveis  ${lista}

E visualizo a lista de opções do Pix
    [Arguments]                        @{opcoes}
    Validar lista de opções            @{opcoes}
    Swipe para baixo
    Verificar se elemento está visível    ${DUDA_BTN_PIX_SAQUE_PIX_TROCO}    
    Verificar se elemento está visível    ${DUDA_PIX_BTN_CANCELAR_AGENDAMENTO}
    Verificar se elemento está visível    ${DUDA_BTN_PRECISO_AJUDA}

E seleciono a opção "Ver minha conta"
    Swipe para baixo
    Clicar no botao    ${DUDA_CONTA_DIGITAL_BTN_VER_MINHA_CONTA}

E sou direcionado para o fluxo de Resumo da Conta dentro da Duda
    Verificar se elemento está visível    ${DUDA_CONTA_GITIAL_TXT_VEJA_RESUMO}

E seleciono o meu cartão
    Clicar no botao            ${DUDA_CARTOES_CARTAO_CREDITO}

E seleciono a opção "Atualizar meu endereço"
    [Arguments]               ${botao}
    Clicar no elemento        ${DUDA_CARTOES_CONTINUAR_ATENDIMENTO}
    Quando clico no botão     ${botao}

E clico na opção "Ver meu extrato PPM"
    Clicar no elemento    ${DUDA_BTN_VER_MEU_EXTRATO}

E sigo para "Ver extrato"
    Clicar no elemento    ${DUDA_BTN_TODOS_LANCAMENTOS}
    Clicar no elemento    ${DUDA_BTN_ULTIMOS_7_DIAS}
    Clicar no elemento    ${DUDA_BTN_VER_EXTRATO}

E visualizo o botão "Baixar"
    Verificar se elemento está visível    ${DUDA_BTN_BAIXAR_SALDO_ANUAL}

E clico no botão "Baixar"
    Clicar no elemento    ${DUDA_BTN_BAIXAR_SALDO_ANUAL}

E clico em Cancelamentos
    Clicar no elemento    ${DUDA_BTN_OPCAO_CANCELAMENTOS}

E clico em "Acessar site do Banco Central"
    Clicar no botao    ${DUDA_BTN_ACESSAR_SITE_BANCO}

E clico em "Encontrar Banco 24Horas"
  Clicar no botao 				  ${DUDA_SAQUE_BTN_ENCONTRAR_CAIXA_24_HORAS}

E clico na opção "Ver extrato"
    Verificar se elemento está visível    ${DUDA_TEXT_VIEW_VER_EXTRATO}
    Sleep    1s
    Clicar no elemento            ${DUDA_TEXT_VIEW_VER_EXTRATO}

E visualizo as opções "Conta Corrente", "Cartões", "Investimentos", "Cashback" e "Poupa pra Mim"
    Verificar se elemento está visível    ${DUDA_BTN_CONTA_CORRENTE}
    Verificar se elemento está visível    ${DUDA_BTN_CARTOES}
    Verificar se elemento está visível    ${DUDA_BTN_INVESTIMENTOS}
    Swipe para validar elemento           90    98    10    98     3000    ${DUDA_BTN_CASHBACK}

E visualizo os botões com a lista
    [Arguments]    ${lista}
    Validar lista  ${lista}
 
E visualizo as informações dos cartões
    [Arguments]      ${tipo_cartao}      ${final_cartao}
    Verificar se o texto está visível        ${tipo_cartao}
    Verificar se o texto está visível        ${final_cartao} 

E posso selecionar algum para continuar o fluxo
    Clicar no elemento                      @{MENU_INICIAL_CARTAO_MULTI}

E visualizo as informações de "Conta", "Cartões", e "Investimentos"
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_CONTA}
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_CARTÕES}   
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_INVESTIMENTOS}

E visualizo as opções "Quero investir", "Falar com especialista" e "Super Poup Bmg
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_QUERO_INVESTIR}
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_ESPECIALISTA}
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_SUPER_POUP}

E clico em "Buscar contratos"
    Clicar no botao    ${DUDA_BTN_BUSCAR_CONTRATOS}

E clico em "Quero saber mais"
    Clicar no botao    ${DUDA_BTN_QUERO_SABER_MAIS}
E clico em "${opcao}" de emprestimos
   Clicar na opcao de emprestimo     ${opcao}

E clico em "Encontrar loja help!" com swipe
    Swipe para encontrar elemento    90    87    10    87     1000    ${DUDA_BTN_ENCONTRAR_LOJA_HELP}

E clico em "Buscar uma loja help!"
    Clicar no botao    ${DUDA_BTN_BUSCAR_LOJA_HELP}

E seleciono uma data no calendário
   [Arguments]                 ${data}
   Selecionar data             ${data}
   Clicar no botao 	           ${VER_COMPROVANTES_BTN_OK_CALENDARIO}

E seleciono a opção "Limites da conta"
    Sleep    5
    Verificar se elemento está visível    ${DUDA_BTN_OUTROS_LIMITES}
    Clicar no botao    ${DUDA_BTN_OUTROS_LIMITES}
    Sleep    3
    Verificar se elemento está visível    ${DUDA_BTN_LIMITES_DA_CONTA}
    Clicar no botao    ${DUDA_BTN_LIMITES_DA_CONTA}

E seleciono a opção "Ver minha cesta de serviços" 
    Clicar no botao    ${DUDA_BTN_VER_CESTA_SERVICOS}

E seleciono a opção "${texto}" por texto
    Swipe para validar o texto na tela    90    88    10    88     1000    ${texto}
    Click Text    ${texto}

E seleciono a opção "Limites do PIX"
    Swipe para encontrar elemento   90    96    10    96    3000    ${DUDA_BTN_LIMITES_PIX}

E seleciono a opção "Depósito na conta"
    Swipe para encontrar elemento   90    96    10    96    3000    ${DUDA_BTN_DEPOSITO_CONTA}

E seleciono a opção "R$200,00"
    Clicar no botao    ${DUDA_BTN_200_REAIS}

E clico na opção "Gerar boleto depósito"    
    Clicar no botao    ${MINHA_CONTA_BTN_GERAR_BOLETO_DEPOSITO}

E clico na opção "Rastreio de entrega"
    Clicar no botao    ${MINHA_CONTA_BTN_RASTREIO_ENTREGA}
 
E visualizo as opções "Falar com atendente", "Menu inicial" e "Finalizar"
    Verificar se o texto está visível    ${duda.dados_pessoais.mensagem.menu_opcao_atendente} 
    Verificar se o texto está visível    ${duda.dados_pessoais.mensagem.menu_opcao_menu_inicial}
    Verificar se o texto está visível    ${duda.dados_pessoais.mensagem.menu_opcao_finalizar}

E clico no botão "Ir para Pix"
    Clicar no elemento    ${DUDA_BTN_IR_PARA_PIX}
    