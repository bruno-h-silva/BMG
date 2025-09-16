*** Settings ***
Resource    ../resources/base.robot
 
*** Keywords ***
##### DADO
Dado que realizei uma pesquisa na duda
    [Arguments]         ${cpf}      ${senha}    ${pesquisar}
    #Fechar permissoes app
    Logar no app        ${cpf}      ${senha}       
    Acessar duda
    Sleep               time_=25 seconds
    Digitar na Duda     ${pesquisar}
    Swipe para baixo

Dado que realizei uma pesquisa na duda com token ativo
    [Arguments]         ${cpf}      ${senha}    ${pesquisar}
    #Fechar permissoes app
    Logar no app validando Token SMS    ${cpf}    ${senha}      
    Acessar duda
    Sleep               time_=25 seconds
    Digitar na Duda     ${pesquisar}
    Swipe para baixo

Dado que realizei uma pesquisa na duda sem swipe
    [Arguments]         ${cpf}      ${senha}    ${pesquisar}
    Logar no app        ${cpf}      ${senha}       
    Acessar duda
    Sleep               time_=25 seconds
    Digitar na Duda     ${pesquisar}

##### QUANDO

Quando clico em "${opcao}"
    Quando clico na opção "${opcao}" da lista

Quando seleciono a opção “Solicitar cartão de crédito”
    Swipe para encontrar elemento    50    70    50    20    500    ${DUDA_BTN_SOLICITAR_CARTAO_CREDITO}

Quando clico no botão
    [Arguments]                 ${opcao}
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para baixo
    Swipe para encontrar elemento    50    70    50    20    500    ${opcao} 
    Clicar no botao                           ${opcao}
 
Quando clico em cartao de credito
    Swipe para baixo
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_CARTAO_DE_CREDITO}

Quando clico no emprestimo consignado
    Swipe para baixo
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_EMPRESTIMO_CONSIGNADO}

Quando clico em informações e serviço
    Swipe para baixo
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_INFORMACOE_E_SERVICO}

Quando clico em investimento
    Swipe para baixo
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_INVESTIMENTO}   

Quando clico na opção "finalizar"
    Clicar na opcao finalizar

Quando clico no botão "Outros investimentos"
    Clicar na opcao Outros investimentos

Quando clico no botão "voltar ao menu principal"
    Clicar na opcao voltar ao menu principal

Quando faço um swipe para clicar o elemento
    [Arguments]    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}
    Swipe para encontrar elemento    ${start_x}    ${start_y}    ${end_x}    ${end_y}   ${duration}     ${elemento}

Quando clico no botão "Empréstimo Consignado"
    clicar no botao    ${DUDA_BTN_EMPRESTIMO_CONSIGNADO}
 
QUANDO clico em "${opcao}" de debito automatico
    Clicar na opcao da lista    ${opcao}

QUANDO clico em "${opcao}" de cartao consignado
    Clicar na opcao de cartao consignado    ${opcao}

QUANDO clico em "${opcao}" de transbordo
    Clicar na opcao da lista     ${opcao}

Quando clico na opção "Ver investimentos"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_VER_MEUS_INVESTIMENTOS}

Então visualizo a mensagem "Selecione o cartão que deseja colocar em débito automático:"
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}          
 
Quando clico na opção "Mais informações"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_MAIS_INF}

Quando clico na opção "Pausar Poupa pra mim"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}

Quando clico na opção "Cancelar Poupa pra mim"
    Clicar no botao    ${DUDA_OPCAO_CANCELAR_POUPA_PRA_MIM}

Quando seleciono a opção do menu Pedir cartão adicional
    Pedir cartão adicional

Quando clico na opção "Resgatar benefício"
    Clicar no botao    ${DUDA_OPCAO_RESGATAR_BENEFICIO}
    
Quando clico no botão "Falar com atendente"
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_QUERO_FALAR_ATENDENTE}

Quando o cliente seleciona Auxilio Brasil
    Acessar auxilio Brasil

Quando o cliente seleciona Auxilio Emergencial
    Clicar no botao    ${DUDA_TXT_AUXILIO_EMERGENCIAL}

Quando o cliente seleciona um valor para o deposito
    Clicar no botao    ${DUDA_BTN_VALOR}  

Quando clico na opção "Compra não reconhecida"
    Clicar no botao    ${DUDA_BTN_COMPRA_NAO_RECONHECIDA}

Quando clico em app apresentando erro
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_APP_APRESENTANDO_ERROS}

Quando em duda nao entendeu
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_DUDA_NAO_ENTENDEU}

Quando clico em falar com atendente
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_FALAR_COM_ATENDENTE}

Quando clico em falar com BMG
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_FALAR_COM_BMG} 

Quando clico em quero falar com alguem
    Clicar no botao   ${DUDA_TRANSBORDO_BTN_QUERO_FALAR_COM_ALGUEM}  

Quando clico em pedir cartao adicional
    Clicar no botao    ${DUDA_TRANSBORDO_BTN_PEDIR_CARTAO_ADICIONAL}

Quando clico no botão "Finalizar"
    Clicar no botao    ${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}

Quando clico no botão "Voltar ao menu inicial"
    Clicar no botao   ${DUDA_BTN_VOLTAR_MENU}

Quando clico na opção "Alterar dados cadastrais"
    Clicar no botao     ${DUDA_BTN_ALTERAR_DADOS_CADASTRAIS}

Quando clico em saber mais sobre portabilidade
    Clicar no botao    ${DUDA_BTN_SABER_MAIS_SOBRE_PORTABILIDADE}

Quando clico em saber mais sobre seguranca
    clicar no botao    ${DUDA_BTN_SABER_MAIS_SOBRE_SEGURANCA}

Quando clico em ver meus invetimentos
    clicar no botao    ${DUDA_BTN_VER_MEUS_INVESTIMENTOS}  

Quando clico em "${opcao}" Cartão do Futebol Feminino
    Clicar na opcao da lista de cartão feminino   ${opcao}

Quando clico em buscar por agencia ou loja 
    clicar no botao    ${DUDA_BTN_BUSCAR_POR_AGENCIA_LOJA}

Quando clico em quero configurar  
    clicar no botao    ${DUDA_BTN_QUERO_CONFIGURAR} 

Quando clico em finalizar
    Clicar na opcao finalizar

Quando clico em configurar biometria
    Clicar no botao    ${DUDA_BTN_CONFIGURAR_BIOMETRIA} 

Quando clico em voltar ao menu principal
    Clicar no botao   ${DUDA_INVESTIR_TXT_VIEW_VOLTAR_AO_MENU_PRINCIPAL}

