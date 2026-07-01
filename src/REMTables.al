table 50100 "REM Project"
{
    Caption = 'Real Estate Project';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20]) { Caption = 'No.'; }
        field(2; Description; Text[100]) { Caption = 'Description'; }
        field(3; "Property Nos."; Code[20]) { Caption = 'Property Nos.'; TableRelation = "No. Series"; }
        field(4; "Contract Nos."; Code[20]) { Caption = 'Contract Nos.'; TableRelation = "No. Series"; }
        field(5; "Billing Schedule Nos."; Code[20]) { Caption = 'Billing Schedule Nos.'; TableRelation = "No. Series"; }
        field(6; "Default Bank Account No."; Code[20]) { Caption = 'Default Bank Account No.'; TableRelation = "Bank Account"; }
        field(7; "Default Payment Terms Code"; Code[10]) { Caption = 'Default Payment Terms Code'; TableRelation = "Payment Terms"; }
        field(8; "Default Payment Method Code"; Code[10]) { Caption = 'Default Payment Method Code'; TableRelation = "Payment Method"; }
        field(9; "Rent G/L Account No."; Code[20]) { Caption = 'Rent G/L Account No.'; TableRelation = "G/L Account"; }
        field(10; "Tax Recharge G/L Account No."; Code[20]) { Caption = 'Tax Recharge G/L Account No.'; TableRelation = "G/L Account"; }
        field(11; "Fee G/L Account No."; Code[20]) { Caption = 'Fee G/L Account No.'; TableRelation = "G/L Account"; }
        field(12; "Deposit Liability Account No."; Code[20]) { Caption = 'Deposit Liability Account No.'; TableRelation = "G/L Account"; }
        field(13; "Default Template Code"; Code[20]) { Caption = 'Default Template Code'; TableRelation = "REM Contract Template"; }
        field(14; Blocked; Boolean) { Caption = 'Blocked'; }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
    }
}

table 50101 "REM Contract Template"
{
    Caption = 'Rental Contract Template';
    DataClassification = CustomerContent;
    LookupPageId = "REM Contract Templates";
    DrillDownPageId = "REM Contract Templates";

    fields
    {
        field(1; Code; Code[20]) { Caption = 'Code'; }
        field(2; Description; Text[100]) { Caption = 'Description'; }
        field(3; "Template Version"; Code[20]) { Caption = 'Template Version'; }
        field(4; "Mandatory Attachment"; Boolean) { Caption = 'Mandatory Attachment'; }
        field(5; Active; Boolean) { Caption = 'Active'; InitValue = true; }
        field(6; "Legal Review Required"; Boolean) { Caption = 'Legal Review Required'; InitValue = true; }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
    }
}

table 50102 "REM Project Signatory"
{
    Caption = 'Project Authorized Signatory';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Project No."; Code[20]) { Caption = 'Project No.'; TableRelation = "REM Project"; }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Signatory Code"; Code[20]) { Caption = 'Signatory Code'; }
        field(4; Name; Text[100]) { Caption = 'Name'; }
        field(5; Role; Text[50]) { Caption = 'Role'; }
        field(6; "Required for Activation"; Boolean) { Caption = 'Required for Activation'; InitValue = true; }
        field(7; Active; Boolean) { Caption = 'Active'; InitValue = true; }
    }

    keys
    {
        key(PK; "Project No.", "Line No.") { Clustered = true; }
        key(Signatory; "Project No.", "Signatory Code") { }
    }
}

