*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Keywords ***
Create API Session
    Create Session    booking_api    https://restful-booker.herokuapp.com    verify=True