Quando clico no hint
    Clicar no botao    ${DUDA_BTN_HINT} 

Quando clico "Ir para área de cartões"
    Clicar no botao    ${DUDA_CARTOES_IR_PARA_CARTOES}

Quando clico "Mais informações sobre meus cartões"
    Clicar no botao    ${DUDA_CARTOES_MAIS_INFORMACOES}

Quando seleciono a opção "Ver minha conta"
    Swipe para baixo
    Clicar no botao	${DUDA_CONTA_DIGITAL_BTN_VER_MINHA_CONTA}

Quando clico em agora nao
    Clicar no botao    ${DUDA_BTN_AGORA_NAO} 

Quando acesso o Conta Especialista
    Clicar no botao        ${DUDA_BTN_ACESSAR_CONTA_ESPECIALISTA}

Quando clico em "Conta Digital"
    Clicar no botao    ${DUDA_CONTA_POUPANCA_CONTADIGITAL}

Quando clico em "Veja o Regulamento"
    Clicar no botao    ${DUDA_BTN_VEJA_O_REGULAMENTO}

Quando clico em "Conhecer cartões BMG"
    Clicar no botao    ${DUDA_BTN_CONHECER_CARTOES_FARMACIA}

Quando clico em quero cancelar mesmo assim
    Clicar no botao    ${DUDA_ENCERRAMENTO__CONTA_BTN_QUERO_CANCELAR_MSM_ASSIM}

Quando clico em pagar fatura
    Swipe para baixo
    Clicar no botao    ${DUDA_FATURA_BTN_PAGAR_FATURA} 

Quando clico em liberacao limite credito
    Swipe para baixo
    Clicar no botao    ${DUDA_FATURA_BTN_LIBERACAO_LIMITE_CREDITO}

Quando clico em ver meus cartoes
    Swipe para baixo
    Clicar no botao    ${DUDA_FATURA_BTN_VER_MEUS_CARTOES}      

Quando clico em antecipar pagamento da fatura    
    Swipe para baixo
    Clicar no botao    ${DUDA_FATURA_BTN_ANTECIPAR_PAGAMENTO_CARTAO}

Quando clico em alterar dia vencimento  
    Swipe para baixo
    Clicar no botao                           ${DUDA_FATURA_BTN_ALTERAR_DIA_VENCIMENTO} 
    Wait Until Element Is Visible             ${DUDA_FATURA_TXT_VIEW_VER_FATURA}  
    Clicar no elemento                        ${DUDA_FATURA_TXT_VIEW_ALTERAR_DIA_VENCIMENTO}

Quando clico em tabelas imposto de renda
    clicar no botao    ${DUDA_IMPOSTODERENDA_BTN_TABELA}

Quando clico na opção "${opcao}" da lista
    ${opcao}              Set Variable        xpath=(//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"])
    Swipe para encontrar elemento    50    70    50    20    500    ${opcao}

Quando clico em minha conta
    Swipe para baixo
    Clicar no botao    ${DUDA_IMPOSTODERENDA_BTN_MINHA_CONTA}     

Quando clico em falar com consultor  
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_FALAR_COM_CONSULTOR}   
      
Quando clico em quero saber mais
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_QUERO_SABER_MAIS}

Quando clico em ir para loja virtual   
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_IR_PARA_LOJA}  

Quando clico em saiba mais 
    E clico em "Saiba mais" 

Quando clico em Saber mais
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_NAME_SABER_MAIS}

Quando clico no botão Últimos 15 dias
    Clicar no botao    ${DUDA_BTN_ULTIMOS_15_DIAS}

Quando clico no botão Últimos 30 dias
    Clicar no botao    ${DUDA_BTN_ULTIMOS_30_DIAS}

Quando clico no botão Outra data
    Swipe para encontrar elemento    80    95    20    95    500    ${DUDA_BTN_OUTRA_DATA}

Quando clico no botão Cancelar
    Swipe para encontrar elemento    80    95    20    95    500    ${DUDA_BTN_CANCELAR_COMPROVANTES}

Quando clico em buscar loja help  
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_LOJAS_HELP}     

Quando clico em conhecer emprestimos
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_CONHECER_EMPRESTIMOS}   

Quando clico na opção "Ir pro site" 
    [Arguments]                                                          ${texto}
    Swipe para validar o texto na tela  90    88    10    88     1000    ${texto}
    Click Text                                                           ${texto}

Quando clico em como funciona 
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_COMO_FUNCIONA} 

Quando clico em quero participar    
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_QUERO_PARTICIPAR}

Quando clico em conhecer parceiros   
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_CONHECER_PARCEIROS}   

Quando clico em cadastrar meus boletos   
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_CADASTRAR_MEUS_BOLETOS}   

Quando clico em avaliar informacao 
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_AVALIAR_INFORMACAO}

Quando clico em “Site CAIXA"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_SITE_CAIXA} 

Quando clico em "Ler o código de barras"
    Clicar no botao    ${DUDA_BTN_LER_CODIGO_BARRAS} 

Quando clico em "Cancelar”
    Clicar no botao    ${DUDA_BTN_CANCELAR_PAGAR}

Quando clico em atendimento por WhatsApp      
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_ATENDIMENTO_WHATS} 

Quando clico em Promoção sextou times Corinthians
    Clicar no botao    ${DUDA_BTN_SEXTOU_CORINTHIANS}

Quando clico em Promoção sextou times Galo
    Clicar no botao    ${DUDA_BTN_SEXTOU_GALO}

Quando clico em Promoção sextou times Vasco
    Swipe para encontrar elemento    90    88    10    88     3000    ${DUDA_BTN_SEXTOU_VASCO}

Quando clico em quero fazer uma recarga
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_QUERO_FAZER_UMA_RECARGA}

Quando clico em "Alterar senha"
    Swipe para baixo
    Clicar no botao    ${RECUPERAR_BTN_ALTERAR_SENHA}

Quando clico em "Falar com um especialista"
    Swipe para baixo
    Clicar no botao    ${RECUPERAR_BTN_FALAR_ESPECIALISTA}

Quando clico em agora nao recuperar
    Swipe para encontrar elemento    90    96    10    96    3000    ${DUDA_BTN_AGORA_NAO}    

Quando clico em primeiro acesso   
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_PRIMEIRO_ACESSO}

Quando clico em perguntas  
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_PERGUNTAS_E_RESPOSTAS} 

Quando clico em acessar portal
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_ACESSAR_PORTAL}

Quando clico em loja timao
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_ACESSAR_LOJA_TIMAO}   

Quando clico em campanha nao e nao 
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_CAMPANHA_NAO_E_NAO}

