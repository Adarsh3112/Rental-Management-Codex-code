page 50100 "REM Project List"
{
    PageType = List;
    SourceTable = "REM Project";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "REM Project Card";
    Caption = 'Real Estate Projects';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Default Template Code"; Rec."Default Template Code") { ApplicationArea = All; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; }
            }
        }
    }
}

page 50101 "REM Project Card"
{
    PageType = Card;
    SourceTable = "REM Project";
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Real Estate Project';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; }
            }
            group(Numbering)
            {
                field("Property Nos."; Rec."Property Nos.") { ApplicationArea = All; }
                field("Contract Nos."; Rec."Contract Nos.") { ApplicationArea = All; }
                field("Billing Schedule Nos."; Rec."Billing Schedule Nos.") { ApplicationArea = All; }
            }
            group(Defaults)
            {
                field("Default Bank Account No."; Rec."Default Bank Account No.") { ApplicationArea = All; }
                field("Default Payment Terms Code"; Rec."Default Payment Terms Code") { ApplicationArea = All; }
                field("Default Payment Method Code"; Rec."Default Payment Method Code") { ApplicationArea = All; }
                field("Default Template Code"; Rec."Default Template Code") { ApplicationArea = All; }
            }
            group(Accounting)
            {
                field("Rent G/L Account No."; Rec."Rent G/L Account No.") { ApplicationArea = All; }
                field("Tax Recharge G/L Account No."; Rec."Tax Recharge G/L Account No.") { ApplicationArea = All; }
                field("Fee G/L Account No."; Rec."Fee G/L Account No.") { ApplicationArea = All; }
                field("Deposit Liability Account No."; Rec."Deposit Liability Account No.") { ApplicationArea = All; }
            }
            part(Signatories; "REM Project Signatories")
            {
                ApplicationArea = All;
                SubPageLink = "Project No." = field("No.");
            }
        }
    }
}

page 50102 "REM Project Signatories"
{
    PageType = ListPart;
    SourceTable = "REM Project Signatory";
    ApplicationArea = All;
    Caption = 'Authorized Signatories';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.") { ApplicationArea = All; }
                field("Signatory Code"; Rec."Signatory Code") { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field(Role; Rec.Role) { ApplicationArea = All; }
                field("Required for Activation"; Rec."Required for Activation") { ApplicationArea = All; }
                field(Active; Rec.Active) { ApplicationArea = All; }
            }
        }
    }
}

page 50103 "REM Contract Templates"
{
    PageType = List;
    SourceTable = "REM Contract Template";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Rental Contract Templates';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Template Version"; Rec."Template Version") { ApplicationArea = All; }
                field("Mandatory Attachment"; Rec."Mandatory Attachment") { ApplicationArea = All; }
                field("Legal Review Required"; Rec."Legal Review Required") { ApplicationArea = All; }
                field(Active; Rec.Active) { ApplicationArea = All; }
            }
        }
    }
}

page 50104 "REM Property List"
{
    PageType = List;
    SourceTable = "REM Property";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "REM Property Card";
    Caption = 'Properties';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Project No."; Rec."Project No.") { ApplicationArea = All; }
                field("Property Type"; Rec."Property Type") { ApplicationArea = All; }
                field("Rental Status"; Rec."Rental Status") { ApplicationArea = All; }
                field(Address; Rec.Address) { ApplicationArea = All; }
                field(City; Rec.City) { ApplicationArea = All; }
                field("Area Sq. M."; Rec."Area Sq. M.") { ApplicationArea = All; }
                field("Annual IBI Amount"; Rec."Annual IBI Amount") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkAvailable)
            {
                Caption = 'Mark Available';
                Image = AvailableToPromise;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec."Rental Status" := Rec."Rental Status"::Available;
                    Rec.Modify(true);
                end;
            }
            action(MarkMaintenance)
            {
                Caption = 'Mark Maintenance';
                Image = ServiceTasks;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    Rec."Rental Status" := Rec."Rental Status"::Maintenance;
                    Rec.Modify(true);
                end;
            }
        }
    }
}