table 50103 "REM Property"
{
    Caption = 'Property';
    DataClassification = CustomerContent;
    LookupPageId = "REM Property List";
    DrillDownPageId = "REM Property List";

    fields
    {
        field(1; "No."; Code[20]) { Caption = 'No.'; }
        field(2; "Project No."; Code[20]) { Caption = 'Project No.'; TableRelation = "REM Project"; }
        field(3; "Property Type"; Enum "REM Property Type") { Caption = 'Property Type'; }
        field(4; "Rental Status"; Enum "REM Rental Status") { Caption = 'Rental Status'; InitValue = Available; }
        field(5; Address; Text[100]) { Caption = 'Address'; }
        field(6; "Address 2"; Text[50]) { Caption = 'Address 2'; }
        field(7; City; Text[30]) { Caption = 'City'; }
        field(8; "Post Code"; Code[20]) { Caption = 'Post Code'; }
        field(9; County; Text[30]) { Caption = 'County'; }
        field(10; "Country/Region Code"; Code[10]) { Caption = 'Country/Region Code'; TableRelation = "Country/Region"; }
        field(11; "Area Sq. M."; Decimal) { Caption = 'Area Sq. M.'; DecimalPlaces = 0 : 5; }
        field(12; "Usable Area Sq. M."; Decimal) { Caption = 'Usable Area Sq. M.'; DecimalPlaces = 0 : 5; }
        field(13; "Rooms"; Integer) { Caption = 'Rooms'; }
        field(14; "Technical Specs"; Text[250]) { Caption = 'Technical Specs'; }
        field(15; "Registry No."; Text[50]) { Caption = 'Registry No.'; }
        field(16; "Cadastral Reference"; Text[50]) { Caption = 'Cadastral Reference'; }
        field(17; "Legal Notes"; Text[250]) { Caption = 'Legal Notes'; }
        field(18; "Appraisal Value"; Decimal) { Caption = 'Appraisal Value'; AutoFormatType = 1; }
        field(19; "Appraisal Date"; Date) { Caption = 'Appraisal Date'; }
        field(20; "Energy Rating"; Code[10]) { Caption = 'Energy Rating'; }
        field(21; "Energy Certificate No."; Text[50]) { Caption = 'Energy Certificate No.'; }
        field(22; "Energy Certificate Expiry"; Date) { Caption = 'Energy Certificate Expiry'; }
        field(23; "Annual IBI Amount"; Decimal) { Caption = 'Annual IBI Amount'; AutoFormatType = 1; }
        field(24; "IBI Last Updated"; Date) { Caption = 'IBI Last Updated'; }
        field(25; Blocked; Boolean) { Caption = 'Blocked'; }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
        key(ProjectStatus; "Project No.", "Rental Status") { }
    }
}