Quando clico em "Seguro Prestamista"
    Swipe para baixo
    clicar no botao    ${DUDA_BTN_SEGURO_PRESTAMISTA}

Quando clico em "Seguro de vida"
    Swipe para baixo
    clicar no botao    ${DUDA_BTN_SEGURO_DE_VIDA}

Quando clico na opção "Ativar Poupa pra mim"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_ATIVAR_POUPA_PEDAGIO}

Quando clico em "Problemas com PIX"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_PIX}

Quando clico em "Problemas com app"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_APP}

Quando clico em "Dicas de segurança"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_DICAS_SEGURANCA}

Quando clico em "Falar com atendente"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_FALAR_ATENDENTE}

Quando clico em "Atendimento presencial"
    Swipe para baixo
    Clicar no botao     ${DUDA_SUPORTE_ATENDIMENTO_PRESENCIAL}

Quando clico em "${opcao}" de tarifas
    Swipe para baixo
    Clicar na opcao de tarifa     ${opcao}

Quando clico em Tarifa para transações bancárias de tarifas
    Swipe para encontrar elemento     90    88    10    88     3000    ${DUDA_BTN_TARIFA_TRANSACOES_BANCARIAS}

Quando clico no botão "Limites dos Cartões"
    Swipe para encontrar elemento      90    88    10    88     3000    ${DUDA_OPCOES_LIMITE_CARTOES}

Quando clico no botão "Melhor dia de compra dos Cartões"
    Swipe para encontrar elemento      90    88    10    88     3000    ${DUDA_OPCOES_MELHOR_DIA_COMPRA}

Quando clico no botao "Pagar Conta"
    Swipe para encontrar elemento      90    88    10    88     3000    ${DUDA_BTN_PAGAR_CONTA}

Quando clico no botao "Fatura do cartão"
    Swipe para encontrar elemento     90    90     10    40    500       ${DUDA_BTN_FATURA_CARTAO} 

Quando clico no botão "Fazer transferência"
    Swipe para encontrar elemento      90    88    10    88     3000    ${DUDA_OPCOES_FAZER_TRANSFERENCIA} 

Quando clico no botão "Saldo dos meus investimentos"
    Swipe para encontrar elemento     90    88    10    88     3000    ${DUDA_OPCOES_SALDO_DOS_INVESTIMENTOS}

Quando clico no botão "Extrato da conta corrente"
    Swipe para encontrar elemento      90    87    10    87    500    ${DUDA_OPCOES_EXTRATO_DA_CONTA}

Quando clico no botão "Consultar saldo"
    Swipe para encontrar elemento       90    88    10    88     3000    ${DUDA_OPCOES_CONSULTAR_SALDO}

Quando clico no botão "Extrato do cartão"
    Swipe para encontrar elemento      90    88    10    88     3000    ${DUDA_OPCOES_EXTRATO_DO_CARTAO}

Quando clico no botao "Fazer um investimento"
    Swipe para encontrar elemento     90    88    10    88     3000       ${DUDA_BTN_FAZER_INVESTIMENTO}

Quando clico na opção "Investir"
    Swipe para baixo
    Clicar no botao    ${MINHA_CONTA_BTN_INVESTIR} 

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

Quando clico em compra nao reconhecida
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_COMPRA_NAO_RECONHECIDA}

Quando clico em cartao consignado
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_CARTAO_CONSIGNADO}

Quando clico no botão "Antecipação do Saque Aniversário"
    Swipe para encontrar elemento      90    90    10    90    1000    ${DUDA_BTN_ANTECIPACAO_ANIVERSARIO}
    
Quando clico em "${opcao}" de emprestimos
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento    50    80    50    1    500    ${opcao}

Quando clico no botão "${opcao}" com swipe lateral
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento    90    88   10   88     3000    ${opcao}

Quando clico em um comprovante
    Clicar no botao    ${DUDA_TXT_COMPROVANTE_PAGAMENTO}

Quando clico no botão "Cadastrar chave"
    Swipe para encontrar elemento    90    88   10   88     3000    ${DUDA_BTN_CADASTRAR_CHAVE}    

##### ENTÃO

Então finalizo minha conversa com a Duda e vejo a mensagem de despedida e o botão "Falar com a Duda"
    Validar mensagem    ${duda.recuperar_senha.mensagem.despedida_duda}
    Verificar se elemento está visível    ${RECUPERAR_BTN_FALAR_DUDA}

Então sou redirecionado para a tela de Ativar Token pré funcionalidade Alterar senha do cartão no app
    Wait Until Page Contains    Alterar senha do cartão

Então visualizo um FAQ
    [Arguments]                       ${mensagem}
    Swipe para baixo
    Então devo visualizar a mensagem  ${mensagem}

Então não visualizo mais o FAQ
    [Arguments]                           ${mensagem}
    Então não devo visualizar a mensagem  ${mensagem}

Então a Duda me direciona para o atendimento humano pelo WhatsApp
    Swipe para encontrar elemento    50    70    50    20    500    ${DUDA_BTN_CONTINUAR_ATENDIMENTO}
    swipe para baixo
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_OK_CONTINUAR} 
    Repeat Keyword    3 times    Swipe para baixo
    Verificar se elemento está visível       ${DUDA_TRANSBORDO_TXT_VIEW_SUCESSO} 

Então sou redirecionado para a tela
    [Arguments]                         ${tela}
    Validar acesso a tela               ${tela}

Então devo visualizar o menu principal
    Validar se os botões do menu estão visiveis 

Então sou direcionado para a funcionalidade de Transbordo Humano com as opções: "Continuar atendimento" e "Agora não"
    Verificar se elemento está visível        ${DUDA_BTN_CONTINUAR_ATENDIMENTO}
    Verificar se elemento está visível        ${DUDA_BTN_AGORA_NAO} 

Então visualizo o menu anterior de cartões
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_VER_EXTRATO_CARTAO}              
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_LIMITE_CARTAO}                 
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_COMPRA_NAO_RECONHECIDA}          
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_BLOQUEAR_DESBOQUEAR}          
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_RASTREIO_ENTREGA}          
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_PEDIR_CARTAO_ADICIONAL_1}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}		 

Então sou direcionado para a tela do app "Cartão adiconal"
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}
 
Então visualizo a FAQ "Poxa, infelizmente o cartão adicional não está disponível para o seu cartão."
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}

Então visualizo a mensagem da Duda "Qual é o código do débito automático"
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_CODIGO_DBT_AUTOMATICO}  

Então visualizo o menu de Ver limite do cartão Duda Logada
    Verificar se elemento está visível    ${DUDA_FATURA_TXT_VIEW_LIMITE_GERAL_DISPONIVEL}

