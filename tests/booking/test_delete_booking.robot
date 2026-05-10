*** Settings ***
Library    RequestsLibrary
Library    Collections

Resource    ../../resources/keywords/booking_keywords.robot
Resource    ../../resources/keywords/auth_keywords.robot

Suite Setup    Setup Test Suite

*** Test Cases ***
Verify Delete Booking
    ${update_data}=   Create Booking Payload    John    Doe    150.00    false    2024-07-01    2024-07-10    Breakfast included
    ${token}=    Create Auth Token    admin    password123
    Set Global Variable    ${AUTH_TOKEN}    ${token}
    Log    Auth Token: ${AUTH_TOKEN}    console=yes
    Log    Created Booking ID: ${BOOKING_ID}    console=yes
    Delete Booking    ${BOOKING_ID}    ${AUTH_TOKEN}
    Get Booking By ID    ${BOOKING_ID}    404
    

 