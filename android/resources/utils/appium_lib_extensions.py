from robot.libraries.BuiltIn import BuiltIn
from appium import webdriver
from appium.webdriver.common.appiumby import AppiumBy
from AppiumLibrary import AppiumLibrary
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC

class appium_lib_extensions:

    def accept_alerts(self,labelButton,timeout=5):
        try:
            self.get_driver()._current_application().execute_script('mobile: alert', {
                'action': 'accept',
                'buttonLabel': labelButton
            })
        except Exception:
            print("Nenhum alerta presente na tela")

    def get_driver(self):
        print(BuiltIn().get_library_instance('AppiumLibrary'))
        return BuiltIn().get_library_instance('AppiumLibrary')
    
    def get_session_id(self):
        print(BuiltIn().get_library_instance('AppiumLibrary')._current_application().session_id)
        return BuiltIn().get_library_instance('AppiumLibrary')._current_application().session_id
    
    def do_swipe_by_percent(self, start_x, start_y, end_x, end_y, duration=1000):
        """
        Swipe from one percent of the screen to another percent, for an optional duration.
        Normal swipe fails to scale for different screen resolutions, this can be avoided using percent.

        Args:
         - start_x - x-percent at which to start
         - start_y - y-percent at which to start
         - end_x - x-percent distance from start_x at which to stop
         - end_y - y-percent distance from start_y at which to stop
         - duration - (optional) time to take the swipe, in ms.

        Usage:
        | Swipe By Percent | 90 | 50 | 10 | 50 | # Swipes screen from right to left. |

        _*NOTE: *_
        This also considers swipe acts different between iOS and android.
        """
        print(BuiltIn().get_library_instance('AppiumLibrary'))
        driver = BuiltIn().get_library_instance('AppiumLibrary')
        width = driver.get_window_width()
        height = driver.get_window_height()
        x_start = float(start_x) / 100 * width
        x_end = float(end_x) / 100 * width
        y_start = float(start_y) / 100 * height
        y_end = float(end_y) / 100 * height
        driver.swipe(x_start, y_start, x_end, y_end, duration)
            