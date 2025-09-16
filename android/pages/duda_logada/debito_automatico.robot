*** Settings ***
Resource    ../../resources/base.robot

*** Variables ***
${DUDA_BTN_ENERGIA_GAS}                    xpath=//android.widget.Button[@text="Energia elétrica e gás"]
${DUDA_BTN_1_EMPRESA}                      xpath=(//android.widget.Button[@resource-id="br.com.bancobmg.bancodigital.qa:id/btn_quick_reply"])[2]
${DUDA_TEXTVIEW_CODIGO_DBT_AUTOMATICO}     xpath=//android.widget.TextView[@text="Qual é o código do débito automático?"]
${DUDA_BTN_OUTROS}                         xpath=//android.widget.Button[@text="Outros"]
${DUDA_BTN_SANEAMENTO}                     xpath=//android.widget.Button[@text="Saneamento"]
${DUDA_BTN_TELECOMINICACAO}                xpath=//android.widget.Button[@text="Telecomunicações"]
${DUDA_BTN_PREFEITURAS}                    xpath=//android.widget.Button[@text="Prefeituras"]
${DUDA_BTN_ORGAOS_GOVERNAMENTAIS}          xpath=//android.widget.Button[@text="Órgãos governamentais"]
@{CIDADES}                                 Pref de belo horizonte    Pref de campinas	Pref de curitiba	Pref de franca    Pref de salvador    Pref de santo andre    Pref de sao b. campo/iptu    Pref de sorocaba
${DUDA_TEXTVIEW_DBT_CANCELADO_SUCESSO}     id=${prefixo_qa}/texto_text_view[@text="Cadastro em andamento do débito automático foi cancelado com sucesso"]
${DUDA_LOGADA_MENU_INICIAL}                id=${prefixo_qa}/produtos_investimento_recycler_view
${DUDA_LOGADA_MENU_FINAL}                  id=${prefixo_qa}/itemMenusDudaRecyclerView
${DUDA_BTN_CARTAO_DE_CREDITO}              xpath=//android.widget.Button[@text="Cartão de crédito"]
@{EMPRESAS_TELECOM}                        Algar telecom s/a    Claro fixo s.a.    Claro fixo sp    Claro movel    Claro tv    Embratel    Estado de minas internet    Net servicos    Nextel    Oi br telecom fixo - df    Oi br telecom fixo - pr    Oi br telecom fixo - rs    Oi br telecom fixo-go    Oi /brt-br    Oi fixo banda larga - tnl    Oi movel    Super cabo tv caratinga    Tim s/a - celular    Vivo - ba    Vivo - co    Vivo - es    Vivo - ms    Vivo - rj    Vivo - rs    Vivo - sa    Vivo - sc e pr    Vivo - se    Vivo - sp    Vivo fixo-nac 13 digitos    Vivo fixo-sp - 11 digitos    Vivo-go
@{EMPRESAS_SANEAMENTO}                     Aguas de jahu    Aguas para de minas    Brk ambiental - limeira    Brk ambiental - sumare    Caesb    Casan - sc    Cedae - rio    Cesama - juiz de fora    Cesan     Codau - uberaba    Copasa    Daae - araraquara    Dae - joao monlevade     Dae - jundiai    Daem - marilia    Daepa - patrocinio    Daerp - ribeirao preto    Damae sao joao del rei    Dmae - uberlandia    Dmae pocos de caldas     Dmaes - ponte nova     Embasa - ba    Pacto administradora    Saae - gov. valadares    Saae - guarulhos    Saae - itabira    Saae - itauna    Saae - jacarei    Saae - mogi mirim    Saae - passos    Saae - sao carlos     Saae - sorocaba    Saae - vicosa    Saae sete lagoas     Saaeb - bebedouro    Saaet taquaritinga    Sabesp    Sae - araguari    Sae - ituiutaba    Saeg - guaratingueta    Saema - araras    Saemas - sertaozinho    Saep - pirassununga    Samae mogi guacu    Samotracia    Sanasa - campinas    Saneago    Sanepar    Semae - mogi das cruzes    Semae - piracicaba    Semae-sao jose rio preto    Semasa - lages    Semasa - santo andre
@{EMPRESAS_ENERGIA_E_GAS}                  Caiua    Ceb    Ceee    Ceg (naturgy)    Celesc    Cemig    Copel    Cpfl - paulista    Cpfl - piratininga    Cpfl sta cruz-jaguari    Dae - bauru    Dmed - pocos de caldas    Ebe - bandeirante energia    Eletropaulo    Emg - energisa/cataguases    Enel distrib / ampla rj    Enel distrib / celg-go    Escelsa    Ese - energisa/energipe    Light    Neoenergia / celpe    Neoenergia / coelba    Neoenergia / cosern    Neoenergia / elektro    Rge
@{ORGAOS_GOVERNAMENTAIS}	                Inss/prev social ci    Inss/prev social-gps    Receita federal - dara    Receita federal - das    Receita federal/ir
@{OUTROS}                                  Assoc atletica ararense    Assoc verbum vitae    Cartao mb - visa    Catho online    Cava mensalidade    Cia brasileira de meios    Conecta solutions serv co    Coobrastur    Cruzeiro esporte clube    Cruzeiro socio do futebol    Estado de minas    Fun. sao francisco xavier    Hdi seguros    Jornal hoje em dia    Jornal o tempo    Manager    Mb seguro protecao    Minas tenis clube    Pgto minimo atraso cartao    Prudential do brasil    Rdc ferias hoteis turismo    Redecard    Sayao futebol clube    Seguro cartao protegido    Sind. metabase de itabira    Sulamerica seguros    Unimed - bh    Unimed - gov. valadares    Usipa    Via facil - cgmp    Zurich minas brasil

*** Keywords ***
Clicar na opcao da lista
   [Arguments]     ${opcao}
   Sleep  5
   Swipe para encontrar elemento    90    98    10    98     3000        xpath=//android.widget.Button[@text="${opcao}"] 
 
Validar lista 
   [Arguments]    ${lista}
   Sleep  5
   ${total}    Get Length    ${lista}     
   Swipe para validar o texto na tela    10    98    90    98     4000    ${lista[0]}
        FOR    ${INDEX}    IN RANGE    1    ${total}
            Swipe para validar o texto na tela    90    98    10    98     1000   ${lista[${INDEX}]}
        END