import re
import subprocess

class commands_utils:
    def get_app_package_name(self,caminho_apk):
        comando_aapt = ['aapt','dump', 'badging', caminho_apk]

        resultado = subprocess.run(comando_aapt,capture_output=True,text=True)

        if resultado.returncode == 0:
            padrao_package = r"package: name='([\w\.]+)'"

            match_package = re.search(padrao_package,resultado.stdout)

            if match_package:
                return match_package.group(1)
            else:
                print("Não foi possivel encontrar o appPackage")
        else:
            print("Erro ao executar o comando aapt")

        return None
    
    def get_app_activity(self,caminho_apk):
        comando_aapt = ['aapt','dump', 'badging', caminho_apk]

        resultado = subprocess.run(comando_aapt,capture_output=True,text=True)

        if resultado.returncode == 0:
            padrao_activity = r"launchable-activity: name='([\w\.]+)'"

            match_activity = re.search(padrao_activity,resultado.stdout)

            if match_activity:
                return match_activity.group(1)
            else:
                print("Não foi possivel encontrar o appActivity")
        else:
            print("Erro ao executar o comando aapt")

        return None
    
    







        

