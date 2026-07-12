*** Test Cases ***
Non Existing Implicit Keyword 1
    [Documentation]    FAIL No keyword with name 'No Keyword With This Name' found. Verify the keyword name and that required libraries or resource files are imported.
    No Keyword With This Name

Non Existing Implicit Keyword 2
    [Documentation]    FAIL No keyword with name 'this name is NOT altered' found. Verify the keyword name and that required libraries or resource files are imported.
    this name is NOT altered

Non Existing Explicit Keyword 1
    [Documentation]    FAIL No keyword with name 'BuiltIn.No Keyword With This Name' found. Verify the keyword name and that required libraries or resource files are imported.
    BuiltIn.No Operation
    BuiltIn.No Keyword With This Name

Non Existing Explicit Keyword 2
    [Documentation]    FAIL No keyword with name 'built in. ThisName is _not_ altered' found. Verify the keyword name and that required libraries or resource files are imported.
    built in . n o o PERA ti on
    built in. ThisName is _not_ altered

Non Existing Implicit In User Keyword
    [Documentation]    FAIL No keyword with name 'No Keyword With This Name' found. Verify the keyword name and that required libraries or resource files are imported.
    Non Existing Implicit In User Keyword

Non Existing Explicit In User Keyword
    [Documentation]    FAIL No keyword with name 'BuiltIn.No Keyword With This Name' found. Verify the keyword name and that required libraries or resource files are imported.
    Non Existing Explicit In User Keyword

Non Existing Library
    [Documentation]    FAIL No keyword with name 'NoSuchLib.No Operation' found. Verify the keyword name and that required libraries or resource files are imported.
    No Operation
    NoSuchLib.No Operation

*** Keywords ***
Non Existing Implicit In User Keyword
    No Keyword With This Name

Non Existing Explicit In User Keyword
    BuiltIn.No Keyword With This Name