page 50105 "REM Property Card"
{
    PageType = Card;
    SourceTable = "REM Property";
    ApplicationArea = All;
    Caption = 'Property';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Project No."; Rec."Project No.") { ApplicationArea = All; }
                field("Property Type"; Rec."Property Type") { ApplicationArea = All; }
                field("Rental Status"; Rec."Rental Status") { ApplicationArea = All; }
                field(Blocked; Rec.Blocked) { ApplicationArea = All; }
            }
            group(Location)
            {
                field(Address; Rec.Address) { ApplicationArea = All; }
                field("Address 2"; Rec."Address 2") { ApplicationArea = All; }
                field(City; Rec.City) { ApplicationArea = All; }
                field("Post Code"; Rec."Post Code") { ApplicationArea = All; }
                field(County; Rec.County) { ApplicationArea = All; }
                field("Country/Region Code"; Rec."Country/Region Code") { ApplicationArea = All; }
            }
            group(Technical)
            {
                field("Area Sq. M."; Rec."Area Sq. M.") { ApplicationArea = All; }
                field("Usable Area Sq. M."; Rec."Usable Area Sq. M.") { ApplicationArea = All; }
                field(Rooms; Rec.Rooms) { ApplicationArea = All; }
                field("Technical Specs"; Rec."Technical Specs") { ApplicationArea = All; MultiLine = true; }
            }
            group(Legal)
            {
                field("Registry No."; Rec."Registry No.") { ApplicationArea = All; }
                field("Cadastral Reference"; Rec."Cadastral Reference") { ApplicationArea = All; }
                field("Legal Notes"; Rec."Legal Notes") { ApplicationArea = All; MultiLine = true; }
            }
            group(Valuation)
            {
                field("Appraisal Value"; Rec."Appraisal Value") { ApplicationArea = All; }
                field("Appraisal Date"; Rec."Appraisal Date") { ApplicationArea = All; }
                field("Annual IBI Amount"; Rec."Annual IBI Amount") { ApplicationArea = All; }
                field("IBI Last Updated"; Rec."IBI Last Updated") { ApplicationArea = All; }
            }
            group("Energy Certification")
            {
                field("Energy Rating"; Rec."Energy Rating") { ApplicationArea = All; }
                field("Energy Certificate No."; Rec."Energy Certificate No.") { ApplicationArea = All; }
                field("Energy Certificate Expiry"; Rec."Energy Certificate Expiry") { ApplicationArea = All; }
            }
        }
    }
}

page 50106 "REM Contract List"
{
    PageType = List;
    SourceTable = "REM Contract";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "REM Contract Card";
    Caption = 'Lease Contracts';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Project No."; Rec."Project No.") { ApplicationArea = All; }
                field("Primary Tenant No."; Rec."Primary Tenant No.") { ApplicationArea = All; }
                field("Primary Property No."; Rec."Primary Property No.") { ApplicationArea = All; }
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field("Base Rent"; Rec."Base Rent") { ApplicationArea = All; }
                field("Deposit Amount"; Rec."Deposit Amount") { ApplicationArea = All; }
            }
        }
    }
}