Então sou redirecionado para a Home de Cartões do app
    Run Keyword And Ignore Error    Verificar se elemento está visível	  ${DUDA_TEXT_VIEW_HOME_CARTOES}
    Verificar se elemento está visível    ${DUDA_TXT_TELA_CARTOES}
    
Então visualizo a FAQ: "vi aqui e você não está poupando com o Poupa pra Mim."
    Swipe para baixo 
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_FAQ}  

Então visualizo a FAQ: "Quer um jeito mais fácil para guardar dinheiro?
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_COMO_ASSIM}
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_A_CADA_COMPRA}
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_QUER_UM_JEITO}

Então sou direcionado para a tela de Termos de adesão para aderir ao Poupa pra Mim dentro do App
    Verificar se elemento está visível    ${DUDA_BTN_TERMO_ADESAO}

Então visualizo a FAQ: "Tem certeza de que quer cancelar o Poupa pra Mim?
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_CERTEZA_CANCELAR} 
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_SO_COM_POUPA_PRA_MIM}
    
Então sou direcionado para a tela de Cancelamento dentro do App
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
    Então devo visualizar a mensagem      ${mensagem}

Então vejo a mensagem de despedida da Duda
    Clicar no botao                       ${DUDA_BTN_AGORA_NAO}
    Swipe para baixo
    Verificar se elemento está visível    ${DUDA_TRANSBORDO_TXTVIEW_SO_CHAMAR}

Então sou redirecionado para a tela da funcionalidade Empréstimo consignado 
    Verificar se elemento está visível    ${DUDA_TXT_EMPRESTIMO_CONSIGNADO} 

Então o boleto depósito deve ser gerado com sucesso
    Swipe para baixo
    Validar cod de barras
    Validar botão baixar boleto
    Validar botão copiar cod de barras
      
Então deve ser possível selecionar quatro opções de dias úteis
    Swipe para baixo
    Validar dias uteis para emissão do boleto

Então deve ser possível escolher outra data
    Swipe para baixo
    Validar escolher outra data 

Então deve ser possível cancelar
    Validar botão cancelar emissão de boleto deposito pela duda

Então visualizo que o Hint fechou
    Verificar se elemento está visível    ${DUDA_EMPRESTIMOS_HINT} 

Então sou redirecionado para a tela de Digite a senha
    [Arguments]    ${cvv}
    Seguir para o token CVV Duda          ${cvv}
    Verificar se elemento está visível    ${LOGIN_INPUT_SENHA}

Então vejo a mensagem de despedida da Duda: "Tudo bem! Se precisar, é só chamar!"        
    [Arguments]        ${mensagem}
    Validar mensagem    ${mensagem}

Então sou redirecionado a Transbordo Humano da Duda Logada
    [Arguments]        ${mensagem}
    Validar mensagem   ${mensagem}

Então sou direcionado para a tela de atualização cadastral 
    Token SMS Duda
    Verificar se elemento está visível    ${DUDA_TXT_ALTERACAO_CADASTRAL}

Então visualizo a faq com dicas de segurança
    [Arguments]        ${mensagem}
    Validar mensagem    ${mensagem}

Então sou redirecionado para a Home de Investimentos
    Verificar se elemento está visível    ${DUDA_TXT_VIEW_HOME_INVESTIMENTOS}

Então sou redirecionado para a Home de cartões
    Verificar se elemento está visível    ${DUDA_CARTOES_LABEL_HOME_CARTOES}

Então sou redirecionado para a tela Compras por aproximação
    ${TELA_COMPRAS}    Run Keyword And Return Status   Wait Until Page Contains Element     ${DUDA_MODAL_COMPRAS_APROXIMACAO}  timeout=5
    ${MODAL_FAQ}       Run Keyword And Return Status   Wait Until Page Contains Element     ${DUDA_OK_ENTENDI}                 timeout=5
    IF                                    ${MODAL_FAQ}
    Clicar no botao                       ${DUDA_OK_ENTENDI}  
    Verificar se elemento está visível    ${DUDA_MODAL_COMPRAS_APROXIMACAO}
    ELSE IF                               ${TELA_COMPRAS}
    Verificar se elemento está visível    ${DUDA_MODAL_COMPRAS_APROXIMACAO} 
    END

Então sou direcionado para tela configurar biometria
    Verificar se elemento está visível    ${DUDA_TXT_ACESSE_SUA_CONTA_COMODIDADE} 

Então visualizo a FAQ "${mensagem}"
    [Arguments]             ${mensagem}
    Validar mensagem        ${mensagem}

Então visualizo um FAQ que da 4 dicas sobre cartão de crédito e débito para não cair em fraudes
    Validar mensagem    ${duda.cartoes.mensagem.informacoes_cartao_hint1}
    Validar mensagem    ${duda.cartoes.mensagem.informacoes_cartao_hint2}
    Validar mensagem    ${duda.cartoes.mensagem.informacoes_cartao_hint3}
    Validar mensagem    ${duda.cartoes.mensagem.informacoes_cartao_hint4}

Então sou redirecionado para o menu de cartões da Duda Logada
    Validar mensagem                      ${duda.cartoes.mensagem.mais_informacoes}
    Então visualizo o menu anterior de cartões

Então visualizo uma mensagem informando meu saldo em conta corrente atual
     [Arguments]		                    ${mensagem}
     Então devo visualizar a mensagem		${mensagem}

Então visualizo informações da conta como por exemplo saldo disponível, Poupa pra mim, investimentos, entre outros
   Verificar se elemento está visível		${DUDA_CONTA_DIGITAL_TEXT_INFORMACOES_CONTA}

Então visualizo a FAQ explicando sobre o Conta especialista
    [Arguments]		                        ${mensagem}
    Então devo visualizar a mensagem		${mensagem}

Então finalizo minha conversa com a Duda
    [Arguments]         ${mensagem}
    Validar mensagem    ${mensagem}

Então visualizo a FAQ explicando sobre as vantagens da Conta Digital BMG
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}

Então visualizo a FAQ que explica sobre o Cashback no crédito e débito
    Validar mensagem    ${duda.conta_poupanca.mensagem.cashback_debito}
    Validar mensagem    ${duda.conta_poupanca.mensagem.cashback_credito}

Então sou redirecionado para a url do video "Conta Positiva BMG"
    Wait Until Element Is Visible         ${DUDA_CONTA_POUPANCA_BMGYOUTUBE}

Então visualizo o menu Ver opções da Duda Logada
    Validar mensagem    ${duda.agendamentos.mensagem.menu_opcoes}

Então visualizo a pesquisa de satisfação da Duda Logada
    Validar mensagem    ${duda.corinthians.mensagem.avaliar}

