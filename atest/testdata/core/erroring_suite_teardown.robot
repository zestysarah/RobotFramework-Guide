*** Settings ***
Suite Setup       Log    Suite setup executed
Suite Teardown    Non-Existing Keyword
Default Tags      tag1    tag2

*** Variables ***
${ERROR}    Parent suite teardown failed:\nNo keyword with name 'Non-Existing Keyword' found. Verify the keyword name and that required libraries or resource files are imported.

*** Test Cases ***
Test 1
    [Documentation]    FAIL ${ERROR}
    Log    This is executed normally
    My Keyword

Test 2
    [Documentation]    FAIL ${ERROR}
    Log    All tests pass here

*** Keywords ***
My Keyword
    Log    User keywords work normally
    No Operation