table 50104 "REM Contract"
{
    Caption = 'Lease Contract';
    DataClassification = CustomerContent;
    LookupPageId = "REM Contract List";
    DrillDownPageId = "REM Contract List";

    fields
    {
        field(1; "No."; Code[20]) { Caption = 'No.'; }
        field(2; "Project No."; Code[20])
        {
            Caption = 'Project No.';
            TableRelation = "REM Project";
            trigger OnValidate()
            begin
                CheckCriticalEditable(FieldCaption("Project No."));
            end;
        }
        field(3; "Primary Tenant No."; Code[20])
        {
            Caption = 'Primary Tenant No.';
            TableRelation = Customer;
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                CheckCriticalEditable(FieldCaption("Primary Tenant No."));
                if Customer.Get("Primary Tenant No.") then
                    "Primary Tenant Name" := Customer.Name
                else
                    "Primary Tenant Name" := '';
            end;
        }
        field(4; "Primary Tenant Name"; Text[100]) { Caption = 'Primary Tenant Name'; Editable = false; }
        field(5; "Primary Property No."; Code[20])
        {
            Caption = 'Primary Property No.';
            TableRelation = "REM Property";
            trigger OnValidate()
            begin
                CheckCriticalEditable(FieldCaption("Primary Property No."));
            end;
        }
        field(6; "Start Date"; Date)
        {
            Caption = 'Start Date';
            trigger OnValidate()
            begin
                CheckCriticalEditable(FieldCaption("Start Date"));
                TestContractDates();
            end;
        }
        field(7; "End Date"; Date)
        {
            Caption = 'End Date';
            trigger OnValidate()
            begin
                CheckCriticalEditable(FieldCaption("End Date"));
                TestContractDates();
            end;
        }
        field(8; Status; Enum "REM Contract Status") { Caption = 'Status'; InitValue = Draft; }
        field(9; "Base Rent"; Decimal)
        {
            Caption = 'Base Rent';
            AutoFormatType = 1;
            trigger OnValidate()
            begin
                CheckCriticalEditable(FieldCaption("Base Rent"));
            end;
        }
        field(10; "Deposit Amount"; Decimal)
        {
            Caption = 'Deposit Amount';
            AutoFormatType = 1;
            trigger OnValidate()
            begin
                CheckCriticalEditable(FieldCaption("Deposit Amount"));
            end;
        }
        field(11; "Deposit Holder"; Enum "REM Deposit Holder") { Caption = 'Deposit Holder'; }
        field(12; "Payment Terms Code"; Code[10]) { Caption = 'Payment Terms Code'; TableRelation = "Payment Terms"; }
        field(13; "Payment Method Code"; Code[10]) { Caption = 'Payment Method Code'; TableRelation = "Payment Method"; }
        field(14; "Contract Template Code"; Code[20]) { Caption = 'Contract Template Code'; TableRelation = "REM Contract Template"; }
        field(15; "Legal Review Complete"; Boolean) { Caption = 'Legal Review Complete'; }
        field(16; "Signed Date"; Date) { Caption = 'Signed Date'; }
        field(17; "Required Signatories Approved"; Boolean) { Caption = 'Required Signatories Approved'; }
        field(18; "Parent Contract No."; Code[20]) { Caption = 'Parent Contract No.'; TableRelation = "REM Contract"; }
        field(19; "Is Sublease"; Boolean) { Caption = 'Is Sublease'; }
        field(20; "Sublease Area Sq. M."; Decimal) { Caption = 'Sublease Area Sq. M.'; DecimalPlaces = 0 : 5; }
        field(21; "Termination Date"; Date) { Caption = 'Termination Date'; }
        field(22; "Termination Reason"; Text[250]) { Caption = 'Termination Reason'; }
        field(23; "Renewal Of Contract No."; Code[20]) { Caption = 'Renewal Of Contract No.'; TableRelation = "REM Contract"; }
        field(24; "Last Billing Date"; Date) { Caption = 'Last Billing Date'; Editable = false; }
        field(25; "Deposit Posted"; Boolean) { Caption = 'Deposit Posted'; Editable = false; }
        field(26; "No. Series"; Code[20]) { Caption = 'No. Series'; TableRelation = "No. Series"; }
    }

    keys
    {
        key(PK; "No.") { Clustered = true; }
        key(ProjectTenant; "Project No.", "Primary Tenant No.") { }
        key(Parent; "Parent Contract No.") { }
    }

    trigger OnInsert()
    var
        Project: Record "REM Project";
    begin
        if ("Project No." <> '') and Project.Get("Project No.") then begin
            if "Payment Terms Code" = '' then
                "Payment Terms Code" := Project."Default Payment Terms Code";
            if "Payment Method Code" = '' then
                "Payment Method Code" := Project."Default Payment Method Code";
            if "Contract Template Code" = '' then
                "Contract Template Code" := Project."Default Template Code";
        end;
    end;

    local procedure CheckCriticalEditable(FieldName: Text)
    begin
        if IsTemporary() then
            exit;
        if (xRec."No." <> '') and (xRec.Status in [xRec.Status::Active, xRec.Status::Cancellation, xRec.Status::Closed]) then
            Error('You cannot change %1 after contract %2 is signed or active.', FieldName, "No.");
    end;

    local procedure TestContractDates()
    begin
        if ("Start Date" <> 0D) and ("End Date" <> 0D) and ("End Date" < "Start Date") then
            Error('End Date cannot be earlier than Start Date.');
    end;
}