page 50107 "REM Contract Card"
{
    PageType = Card;
    SourceTable = "REM Contract";
    ApplicationArea = All;
    Caption = 'Lease Contract';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Project No."; Rec."Project No.") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; Editable = false; }
                field("Contract Template Code"; Rec."Contract Template Code") { ApplicationArea = All; }
            }
            group(Tenant)
            {
                field("Primary Tenant No."; Rec."Primary Tenant No.") { ApplicationArea = All; }
                field("Primary Tenant Name"; Rec."Primary Tenant Name") { ApplicationArea = All; }
                field("Payment Terms Code"; Rec."Payment Terms Code") { ApplicationArea = All; }
                field("Payment Method Code"; Rec."Payment Method Code") { ApplicationArea = All; }
            }
            group(Property)
            {
                field("Primary Property No."; Rec."Primary Property No.") { ApplicationArea = All; }
                field("Is Sublease"; Rec."Is Sublease") { ApplicationArea = All; }
                field("Parent Contract No."; Rec."Parent Contract No.") { ApplicationArea = All; }
                field("Sublease Area Sq. M."; Rec."Sublease Area Sq. M.") { ApplicationArea = All; }
            }
            group(Terms)
            {
                field("Start Date"; Rec."Start Date") { ApplicationArea = All; }
                field("End Date"; Rec."End Date") { ApplicationArea = All; }
                field("Base Rent"; Rec."Base Rent") { ApplicationArea = All; }
                field("Deposit Amount"; Rec."Deposit Amount") { ApplicationArea = All; }
                field("Deposit Holder"; Rec."Deposit Holder") { ApplicationArea = All; }
            }
            group(Signature)
            {
                field("Legal Review Complete"; Rec."Legal Review Complete") { ApplicationArea = All; }
                field("Required Signatories Approved"; Rec."Required Signatories Approved") { ApplicationArea = All; }
                field("Signed Date"; Rec."Signed Date") { ApplicationArea = All; }
            }
            group(Termination)
            {
                field("Termination Date"; Rec."Termination Date") { ApplicationArea = All; }
                field("Termination Reason"; Rec."Termination Reason") { ApplicationArea = All; MultiLine = true; }
            }
            part(Properties; "REM Contract Properties")
            {
                ApplicationArea = All;
                SubPageLink = "Contract No." = field("No.");
            }
            part(Tenants; "REM Contract Tenants")
            {
                ApplicationArea = All;
                SubPageLink = "Contract No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Activate)
            {
                Caption = 'Activate';
                Image = Approve;
                ApplicationArea = All;
                trigger OnAction()
                var
                    ContractMgt: Codeunit "REM Contract Mgt.";
                begin
                    ContractMgt.ActivateContract(Rec);
                end;
            }
            action(StartCancellation)
            {
                Caption = 'Start Cancellation';
                Image = Cancel;
                ApplicationArea = All;
                trigger OnAction()
                var
                    ContractMgt: Codeunit "REM Contract Mgt.";
                begin
                    ContractMgt.StartCancellation(Rec, Today(), Rec."Termination Reason");
                end;
            }
            action(Close)
            {
                Caption = 'Close';
                Image = Close;
                ApplicationArea = All;
                trigger OnAction()
                var
                    ContractMgt: Codeunit "REM Contract Mgt.";
                begin
                    ContractMgt.CloseContract(Rec);
                end;
            }
            action(GenerateRent)
            {
                Caption = 'Generate Rent Schedule';
                Image = CreateLinesFromJob;
                ApplicationArea = All;
                trigger OnAction()
                var
                    BillingMgt: Codeunit "REM Billing Mgt.";
                begin
                    BillingMgt.GenerateMonthlyRentSchedule(Rec, Rec."Start Date", Rec."End Date", false);
                end;
            }
            action(CreateInvoice)
            {
                Caption = 'Create Sales Invoice';
                Image = SalesInvoice;
                ApplicationArea = All;
                trigger OnAction()
                var
                    BillingMgt: Codeunit "REM Billing Mgt.";
                begin
                    BillingMgt.CreateSalesInvoices(Rec."No.", Today(), false);
                end;
            }
            action(PostDeposit)
            {
                Caption = 'Post Deposit';
                Image = PostedPayment;
                ApplicationArea = All;
                trigger OnAction()
                var
                    DepositMgt: Codeunit "REM Deposit Mgt.";
                begin
                    DepositMgt.PostInitialDeposit(Rec, Today());
                end;
            }
        }
    }
}

