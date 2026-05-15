*** Settings ***
Library             SeleniumLibrary

*** Keywords ***
Open Application
    Open Browser    ${URL}    chrome
    ...             options=add_argument("--disable-blink-features=AutomationControlled");add_argument("--disable-save-password-bubble");add_experimental_option("prefs", {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False})
    Maximize Browser Window

Close Application
    Close Browser