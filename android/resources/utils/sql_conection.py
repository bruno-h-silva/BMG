import oracledb
import yaml
import os

diretorio_atual = os.path.dirname(__file__)
arquivo_yaml = os.path.join(diretorio_atual, '../test_data/QA.yaml')

def execute_query(keyvalue):
    #Abertura do arquivo qa.yaml
    with open(arquivo_yaml, 'r', encoding='utf-8') as file:
        dados = yaml.safe_load(file)

    #Credenciais de acesso ao banco
    hostname= dados['database_var']['nome_do_host']
    database= dados['database_var']['base_de_dados']
    user= dados['database_var']['usuario']
    senha= dados['database_var']['palavra_passe']
    tbl_token= dados['database_var']['tables']['tbl_token']
    tbl_abt= dados['database_var']['tables']['tbl_abt']
    tbl_chv= dados['database_var']['tables']['tbl_chv']
    tbl_val= dados['database_var']['tables']['tbl_val']

    #String de conexão ao banco
    dsn = oracledb.makedsn(host=hostname,port=1521,service_name=database)
    connection = oracledb.connect(user=user, password=senha, dsn=dsn)

    #Chamada SQL
    try:
        cursor = connection.cursor()
        query = "SELECT "+tbl_token+" FROM "+tbl_abt+" WHERE "+tbl_chv+" = '"+keyvalue+"' AND "+tbl_val+" = 1"
        cursor.execute(query)
        resultados = cursor.fetchall()
        for linha in resultados:
            return(linha)
    except Exception as e:
        print('Erro: {e}')
    finally:
        cursor.close()
        connection.close()   