page 50108 "REM Contract Properties"
{
    PageType = ListPart;
    SourceTable = "REM Contract Property";
    ApplicationArea = All;
    Caption = 'Contract Properties';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.") { ApplicationArea = All; }
                field("Property No."; Rec."Property No.") { ApplicationArea = All; }
                field("Area Sq. M."; Rec."Area Sq. M.") { ApplicationArea = All; }
                field("Allocation Start Date"; Rec."Allocation Start Date") { ApplicationArea = All; }
                field("Allocation End Date"; Rec."Allocation End Date") { ApplicationArea = All; }
            }
        }
    }
}

page 50109 "REM Contract Tenants"
{
    PageType = ListPart;
    SourceTable = "REM Contract Tenant";
    ApplicationArea = All;
    Caption = 'Contract Tenants';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.") { ApplicationArea = All; }
                field("Tenant No."; Rec."Tenant No.") { ApplicationArea = All; }
                field("Tenant Name"; Rec."Tenant Name") { ApplicationArea = All; }
                field("Share %"; Rec."Share %") { ApplicationArea = All; }
                field("Primary Contact"; Rec."Primary Contact") { ApplicationArea = All; }
            }
        }
    }
}

page 50110 "REM Billing Concepts"
{
    PageType = List;
    SourceTable = "REM Billing Concept";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Rental Billing Concepts';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field("G/L Account No."; Rec."G/L Account No.") { ApplicationArea = All; }
                field("One-Time"; Rec."One-Time") { ApplicationArea = All; }
                field(Active; Rec.Active) { ApplicationArea = All; }
            }
        }
    }
}

page 50111 "REM Billing Schedule"
{
    PageType = List;
    SourceTable = "REM Billing Schedule";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Rental Billing Schedule';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Contract No."; Rec."Contract No.") { ApplicationArea = All; }
                field("Line No."; Rec."Line No.") { ApplicationArea = All; }
                field("Billing Date"; Rec."Billing Date") { ApplicationArea = All; }
                field("Period Start"; Rec."Period Start") { ApplicationArea = All; }
                field("Period End"; Rec."Period End") { ApplicationArea = All; }
                field("Concept Code"; Rec."Concept Code") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Amount; Rec.Amount) { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field("Sales Invoice No."; Rec."Sales Invoice No.") { ApplicationArea = All; }
                field("Posted Invoice No."; Rec."Posted Invoice No.") { ApplicationArea = All; }
                field("IBI Year"; Rec."IBI Year") { ApplicationArea = All; }
            }
        }
    }
}

page 50112 "REM Deposit Entries"
{
    PageType = List;
    SourceTable = "REM Deposit Entry";
    ApplicationArea = All;
    UsageCategory = History;
    Caption = 'Rental Deposit Entries';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; }
                field("Contract No."; Rec."Contract No.") { ApplicationArea = All; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; }
                field("Entry Type"; Rec."Entry Type") { ApplicationArea = All; }
                field(Amount; Rec.Amount) { ApplicationArea = All; }
                field("External Agency Code"; Rec."External Agency Code") { ApplicationArea = All; }
                field("Document No."; Rec."Document No.") { ApplicationArea = All; }
                field(Posted; Rec.Posted) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
            }
        }
    }
}

page 50113 "REM Audit Entries"
{
    PageType = List;
    SourceTable = "REM Audit Entry";
    ApplicationArea = All;
    UsageCategory = History;
    Caption = 'Rental Audit Entries';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; }
                field("Event Date-Time"; Rec."Event Date-Time") { ApplicationArea = All; }
                field("User ID"; Rec."User ID") { ApplicationArea = All; }
                field("Event Type"; Rec."Event Type") { ApplicationArea = All; }
                field("Source Table ID"; Rec."Source Table ID") { ApplicationArea = All; }
                field("Source No."; Rec."Source No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Old Value"; Rec."Old Value") { ApplicationArea = All; }
                field("New Value"; Rec."New Value") { ApplicationArea = All; }
            }
        }
    }
}
