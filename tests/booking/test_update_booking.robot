*** Settings ***
Library    RequestsLibrary
Library    Collections

Resource    ../../resources/keywords/booking_keywords.robot
Resource    ../../resources/keywords/auth_keywords.robot

Suite Setup    Setup Test Suite

*** Test Cases ***
Update Booking With Valid Data
    [Documentation]    This test case verifies that a booking can be updated successfully with valid data.
    ${update_data}=   Create Booking Payload    John    Doe    150.00    false    2024-07-01    2024-07-10    Breakfast included
    ${token}=    Create Auth Token    admin    password123
    Set Global Variable    ${AUTH_TOKEN}    ${token}
    Log    Auth Token: ${AUTH_TOKEN}    console=yes
    Log    Created Booking ID: ${BOOKING_ID}    console=yes
    ${response}=    Update Booking    ${BOOKING_ID}    ${update_data}    ${AUTH_TOKEN}
    # Log    Response: ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    Should Be Equal As Strings    ${response.json()['firstname']}    John
    Should Be Equal As Strings    ${response.json()['lastname']}    Doe
    Should Be Equal As Strings    ${response.json()['depositpaid']}    False