Então visualizo a FAQ explicando em quais farmácias tenho desconto em compras presenciais
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_DESCONTO_PRESENCIAL}

Então visualizo a FAQ que lembra que o programa de cashback devolve dinheiro no débito e no crédito
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_VALE_LEMBRAR}

Então visualizo a mensagem informando que não foram encontrados demonstrativos da conta referente ao ano anterior 
    Validar mensagem    ${duda.imposto_de_renda.mensagem.sem_imposto}

Então visualizo o documento de Saldo anual da conta corrente
    Verificar se elemento está visível    ${DUDA_DOC_SALDO_ANUAL}

Então sou redirecionado para a Home de Invest do app
    Verificar se elemento está visível    ${DUDA_TITULO_TELA_INVESTIMENTO}

Então sou direcionado para a tela de Super Poup Bmg
    Verificar se elemento está visível    ${DUDA_TITULO_SUPER_POUP}

Então sou redirecionado para a funcionalidade de Loja Virtual
    Verificar se elemento está visível    ${DUDA_FUNCIONALIDADE_LOJA_VIRTUAL}

Então sou redirecionado para a funcionalidade de Leitor de código de barras no app
    Validar mensagem    ${duda.pagar_conta.mensagem.leitor_barras}

Então visualizo uma mensagem de "Pagamento cancelado com sucesso."
    Validar mensagem    ${duda.pagar_conta.mensagem.pagamento_cancelado}

Então sou redirecionado para o vídeo no canal do Youtube da Corinthians TV de título "Não é não #RespeitaAsMinas"
	Verificar se elemento está visível    ${VIDEO_YOUTUBE_CORINTHIANS_TV}

Então visualizo uma FAQ: "Segurança nos seus empréstimos, aqui no Bmg você tem!
    Verificar se elemento está visível    ${DUDA_TEXTVIEW_SEGURANCA}  

Então sou direcionado para a tela do Poupa pra Mim
    Verificar se elemento está visível    ${DUDA_TXT_EXTRATO_POUPA}

Então sou redirecionado para a funcionalidade Falar com o BMG da Duda Logada
    Validar mensagem    ${duda.suporte_tecnico.mensagem.falar_bmg}

Então sou redirecionado para a funcionalidade Reclamações da Duda Logada
    Validar mensagem    ${duda.suporte_tecnico.mensagem.reclamacoes}

Então visualizo a FAQ dizendo o que fazer caso eu esteja com problemas no meu app
    Validar mensagem    ${duda.suporte_tecnico.mensagem.problemas_app}

Então sou redirecionado para a funcionalidade de Cesta de serviços no app
    Verificar se elemento está visível      ${DUDA_TXT_VIEW_CESTA_SERVICOS}

Então sou redirecionado para a funcionalidade de Ajuda no app
    [Arguments]                           ${mensagem}
    Então devo visualizar a mensagem      ${mensagem}    
    Verificar se elemento está visível    ${DUDA_TXT_VIEW_AJUDA_APP}

Então sou redirecionado para a funcionalidade Pagar Conta da Duda Logada
    Verificar se elemento está visível      ${DUDA_BTN_LER_COD_BARRAS}

Então sou redirecionado para a funcionalidade Fatura do cartão da Duda Logada
    [Arguments]		                    ${mensagem}
    Então devo visualizar a mensagem		${mensagem}

Então sou redirecionado para a funcionalidade Investimentos da Duda Logada
    [Arguments]		                    ${mensagem}
    Então devo visualizar a mensagem		${mensagem}
   
Então visualizo a lista de opções
    [Arguments]                        @{opcoes}
    Validar lista de opções            @{opcoes}

Então sou redirecionado para a funcionalidade de Saque pelo App no app
    [Arguments]			 ${tela}
    Fechar Modal Saque pelo App
    Validar acesso a tela               ${tela}

Então sou redirecionado para a funcionalidade de Meus Contatos PIX
    Verificar se elemento está visível    ${PIX_MODAL_MEUS_CONTATOS_PIX}

Então o app redireciona a tela Minhas chaves
    Verificar se elemento está visível    ${PIX_BTN_VER_MINHAS_CHAVES}

Então sou redirecionado para a funcionalidade de Pix saque e troco no app
    Verificar se elemento está visível    ${DUDA_SAQUE_NOVO_JEITO_SACAR} 

Então visualizo todos meus comprovantes nos últimos 3 dias
    Wait Until Page Contains    ${duda.ver_comprovantes.mensagem.comprovantes_3dias}
    Verificar se elemento está visível    ${DUDA_TXT_COMPROVANTE_PAGAMENTO}

Então visualizo todos meus comprovantes nos últimos 15 dias
    Wait Until Page Contains    ${duda.ver_comprovantes.mensagem.comprovantes_15dias}
    Verificar se elemento está visível    ${DUDA_TXT_COMPROVANTE_PAGAMENTO}

Então visualizo todos meus comprovantes nos últimos 30 dias
    Wait Until Page Contains    ${duda.ver_comprovantes.mensagem.comprovantes_30dias}
    Verificar se elemento está visível    ${DUDA_TXT_COMPROVANTE_PAGAMENTO}

Então visualizo todos meus comprovantes no período informado
    Verificar se elemento está visível    ${DUDA_TXT_COMPROVANTE_PAGAMENTO}

Então sou direcionado para a tela de atualização cadastral dentro do app
    Verificar se elemento está visível    ${HOME_BTN_ATUALIZACAO_CADASTRAL} 

Então sou redirecionado para a funcionalidade de “Cadastrar chave PIX”
    Verificar se elemento está visível    ${PIX_MODAL_TIPO_DE_CHAVE}     

##### E
E seleciono a opção "Agora não"
    Recusar operação

E clico em "Compartilhar"
    Swipe para encontrar elemento    50    70    50    20    500    ${DUDA_BTN_COMPARTILHAR_COMPROVANTE}

E seleciono uma data no calendário
    Clicar no botao    ${DUDA_BTN_CALENDARIO}
    Clicar no botao    ${DUDA_BTN_CALENDARIO_OK}
    Clicar no botao    ${DUDA_BTN_CALENDARIO}
    Clicar no botao    ${DUDA_BTN_CALENDARIO_OK}

E visualizo o menu inicial da Duda Logada
    Wait Until Page Contains Element    ${DUDA_BTN_MINHA_CONTA}

E seleciono a opção "Consultar meu empréstimo"   
    Clicar no elemento     ${DUDA_TRANSBORDO_TXT_VIEW_CONSULTAR_EMPRESTIMO} 