table 50105 "REM Contract Property"
{
    Caption = 'Lease Contract Property';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Contract No."; Code[20]) { Caption = 'Contract No.'; TableRelation = "REM Contract"; }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Property No."; Code[20]) { Caption = 'Property No.'; TableRelation = "REM Property"; }
        field(4; "Area Sq. M."; Decimal) { Caption = 'Area Sq. M.'; DecimalPlaces = 0 : 5; }
        field(5; "Allocation Start Date"; Date) { Caption = 'Allocation Start Date'; }
        field(6; "Allocation End Date"; Date) { Caption = 'Allocation End Date'; }
    }

    keys
    {
        key(PK; "Contract No.", "Line No.") { Clustered = true; }
        key(PropertyDates; "Property No.", "Allocation Start Date", "Allocation End Date") { }
    }

    trigger OnInsert()
    begin
        ValidateNoOverbooking();
    end;

    trigger OnModify()
    begin
        ValidateNoOverbooking();
    end;

    local procedure ValidateNoOverbooking()
    var
        OtherLine: Record "REM Contract Property";
        OtherContract: Record "REM Contract";
    begin
        if "Property No." = '' then
            exit;

        OtherLine.SetRange("Property No.", "Property No.");
        OtherLine.SetFilter("Contract No.", '<>%1', "Contract No.");
        if OtherLine.FindSet() then
            repeat
                if OtherContract.Get(OtherLine."Contract No.") and (OtherContract.Status in [OtherContract.Status::Draft, OtherContract.Status::PendingSignature, OtherContract.Status::Active, OtherContract.Status::Cancellation]) then
                    if DatesOverlap("Allocation Start Date", "Allocation End Date", OtherLine."Allocation Start Date", OtherLine."Allocation End Date") then
                        Error('Property %1 is already allocated to contract %2 for an overlapping period.', "Property No.", OtherLine."Contract No.");
            until OtherLine.Next() = 0;
    end;

    local procedure DatesOverlap(Start1: Date; End1: Date; Start2: Date; End2: Date): Boolean
    begin
        if Start1 = 0D then
            Start1 := 00000101D;
        if Start2 = 0D then
            Start2 := 00000101D;
        if End1 = 0D then
            End1 := 99991231D;
        if End2 = 0D then
            End2 := 99991231D;
        exit((Start1 <= End2) and (Start2 <= End1));
    end;
}

table 50106 "REM Contract Tenant"
{
    Caption = 'Lease Contract Tenant';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Contract No."; Code[20]) { Caption = 'Contract No.'; TableRelation = "REM Contract"; }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Tenant No."; Code[20])
        {
            Caption = 'Tenant No.';
            TableRelation = Customer;
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if Customer.Get("Tenant No.") then
                    "Tenant Name" := Customer.Name
                else
                    "Tenant Name" := '';
            end;
        }
        field(4; "Tenant Name"; Text[100]) { Caption = 'Tenant Name'; Editable = false; }
        field(5; "Share %"; Decimal) { Caption = 'Share %'; DecimalPlaces = 0 : 5; MinValue = 0; MaxValue = 100; }
        field(6; "Primary Contact"; Boolean) { Caption = 'Primary Contact'; }
    }

    keys
    {
        key(PK; "Contract No.", "Line No.") { Clustered = true; }
    }

}

table 50107 "REM Billing Concept"
{
    Caption = 'Rental Billing Concept';
    DataClassification = CustomerContent;
    LookupPageId = "REM Billing Concepts";
    DrillDownPageId = "REM Billing Concepts";

    fields
    {
        field(1; Code; Code[20]) { Caption = 'Code'; }
        field(2; Description; Text[100]) { Caption = 'Description'; }
        field(3; Type; Enum "REM Billing Concept Type") { Caption = 'Type'; }
        field(4; "G/L Account No."; Code[20]) { Caption = 'G/L Account No.'; TableRelation = "G/L Account"; }
        field(5; "One-Time"; Boolean) { Caption = 'One-Time'; }
        field(6; Active; Boolean) { Caption = 'Active'; InitValue = true; }
    }

    keys
    {
        key(PK; Code) { Clustered = true; }
    }
}

table 50108 "REM Billing Schedule"
{
    Caption = 'Rental Billing Schedule';
    DataClassification = CustomerContent;
    LookupPageId = "REM Billing Schedule";
    DrillDownPageId = "REM Billing Schedule";

    fields
    {
        field(1; "Contract No."; Code[20]) { Caption = 'Contract No.'; TableRelation = "REM Contract"; }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Billing Date"; Date) { Caption = 'Billing Date'; }
        field(4; "Period Start"; Date) { Caption = 'Period Start'; }
        field(5; "Period End"; Date) { Caption = 'Period End'; }
        field(6; "Concept Code"; Code[20]) { Caption = 'Concept Code'; TableRelation = "REM Billing Concept"; }
        field(7; Description; Text[100]) { Caption = 'Description'; }
        field(8; Amount; Decimal) { Caption = 'Amount'; AutoFormatType = 1; }
        field(9; Status; Enum "REM Billing Status") { Caption = 'Status'; InitValue = Open; }
        field(10; "Sales Invoice No."; Code[20]) { Caption = 'Sales Invoice No.'; Editable = false; }
        field(11; "Posted Invoice No."; Code[20]) { Caption = 'Posted Invoice No.'; Editable = false; }
        field(12; "IBI Year"; Integer) { Caption = 'IBI Year'; }
    }

    keys
    {
        key(PK; "Contract No.", "Line No.") { Clustered = true; }
        key(DuplicateGuard; "Contract No.", "Concept Code", "Period Start", "Period End") { }
        key(StatusDate; Status, "Billing Date") { }
    }

    trigger OnInsert()
    begin
        PreventDuplicateBilling();
    end;

    trigger OnModify()
    begin
        PreventDuplicateBilling();
    end;

    local procedure PreventDuplicateBilling()
    var
        Schedule: Record "REM Billing Schedule";
    begin
        Schedule.SetRange("Contract No.", "Contract No.");
        Schedule.SetRange("Concept Code", "Concept Code");
        Schedule.SetRange("Period Start", "Period Start");
        Schedule.SetRange("Period End", "Period End");
        Schedule.SetFilter("Line No.", '<>%1', "Line No.");
        Schedule.SetFilter(Status, '<>%1', Schedule.Status::Cancelled);
        if not Schedule.IsEmpty() then
            Error('Billing already exists for contract %1, concept %2, and period %3..%4.', "Contract No.", "Concept Code", "Period Start", "Period End");
    end;
}

