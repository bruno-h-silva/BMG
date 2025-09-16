import requests
from robot.libraries.BuiltIn import BuiltIn

def send_test_results_to_browserstack(session_id,user_,password):
    user = user_
    key = password
    url = f"https://api-cloud.browserstack.com/app-automate/sessions/{session_id}.json"

    headers = {
        "Content-Type": "application/json"
    }

    auth = (user, key)

    test_status = BuiltIn().get_variable_value("${TEST_STATUS}")
    test_reason = BuiltIn().get_variable_value("${TEST_MESSAGE}")

    test_status = 'failed' if test_status == 'FAIL' else 'passed' if test_status == 'PASS' else test_status



    payload = {
        "status": test_status,
        "reason": test_reason
    }

    response = requests.put(url, headers=headers, auth=auth, json=payload,verify=False)

    if response.status_code == 200:
        print("Requisição bem-sucedida.")
    else:
        print(f"Erro na requisição: {response.status_code} - {response.text}")


def send_keyword_results_to_browserstack(session_id,user_,password):
    user = user_
    key = password
    url = f"https://api-cloud.browserstack.com/app-automate/sessions/{session_id}.json"

    headers = {
        "Content-Type": "application/json"
    }

    auth = (user, key)

    test_status = BuiltIn().get_variable_value("${KEYWORD STATUS}")
    test_reason = BuiltIn().get_variable_value("${KEYWORD MESSAGE}")

    test_status = 'failed' if test_status == 'FAIL' else 'passed' if test_status == 'PASS' else test_status



    payload = {
        "status": test_status,
        "reason": test_reason
    }

    response = requests.put(url, headers=headers, auth=auth, json=payload,verify=False)

    if response.status_code == 200:
        print("Requisição bem-sucedida.")
    else:
        print(f"Erro na requisição: {response.status_code} - {response.text}")