E seleciono a opção "Solicitar função de crédito"
    Clicar no elemento      ${DUDA_TRANSBORDO_TXT_VIEW_SOLICITAR_FUNCAO_CREDITO} 
   
E seleciono a opção "Informações sobre serviços/produtos"
    Clicar no elemento      ${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_SOBRE_SEVICOS} 

E seleciono a opção "Mundo Bmg Loja virtual"
    Clicar no elemento      ${DUDA_TRANSBORDO_TXT_VIEW_MUNDOBMG_LOJA}   
E seleciono para prosseguir com a operação
    Aceitar operação

E seleciono a opção "Meu cartão não chegou"
    Swipe para baixo
    Clicar no elemento          ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_MEU_CARTAO_NAO_CHEGOU}

E seleciono a opção "Solicitar 2 via de fatura"
    swipe para baixo
    Clicar no elemento               ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_2_VIA_FATURA} 

E seleciono a opção "Aumentar limite de crédito"
    swipe para baixo
    Clicar no elemento               ${DUDA_TRANSBORDO_TXT_VIEW_AUMENTAR_LIMITE_CREDITO}
 
E seleciono a opção "Outro motivo"
    swipe para baixo
    Clicar no elemento     ${DUDA_TRANSBORDO_OUTRO_MOTIVO}    

E seleciono a opção "Empréstimo consignado"
    swipe para baixo
    Clicar no elemento     ${DUDA_TRANSBORDO_TXT_VIEW_EMPRESTIMO_CONSIGNADO}

E seleciono a opção "Solicitar novo empréstimo"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_NOVO_EMPRESTIMO}

E seleciono a opção "Perdi meu cartão"
    swipe para baixo
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_PERDI_MEU_CARTAO}

E seleciono a opção "Contestar compra"
    swipe para baixo
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_CONTESTAR_COMPRA}

E seleciono a opção "Valor diferente do contratado"
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_VALOR_DIFERENTE}

E seleciono a opção "Não reconheço um empréstimo"
    Swipe para baixo
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_NAO_RECONHECO}

E seleciono a opção "Cartão de crédito"
    Swipe para baixo
    Clicar no elemento           ${DUDA_TRANSBORDO_TXT_VIEW_OPCAO_CARTAO_CREDITO}  

E seleciono a opção "Renegociação"
    Swipe para baixo
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_RENEGOCIACAO}

E seleciono a opção "Opções de investimento do Bmg"
    Swipe para baixo
    Clicar no elemento        ${DUDA_TRANSBORDO_TXT_VIEW_INVESTIMENTO_BMG}

E seleciono a opção "Cartão adicional não chegou"
    Clicar no elemento        ${DUDA_CARTOES_TXT_VIEW_CARTAO_ADICIONAL_NAO_CHEGOU}

E seleciono a opção "Serviços básicos da conta"
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_SERV_BASICOS_CONTA}

E seleciono a opção "Meu plano"
    Swipe para baixo
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_MEU_PLANO} 

E seleciono a opção "Boleto depósito"
    Swipe para baixo
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_BOLETO_DEPOSITO}

E seleciono a opção "Poupa pra mim"
    swipe para baixo
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_POUPA_PRA_MIM}         

E clico na opção "Gerar boleto depósito"
    Swipe para encontrar elemento    50    70    50    20    500    ${DUDA_BTN_GERAR_BOLETO_DEPOSITO}

E visualizo a lista de valores possíveis
    Swipe para validar elemento    50    70    50    20    500    ${DUDA_BTN_GERAR_BOLETO_20}
    Swipe para validar elemento    90    87    10    87    500    ${DUDA_BTN_GERAR_BOLETO_50}
    Swipe para validar elemento    90    87    10    87    500    ${DUDA_BTN_GERAR_BOLETO_100}
    Swipe para validar elemento    90    87    10    87    500    ${DUDA_BTN_GERAR_BOLETO_200}
    Swipe para validar elemento    90    87    10    87    500    ${DUDA_BTN_GERAR_BOLETO_CANCELAR}

E seleciono a opção "Cashback"
    Swipe para baixo
    Clicar no elemento         ${DUDA_TRANSBORDO_TXT_VIEW_CASHBACK}          

E seleciono a opção "Cancelar conta"
    Swipe para encontrar elemento    90    88   10   88     3000    ${DUDA_TRANSBORDO_TXT_VIEW_CANCELAR_CONTA}

E seleciono a opção "Falar com atendente"
    Clicar no elemento    ${DUDA_BTN_FALAR_COM_ATENDENTE} 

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
 
E visualizo as opções "Menu de cartões", "Menu inicial" e "Finalizar"
    Verificar se elemento está visível	    ${DUDA_CARTOES_TXT_VIEW_MENU_CARTOES}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}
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

E clico em limite indisponível
    Swipe para baixo
    Clicar no elemento                       ${DUDA_FATURA_TXT_VIEW_LIMITE_INDISPONIVEL}

E seleciono a opção de "Informações sobre meu investimento"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_INFORMACOES_INVESTIMENTO}

E seleciono a opção de "Não consigo sacar investimento"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_SACAR}

E seleciono a opção de "Como sacar um investimento"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_COMO_SACAR}

E clico em "Ver limite do cartão"
    Clicar no elemento       ${DUDA_FATURA_TXT_VIEW_VER_LIMITE_CARTAO}

E visualizo as opções "Mais informações" e "Sair"
    Swipe para baixo    
    Verificar se elemento está visível    ${DUDA_BTN_SAIR}
    Verificar se elemento está visível    ${DUDA_BTN_MAIS_INF}

E visualizo as opções "Ativar Poupa pra Mim", "Saber mais" e "Sair"
    Swipe para validar elemento    90    98    10    98     3000    ${DUDA_BTN_ATIVAR_POUPA_PRA_MIM}  
    Swipe para validar elemento    90    98    10    98     3000    ${DUDA_BTN_SABER_MAIS}
    Swipe para validar elemento    90    98    10    98     3000    ${DUDA_BTN_POUPA_SAIR}

E clico em "Ativar Poupa pra Mim”
    Clicar no botao    ${DUDA_BTN_ATIVAR_POUPA_PRA_MIM}

E visualizo as opções "Mais informações", "Pausar Poupa pra mim", "Resgatar benefício", "Cancelar Poupa pra mim" e "Sair"
    Verificar se elemento está visível    ${DUDA_BTN_MAIS_INF}
    Verificar se elemento está visível    ${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}
    Verificar se elemento está visível    ${DUDA_OPCAO_CANCELAR_POUPA_PRA_MIM}
    Verificar se elemento está visível    ${DUDA_BTN_SAIR}

