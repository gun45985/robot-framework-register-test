*** Settings ***
Library         SeleniumLibrary
Resource        ../keywords/RegisterPageKeywords.robot
Resource        ../keywords/HomePageKeywords.robot
Variables       ../resources/config/config.yaml
Variables       ../resources/testdata/testdata.yaml
Suite Setup        Run Keywords    Open Browser    ${baseUrl}    chrome    AND    Maximize Browser Window
Suite Teardown     Close Browser


*** Test Cases ***
As a user, I want to register success with valid credential
    Given user navigates to register page
    When user fills and submits registration form with ${email} , ${name} , ${surname} , ${phone_number} and ${password}
    Then future skill should display home page and display message as "ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์"