table 50109 "REM Deposit Entry"
{
    Caption = 'Rental Deposit Entry';
    DataClassification = CustomerContent;
    LookupPageId = "REM Deposit Entries";
    DrillDownPageId = "REM Deposit Entries";

    fields
    {
        field(1; "Entry No."; Integer) { Caption = 'Entry No.'; AutoIncrement = true; }
        field(2; "Contract No."; Code[20]) { Caption = 'Contract No.'; TableRelation = "REM Contract"; }
        field(3; "Posting Date"; Date) { Caption = 'Posting Date'; }
        field(4; "Entry Type"; Enum "REM Deposit Entry Type") { Caption = 'Entry Type'; }
        field(5; Amount; Decimal) { Caption = 'Amount'; AutoFormatType = 1; }
        field(6; "External Agency Code"; Code[20]) { Caption = 'External Agency Code'; }
        field(7; "Document No."; Code[20]) { Caption = 'Document No.'; }
        field(8; Posted; Boolean) { Caption = 'Posted'; }
        field(9; Description; Text[100]) { Caption = 'Description'; }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(Contract; "Contract No.", "Posting Date") { }
    }
}

table 50110 "REM Rent History"
{
    Caption = 'Rent and Tariff History';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer) { Caption = 'Entry No.'; AutoIncrement = true; }
        field(2; "Contract No."; Code[20]) { Caption = 'Contract No.'; TableRelation = "REM Contract"; }
        field(3; "Effective Date"; Date) { Caption = 'Effective Date'; }
        field(4; "Old Rent"; Decimal) { Caption = 'Old Rent'; AutoFormatType = 1; }
        field(5; "New Rent"; Decimal) { Caption = 'New Rent'; AutoFormatType = 1; }
        field(6; "Update Reason"; Text[100]) { Caption = 'Update Reason'; }
        field(7; "Indexation %"; Decimal) { Caption = 'Indexation %'; DecimalPlaces = 0 : 5; }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(ContractDate; "Contract No.", "Effective Date") { }
    }
}

table 50111 "REM Audit Entry"
{
    Caption = 'Rental Audit Entry';
    DataClassification = CustomerContent;
    LookupPageId = "REM Audit Entries";
    DrillDownPageId = "REM Audit Entries";

    fields
    {
        field(1; "Entry No."; Integer) { Caption = 'Entry No.'; AutoIncrement = true; }
        field(2; "Event Date-Time"; DateTime) { Caption = 'Event Date-Time'; }
        field(3; "User ID"; Code[50]) { Caption = 'User ID'; }
        field(4; "Event Type"; Enum "REM Audit Event Type") { Caption = 'Event Type'; }
        field(5; "Source Table ID"; Integer) { Caption = 'Source Table ID'; }
        field(6; "Source No."; Code[20]) { Caption = 'Source No.'; }
        field(7; Description; Text[250]) { Caption = 'Description'; }
        field(8; "Old Value"; Text[250]) { Caption = 'Old Value'; }
        field(9; "New Value"; Text[250]) { Caption = 'New Value'; }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(Source; "Source Table ID", "Source No.") { }
    }
}