E clico na opção "Cancelar Poupa pra mim"
    Swipe para baixo
    Swipe para encontrar elemento    90    96    10    96     3000    ${DUDA_BTN_CANCELAR_POUPA_PRA_MIM}
    
E seleciono a opção de "Dúvidas no Cadastro"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_DUVIDAS_CADASTRO}

E seleciono a opção de "Não consigo investir"
    Clicar no elemento       ${DUDA_TRANSBORDO_TXT_VIEW_NAO_CONSIGO_INVESTIR}

E clico em "Saber mais"
    Clicar no botao    ${DUDA_BTN_SABER_MAIS}

E clico na opção "Pausar Poupa pra mim"
    sleep    3
    Clicar no botao    ${DUDA_BTN_PAUSAR_POUPA_PRA_MIM}

E clico na opção "Resgatar benefícios"
    sleep    3
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_RESGATAR_BENEFICIO}

E seleciono a opção "Ver sobre benefícios"
    Clicar no elemento       ${DUDA_CARTOES_TXT_VIEW_VER_SOBRE_BENEFICIOS}

E seleciono a opção "Atendimento por WhatsApp"
    Clicar no elemento                        ${DUDA_TRANSBORDO_TXT_VIEW_ATENDIMENTO_WHATSAPP}

E devo visualizar o botão "Falar com a Duda" 
    Verificar se elemento está visível        ${DUDA_BTN_FALAR_COM_DUDA}

E seleciono a opção "Exclusivo para Investimento"
    Swipe para encontrar elemento    90    88   10   88     3000    ${DUDA_TRANSBORDO_BTN_EXCLUSIVO_INVESTIMENTOS}

E seleciono a opção "Falar com especialista"
    Swipe para baixo
    Clicar no elemento						  ${DUDA_TRANSBORDO_BTN_FALAR_ESPECIALISTA}

E clico em "${opcao}" de cartao consignado
    Clicar no botão de cartao consignado    ${opcao}

E escolhe uma data de vencimento
    Swipe para baixo
    Sleep    5
    Click Element    ${DUDA_BTN_DIA_UTIL4}

E escolhe uma data copiando o código de barras
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_DIA_UTIL4}
    Copiar código de barras
    Swipe para baixo
E seleciona a opção site da Caixa
    Acessar o site da Caixa

E seleciona a opção “Auxilio Brasil”
     Acessar auxilio Brasil

E seleciona a opção "Saiba mais"
    Acessar o saiba mais auxilio

E visualizo novamente a FAQ que informa sobre o Empréstimo Consignado BMG e suas vantagens
    [Arguments]         ${mensagem}
    Validar mensagem    ${mensagem}

E clico em "Contratar Empréstimo consignado"
    Clicar no botao    ${DUDA_BTN_CONTRATAR_EMPRESTIMO_CONSIGNADO}

E seleciona a opção “Auxilio Emergencial”
    Quando o cliente seleciona Auxilio Emergencial 

E selecionar a opção site da Caixa Auxilio Brasil
    Acessar site o site da Caixa Auxilio Brasil

E clico no hint ao lado da FAQ
   Swipe para encontrar elemento duda    50    80    50    1    500    ${DUDA_BTN_HINT}

E clico em "Alterar senha do cartão"
    Clicar no botao       ${DUDA_CARTOES_ALTERAR_SENHA_DO_CARTAO}

Quando clico no cartão Em preparação
    Clicar no botao    ${DUDA_BTN_CARTAO_EM_PREPARACAO}

E clico em um dos meus cartões
    Swipe para encontrar elemento    50     50     50    10  2000    ${DUDA_CARTOES_CARTAO_CREDITO}

E clico em "Alterar senha agora"
    Swipe para baixo
    Clicar no botao            ${DUDA_CARTOES_ALTERAR_SENHA_AGORA}

E clico em "Alterar mais tarde"
    Swipe para baixo
    Clicar no botao            ${DUDA_CARTOES_ALTERAR_SENHA_DEPOIS}

E visualizo o botão "Falar com a Duda" 
    Verificar se elemento está visível       ${DUDA_CARTOES_FALAR_DUDA}

E visualizo as opções "Menu inicial" e "Finalizar"
    [Arguments]    ${botao1}    ${botao2}
    Wait Until Page Contains    ${botao1}
    Wait Until Page Contains    ${botao2}

E clico na opção de "Agora não"
    Clicar no botao    ${DUDA_BTN_AGORA_NAO} 

E visualizo os botões "Alterar dados cadastrais", "Voltar ao menu inicial" e "Finalizar"
    Verificar se elemento está visível    ${DUDA_BTN_ALTERAR_DADOS} 
    Verificar se elemento está visível    ${DUDA_BTN_VOLTAR_MENU} 
    Verificar se elemento está visível    ${DUDA_BTN_FINALIZAR_ALTERAR_RENDA}  

E clico em menu de cartoes     
    Clicar no botao    ${DUDA_BTN_MENU_DE_CARTOES}    

E clico em quero solicitar 
    Clicar no botao    ${DUDA_BTN_QUERO_SOLICITAR} 

E clico em ir para home de cartoes 
    Clicar no botao    ${DUDA_BTN_IR_PARA_HOME_DE_CARTOES}   

E sou direcionado para o fluxo de Resumo da Conta dentro da Duda
   [Arguments]					${mensagem}
   Validar mensagem				${mensagem}	

E clico em "Ver opções"
    Clicar no botao com sleep    ${DUDA_BTN_VER_OPCOES}        5s

E clico em "Avaliar atendimento"
    Clicar no botao    ${DUDA_BTN_AVALIAR_ATENDIMENTO}

E clico em "Cancelar conta"
   Clicar no botao			    ${DUDA_ENCERRAMENTO_CONTA_BTN_CANCELAR_CONTA}

E clico em alterar dia vencimento
    Quando clico em alterar dia vencimento  

E visualizo o botão "Baixar"
    Verificar se elemento está visível    ${DUDA_BTN_BAIXAR_SALDO_ANUAL}

E clico no botão "Baixar"
    Swipe para baixo
    Clicar no elemento    ${DUDA_BTN_BAIXAR_SALDO_ANUAL}

E clico em "Falar no WhatsApp"
    Clicar no botao com sleep    ${DUDA_BTN_FALAR_WHATSAPP}    2s

E seleciono a opcao "Saber mais"
    Swipe para baixo
    Clicar no elemento    ${DUDA_MAQUININHA_BMG_GRANITO_BTN_SABER_MAIS}

E clico em "Atendimento via WhatsApp"
    Swipe para baixo
    Clicar no elemento    ${DUDA_MAQUININHA_BMG_GRANITO_BTN_ATENDIMENTO_WHATSAPP}

