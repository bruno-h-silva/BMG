  
![BANCO BMG](https://www.bancobmg.com.br/lumis-theme/br/com/bmg/portal/theme/bmg-portal/img/logo.svg)

Projeto de automação de testes, utilizando Robot Framework - [Appium Library](https://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)

##  Estrutura do projeto <br/>

automacao-meu-bmg/Resources
*   base.robot: Arquivo onde declaramos as librarys,resources e variables  utilizadas no projeto.
*   config.robot: Arquivo onde temos o Test Setup e o Test Teardown 
*   hooks.robot: Arquivo destinado a inserção  de keywords que serão utilizadas em todo o projeto .
*   components.robot: Arquivo destinado para tratar os componentes que impactam os cenários de test. (Ex: Modal NPS)
*   variables.robot: Esse arquivo cada um terá que criar o seu com esse exato nome. Esse arquivo irá conter as variáveis individuais de cada um. Por exemplo, as capabilities do appium que são individuais, como deviceName, platformVersion, UDID, etc. Existem algumas variáveis que são importantes ter nesse arquivo:
  1. ${PLATFORM} - A mais importante. Essa variável deve conter apenas o valor "local", para executar os testes localmente, ou "bs" para executar os testes na Browserstack.
  2. ${LOCAL_URL} - A URL local do appium, ex: http://0.0.0.0:4723 para appium 2.0 ou http://0.0.0.0:4723/wd/hub para versões anteriores.
  3. ${PLATFORM_VERSION} - Versão do seu ANDROID.
  4. ${UDID} - ID do seu dispositivo.
  5. ${DEVICE_NAME} - Nome do seu dispositivo.
  6. ${USERNAME_BS} - Seu usuário de acesso da Browserstack
  7. ${ACCESS_KEY_BS} - Sua chave de acesso da Browserstack

  * Exemplo de arquivo variables.robot
  ```
  *** Variables ***
  ${PLATFORM}                           bs        ###DETERMINA EM QUAL AMBIENTE RODAR OS TESTES (local, bs)
  ${LOCAL_URL}                          http://0.0.0.0:4723/wd/hub
  ${PLATFORM_VERSION}                   %{PLATFORM_VERSION=13.0}
  ${USERNAME_BS}                        %{USER_NAME_BS}
  ${ACCESS_KEY_BS}                      %{ACCESS_KEY_BS}
  ```

automacao-meu-bmg/resources/test_data
*   dev.yaml: Arquivo destinado para alocarmos as massas para o ambiente de DEV
*   qa.yaml: Arquivo destinado para alocarmos as massas para o ambiente de QA

automacao-meu-bmg/features
* Pasta onde será centralizado os arquivos de testes

automacao-meu-bmg/pages
* Pasta onde será centralizado os elementos e Keywords de actions 

automacao-meu-bmg/steps
* Pasta onde será centralizado as Keywords de steps que serão utilizadas nos arquivos de testes (Features)

automacao-meu-bmg/apk
* Pasta onde fica o arquivo apk do projeto.

Lembrando que o projeto é dividido pelas plataformas iOS e Android sendo que o diretório 

automacao-meu-bmg/Android para a plataforma Android
automacao-meu-bmg/ios  para a plataforma iOS 

E ambos compartilham a mesma estrutura 

<br/>

## Configurando seu ambiente <br/>

Pré-requisitos<br/>  
1 .  Ser admin local da sua máquina <br/>
 2.   Possuir o git instalado, [veja aqui](https://git-scm.com/book/pt-br/v2/Come%C3%A7ando-Instalando-o-Git) como instalar <br/> 

 *   Primeiro passo será configurar gerar uma chave SSH e configurar em seu ambiente. <br/>

Caso queira aprofundar mais, poderar olhar o guia do próprio GitLab de como gerar uma [SSH](https://gitlab.bancobmg.com.br/help/ssh/README#generate-an-ssh-key-pair)<br/>

  1. Abra o terminal 
  2. Rode o comando abaixo (coloque seu e-mail)<br/>

                  ssh-keygen -t rsa -b 4096 -C "seu_email@bancobmg.com.br"

  3. Salve sua chave no local indicado, caso prefira salvar em outro local lembre-se da onde salvou

  4. Vamos abrir a chave que acabamos de criar com o seguinte comando, se você trocou o local que salvou sua chave, deve incluir o caminho correto após o "-f"

                                      ssh-keygen -o -f ~/.ssh/id_rsa
  5.  Adicionado a chave SSH no GitLab

      5.1 Visualizar o valor com o seguinte comando:<br/>



                                type C:\Users\%USERNAME%\.ssh\id_rsa.pub

                                            # Powershell
                                cat C:\Users\$env.Username\.ssh\id_rsa.pub

                                              # Git Bash  
                                cat /c/Users/$USERNAME/.ssh/id_rsa.pub


  6. Copie o valor exibido<br />
    
  7. Adicione a sua conta<br/>
      
      No seu navegador, logado em sua conta, clique no seu avatar > settings (ou configurações) > SSH Keys 
    (encontra-se no menu à esquerda.)<br/>
      Na tela que se abre, você vai colar toda a chave no campo Key. Cuidado para não incluir nenhum caracter 
      (inclusive espaços) antes ou depois da chave, isso irá invalidá-la.<br/>
      Caso queira, voce pode definir uma data de expiração para sua chave, quando chegar tal data, precisará 
      incluir uma chave nova.<br/> 

  8. Verificando se tudo funciona corretamente <br />

      Para saber de sua chave foi adicionada com sucesso, abra seu terminal e digite o seguinte comando (não esqueça de trocar "seu_email"):


                                    ssh -T seu_email@bancobmg.com.br
                                                  ou
                                    ssh -T git@gitlab.bancobmg.com.br


A primeira vez que estiver conectando ao GitLab via SSH, você vai ser perguntado para verificar a autenticidade do host do GitLab que você está se conectando, sendo assim responda yes e pressione Enter.

Se tudo correu bem você verá uma mensagem de: Welcome to GitLab, @username!         

## Clonando o projeto e instalando o Robot Framework<br />

* Para testes que requerem acesso ao banco de dados, é necessária a instalação do Microsoft Visual C++ na versão 14.0 ou superior. Você pode obtê-la [aqui.](https://learn.microsoft.com/pt-br/cpp/windows/latest-supported-vc-redist?view=msvc-170). Ao acessar o site, faça o download baseado na arquitetura da sua máquina (64x ou 32x bits). Uma vez instalado, reinicie o seu dispositivo. 

*  Baixe e instale o Node.js. Você pode baixar a versão mais recente do Node.js [aqui.](https://nodejs.org/pt-br/download)

*  Baixe e instale a ultima versão do Python [aqui.](https://www.python.org/downloads/)

      
      Durante a instação se o seu sistema operacional for Windows, já marque a opção de inserir a variável no PATH <br/>  Caso seja MACOS inserir a variável de ambiente para seu python 
      
*   Clone o projeto para o diretório desejado 

                  git clone git@gitlab.bancobmg.com.br:digital/qa/automacao-meu-bmg.git

*   Instale o VSCode download [aqui](https://code.visualstudio.com/download)

                Adicione a extensão do Robot Framework Language Server ao seu VSCode

   *   Com o VSCode aberto, localize a pasta do projeto que você clonou, abra um terminal e execute o seguinte comando 


                                    Windows  pip install -r requirements.txt
                                    MACOS    pip3 install -r requirements.txt

## Instalando e configurando o Appium Server <br />
* Baixe e instale o Java. Você pode baixar o Java através de um arquivo zip [aqui](https://developers.redhat.com/products/openjdk/download). <br />

* Baixe e instale o Android Studio. Você pode baixar o Android Studio através desse link [aqui](https://developer.android.com/studio?gclid=CjwKCAjw7oeqBhBwEiwALyHLMxIpoF41IDCwjqJMqekvITFp9Ge4TCh1mgm44_1AelEh-kUmAgVclRoCuwUQAvD_BwE&gclsrc=aw.ds)<br/>

##  Windows

  Adicione a variável JAVA_HOME a suas váriaveis de ambiente

  Valor da variável: o caminho onde o JDK está localizado em sua máquina. <br/><br/> Por exemplo: `C:\Program Files\Java\jdk1.8.0_202\`    <br />
  Adicionar também no path: `%JAVA_HOME%\bin`  <br />


  Adicione as seguintes variáveis a suas váriaveis de ambiente <br/>
      Variável ANDROID_HOME . Aponta para a pasta onde o android SDK foi instalado.    <br />
      Nome da variável: ANDROID_HOME    <br />
Valor da variável: o caminho onde o SDK do android está localizado em sua máquina. Por exemplo: <br />`C:\Users\Username\AppData\Local\android\Sdk`    <br />

* Adicionar também no path:    <br />

  `%ANDROID_HOME%\platform-tools`

  `%ANDROID_HOME%\tools`

  `%ANDROID_HOME%\build-tools`

  `%ANDROID_HOME%\cmdline-tools`

  `%ANDROID_HOME%\emulator`
  <br />

## MacOS
  Exemplo de configuração de váriavel <br/>
  `export PATH="$PATH:$HOME/.rvm/bin"` <br/>
  `export PATH="$PATH:/Users/SEUUSER/documents/flutter/bin"`<br/>
  `export JAVA_HOME=$(/usr/libexec/java_home)` <br/>
  `export PATH="$PATH:/usr/local/bin"` <br/>
  `export PATH="$PATH:/usr/local/bin/python3"` <br/>
  `export PATH="$PATH:/usr/local/bin/python3/scripts"`  <br/>
  `export ANDROID_HOME=${HOME}/Library/Android/sdk` <br/>
  `export PATH="${ANDROID_HOME}/platform-tools:${ANDROID_HOME}/cmdline-tools:$PATH"` <br/>

* Appium server 

  Para baixar o Appium server [Clique aqui.](https://gitlab.bancobmg.com.br/bmg-qa/appium-mobile-tests#:~:text=Instalar%20Appium%20Server)
<br/>
* Appium Inspector 

Inspecionando elementos em apps iOS e Android.  [Clique aqui.](https://gitlab.bancobmg.com.br/digital/qa/automacao-meu-bmg/-/wikis/Configurar-o-Appium-inspector)
<br/>

### Startar o Appium Server    <br />

1. Abrir o programa **Appium Server GUI**   <br />
2. Clicar no botão **Start Server** <br/>
| ![BANCO BMG](https://th.bing.com/th/id/OIP.RC_0b7mMmFTcz3mV6Ej22gHaG6?pid=ImgDet&rs=1) | ![BANCO BMG](https://th.bing.com/th/id/OIP.9wyNNYGOlifdia3flh5PIAAAAA?pid=ImgDet&rs=1) |

### Executar a automação <br/>



`-d ../results` = diretório com o resultado dos testes (log, output e report). 
`-i CT-002`     = executa um CT referenciado com a TAG *CT-002*

````
 robot -d ../results login.robot
````
Para executar um cenário, informar o parâmetros -i e no nome da TAG do cenário. <br />

ex:
````
 robot -d ../results -i CT-002 Login.robot
````

Adicionar o parâmetro `-v ENV:DEV`   para executar no ambiente de Desenvolvimento
````
 robot -d ./results -i CT-001 -v ENV:DEV Features/Login.robot
````

### Possíveis problemas    <br />

Se no momento de executar o script de teste ocorrer o seguinte erro: <br />
> ValueError: Timeout value connect was <object object at 0x00000201B5F34B80>, but it must be an int, float or None.

Siga o passo-a-passo abaixo: <br />
1. Execute o comando **python.exe -m pip install --upgrade pip** para atualizar a versão do pip;
2. Execute o comando **pip install urllib3==1.26.16**;
3. E por fim execute o script de teste para validar a correção;


Se no momento de executar o script de teste ocorrer o seguinte erro: <br />
> No module named 'pkg_resources' Traceback (most recent call last): 

1. Execute o comando pip install setuptools 
2. E execute novamente o script de teste para validar a correção; 



## Documentação    <br />

[Readme RobotFramework Appium](https://github.com/serhatbolsu/robotframework-appiumlibrary#readme)

 [Appium Library](http://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)
