*** Settings ***
Library    RequestsLibrary
Library    Collections

Resource    ../../resources/common/api_session.robot
Resource    ../../resources/keywords/booking_keywords.robot
Resource    ../../resources/keywords/auth_keywords.robot

*** Variables ***


*** Test Cases ***
Booking E2E Test
    [Documentation]    This test case performs an end-to-end test of the booking API.
    Create API Session
    ${token}=    Create Auth Token    admin    password123
    Log    Auth Token: ${token}    console=yes
    Set Global Variable    ${AUTH_TOKEN}    ${token}
    Create Booking and Store ID
    Log    Created Booking ID: ${BOOKING_ID}    console=yes
    Get Booking By ID    ${BOOKING_ID}
    ${update_data}=   Create Booking Payload    John    Doe    150.00    false    2024-07-01    2024-07-10    Dinner included
    Update Booking    ${BOOKING_ID}    ${update_data}    ${AUTH_TOKEN}
    Delete Booking    ${BOOKING_ID}    ${AUTH_TOKEN}
    Get Booking By ID    ${BOOKING_ID}    404



  