E clico no cartão para recuperar senha
    Swipe para baixo
    Clicar no botao    ${RECUPERAR_CARTAO_EXIBIDO}

E clico em "Saiba mais"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_SAIBA_MAIS}

E clico na opção "Perguntas frequentes"
    Swipe para baixo
    Clicar no botao    ${DUDA_BTN_PERGUNTAS_FREQUENTES} 

E clico na opção "Ver meu extrato PPM"
    Swipe para baixo
    Clicar no elemento    ${DUDA_BTN_VER_MEU_EXTRATO}

E sigo para "Ver extrato"
    Clicar no elemento    ${DUDA_BTN_TODOS_LANCAMENTOS}
    Swipe para baixo
    Clicar no elemento    ${DUDA_BTN_ULTIMOS_7_DIAS}
    Clicar no elemento    ${DUDA_BTN_VER_EXTRATO}
    
E clico em "Falar com o BMG"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_PIX_FALAR_BMG}


E clico em "Reclamações"
    Swipe para baixo
    Clicar no botao    ${DUDA_SUPORTE_PROBLEMAS_PIX_RECLAMACOES}

E clico em "Falar com atendente"
    Swipe para baixo
    Clicar no botao com sleep    ${DUDA_SUPORTE_FALAR_ATENDENTE}    2s

E clico em "Buscar agência ou loja"
    Swipe para baixo
    Clicar no botao     ${DUDA_SUPORTE_BUSCAR_AGENCIA}

E clico em Ver minha cesta de serviços de tarifas
    Swipe para baixo
    Clicar no botao                ${DUDA_BTN_CESTA_DE_SERVIÇO}    

E clico em "${opcao}" de tarifas
    Swipe para baixo
    Clicar na opcao de tarifa     ${opcao}

E clico em "${opcao}" da lista
    Swipe para baixo
    Quando clico na opção "${opcao}" da lista

E visualizo os botões com a lista
    [Arguments]    ${lista}
    Validar lista  ${lista}

E visualizo as informações de "Conta", "Cartões", e "Investimentos"
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_CONTA}
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_CARTÕES}   
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_INVESTIMENTOS}

E visualizo as opções "Quero investir", "Falar com especialista" e "Super Poup Bmg
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_QUERO_INVESTIR}
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_ESPECIALISTA}
    Wait Until Page Contains Element    ${MINHA_CONTA_TXT_SUPER_POUP}

E visualizo a lista de opções
    [Arguments]                        @{opcoes}
    Validar lista de opções            @{opcoes}

E visualizo a lista de opções do Pix
    [Arguments]                        @{opcoes}
    Validar lista de opções            @{opcoes}
    Swipe para validar elemento     50    80    50    30     1000    ${DUDA_BTN_PRECISO_AJUDA}

E clico em "${opcao}" de pix
    Clicar na opcao de pix        ${opcao}

E clico em "Acessar site do Banco Central"
    Clicar no botao    ${DUDA_BTN_ACESSAR_SITE_BANCO}

E clico em "Encontrar Banco 24Horas"
  Clicar no botao 				  ${DUDA_SAQUE_BTN_ENCONTRAR_CAIXA_24_HORAS}

E clico em "Buscar caixa eletrônico"
    Swipe para baixo
    Clicar no botao 				  ${DUDA_SAQUE_BTN_BUSCAR_CAIXA_ELETRONICO}

E clico em "Solicitar saque pelo app"
  Clicar no botao				  ${DUDA_SAQUE_BTN_SOLICITAR_CARTAO_APP}

E clico na opção "${opcao}" da lista
    Swipe para baixo
    Quando clico na opção "${opcao}" da lista

E clico em "Avaliar informação"
    Clicar no botao    ${DUDA_BTN_AVALIAR_INFORMACAO}

E valido token na duda
    Validar token sms
    
E clico em "${opcao}" de emprestimos
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento duda    50    80    50    1    500    ${opcao}

E clico em "${opcao}" de portabilidade
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento    90    88   10   88     3000    ${opcao}

E clico em "Portabilidade do Salário"
    Swipe para encontrar elemento    5    88    90    88    500    ${DUDA_BTN_PORTABILIDADE_DE_SALARIO}

E clico em "Fazer simulação"
    Swipe para encontrar elemento    5    88    90    88    500    ${DUDA_BTN_FAZER_SIMULACAO}

E clico em "${opcao}" com swipe lateral para a esquerda
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento    5    88    90    88    500    ${opcao}

E clico em "Solicitar portabilidade"
    Clicar no botao    ${DUDA_BTN_SOLICITAR_PORTABILIDADE} 

E clico em "Fazer transferência"
    Clicar no botao    ${DUDA_BTN_FAZER_TRANSFERENCIA} 

E clico em "Enviar PIX"
    clicar no botao    ${DUDA_BTN_ENVIAR_PIX}

E seleciono a opção "Agora não" da duda
    Clicar no botao    ${DUDA_BTN_FAZER_TRANSFERENCIA_AGORA_NAO}

E clico no botão "${opcao}" com swipe lateral
    ${opcao}              Set Variable        xpath=//XCUIElementTypeStaticText[@name="${opcao}"][@visible="true"]
    Swipe para encontrar elemento    90    88   10   88     3000    ${opcao}

E clico no botão do card "Cadastrar chave"
    swipe para baixo
    clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE}    

E clico e no botão "Enviar PIX"   
    clicar no botao    ${PIX_BTN_ENVIAR_PIX_DUDA}

E clico em "Receber PIX"
    swipe para baixo    
    clicar no botao    ${PIX_BTN_RECEBER_PIX}
    clicar no botao    ${PIX_BTN_CADASTRAR_CHAVE}

E visualizo as opções "Ver meus cartões", "Menu inicial" e "Finalizar"
    Verificar se elemento está visível	    ${DUDA_CARTOES_TXT_VER_MEUS_CARTOES}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}
    Verificar se elemento está visível		${DUDA_CARTOES_TXT_VIEW_FINALIZAR}

E visualizo as opções "Falar com atendente", "Menu inicial" e "Finalizar"
    Swipe para validar elemento    50    70    50    20    500    ${DUDA_TRANSBORDO_BTN_FALAR_COM_ATENDENTE}
    Swipe para validar elemento    50    70    50    20    500    ${DUDA_CARTOES_TXT_VIEW_MENU_INICIAL}
    Swipe para validar elemento    50    70    50    20    500    ${DUDA_CARTOES_TXT_VIEW_FINALIZAR}
E visualizo o menu principal da Duda novamente
    Então devo visualizar o menu principal
