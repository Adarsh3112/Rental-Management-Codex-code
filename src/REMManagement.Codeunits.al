codeunit 50100 "REM Audit Mgt."
{
    procedure LogEvent(EventType: Enum "REM Audit Event Type"; SourceTableId: Integer; SourceNo: Code[20]; Description: Text[250]; OldValue: Text[250]; NewValue: Text[250])
    var
        AuditEntry: Record "REM Audit Entry";
    begin
        AuditEntry.Init();
        AuditEntry."Event Date-Time" := CurrentDateTime();
        AuditEntry."User ID" := CopyStr(UserId(), 1, MaxStrLen(AuditEntry."User ID"));
        AuditEntry."Event Type" := EventType;
        AuditEntry."Source Table ID" := SourceTableId;
        AuditEntry."Source No." := SourceNo;
        AuditEntry.Description := Description;
        AuditEntry."Old Value" := OldValue;
        AuditEntry."New Value" := NewValue;
        AuditEntry.Insert(true);
    end;
}

codeunit 50101 "REM Contract Mgt."
{
    procedure ValidateLegalReadiness(var Contract: Record "REM Contract")
    var
        ProjectSignatory: Record "REM Project Signatory";
        Template: Record "REM Contract Template";
    begin
        Contract.TestField("Project No.");
        Contract.TestField("Primary Tenant No.");
        Contract.TestField("Primary Property No.");
        Contract.TestField("Start Date");
        Contract.TestField("End Date");
        Contract.TestField("Base Rent");
        Contract.TestField("Contract Template Code");

        if not Template.Get(Contract."Contract Template Code") then
            Error('Contract template %1 does not exist.', Contract."Contract Template Code");
        if not Template.Active then
            Error('Contract template %1 is not active.', Contract."Contract Template Code");
        if Template."Legal Review Required" and not Contract."Legal Review Complete" then
            Error('Legal review must be complete before activation.');

        ProjectSignatory.SetRange("Project No.", Contract."Project No.");
        ProjectSignatory.SetRange("Required for Activation", true);
        ProjectSignatory.SetRange(Active, true);
        if ProjectSignatory.IsEmpty() then
            Error('At least one active required project signatory is required before activation.');

        if not Contract."Required Signatories Approved" then
            Error('Required signatories must be approved before activation.');
    end;

    procedure ActivateContract(var Contract: Record "REM Contract")
    var
        Property: Record "REM Property";
        ContractLine: Record "REM Contract Property";
        AuditMgt: Codeunit "REM Audit Mgt.";
    begin
        ValidateLegalReadiness(Contract);
        ValidateSublease(Contract);

        ContractLine.SetRange("Contract No.", Contract."No.");
        if ContractLine.IsEmpty() then
            AddPrimaryPropertyLine(Contract);

        Contract.Status := Contract.Status::Active;
        if Contract."Signed Date" = 0D then
            Contract."Signed Date" := Today();
        Contract.Modify(true);

        if Property.Get(Contract."Primary Property No.") then begin
            Property."Rental Status" := Property."Rental Status"::Leased;
            Property.Modify(true);
        end;

        AuditMgt.LogEvent(Enum::"REM Audit Event Type"::StatusChange, Database::"REM Contract", Contract."No.", 'Contract activated', '', Format(Contract.Status));
    end;

    procedure StartCancellation(var Contract: Record "REM Contract"; TerminationDate: Date; Reason: Text[250])
    var
        AuditMgt: Codeunit "REM Audit Mgt.";
    begin
        if not (Contract.Status in [Contract.Status::Active, Contract.Status::PendingSignature]) then
            Error('Only active or pending signature contracts can enter cancellation.');
        Contract."Termination Date" := TerminationDate;
        Contract."Termination Reason" := Reason;
        Contract.Status := Contract.Status::Cancellation;
        Contract.Modify(true);
        AuditMgt.LogEvent(Enum::"REM Audit Event Type"::StatusChange, Database::"REM Contract", Contract."No.", 'Contract cancellation started', '', Reason);
    end;

    procedure CloseContract(var Contract: Record "REM Contract")
    var
        Property: Record "REM Property";
        DepositEntry: Record "REM Deposit Entry";
        AuditMgt: Codeunit "REM Audit Mgt.";
    begin
        if not (Contract.Status in [Contract.Status::Active, Contract.Status::Cancellation]) then
            Error('Only active or cancellation contracts can be closed.');

        if Contract."Deposit Amount" <> 0 then begin
            DepositEntry.SetRange("Contract No.", Contract."No.");
            DepositEntry.SetRange("Entry Type", DepositEntry."Entry Type"::Settlement);
            if DepositEntry.IsEmpty() then
                Error('Deposit settlement is required before closing contract %1.', Contract."No.");
        end;

        Contract.Status := Contract.Status::Closed;
        Contract.Modify(true);

        if Property.Get(Contract."Primary Property No.") then begin
            Property."Rental Status" := Property."Rental Status"::Available;
            Property.Modify(true);
        end;

        AuditMgt.LogEvent(Enum::"REM Audit Event Type"::StatusChange, Database::"REM Contract", Contract."No.", 'Contract closed', '', Format(Contract.Status));
    end;

    procedure RenewContract(var Contract: Record "REM Contract"; NewContractNo: Code[20]; NewEndDate: Date; NewRent: Decimal)
    var
        NewContract: Record "REM Contract";
        AuditMgt: Codeunit "REM Audit Mgt.";
    begin
        Contract.TestField("No.");
        if NewContractNo = '' then
            Error('New Contract No. must be specified.');
        if NewContract.Get(NewContractNo) then
            Error('Contract %1 already exists.', NewContractNo);

        NewContract.Init();
        NewContract.TransferFields(Contract, false);
        NewContract."No." := NewContractNo;
        NewContract.Status := NewContract.Status::Draft;
        NewContract."Renewal Of Contract No." := Contract."No.";
        NewContract."End Date" := NewEndDate;
        NewContract."Base Rent" := NewRent;
        NewContract."Signed Date" := 0D;
        NewContract."Deposit Posted" := false;
        NewContract.Insert(true);

        AuditMgt.LogEvent(Enum::"REM Audit Event Type"::ContractChange, Database::"REM Contract", Contract."No.", 'Renewal contract created', '', NewContractNo);
    end;

    procedure ApplyRentUpdate(var Contract: Record "REM Contract"; EffectiveDate: Date; NewRent: Decimal; Reason: Text[100]; IndexationPct: Decimal)
    var
        RentHistory: Record "REM Rent History";
        AuditMgt: Codeunit "REM Audit Mgt.";
        OldRent: Decimal;
    begin
        if Contract.Status = Contract.Status::Closed then
            Error('Closed contracts cannot be updated.');
        Contract.TestField("No.");
        OldRent := Contract."Base Rent";
        Contract."Base Rent" := NewRent;
        Contract.Modify(true);

        RentHistory.Init();
        RentHistory."Contract No." := Contract."No.";
        RentHistory."Effective Date" := EffectiveDate;
        RentHistory."Old Rent" := OldRent;
        RentHistory."New Rent" := NewRent;
        RentHistory."Update Reason" := Reason;
        RentHistory."Indexation %" := IndexationPct;
        RentHistory.Insert(true);

        AuditMgt.LogEvent(Enum::"REM Audit Event Type"::ContractChange, Database::"REM Contract", Contract."No.", 'Rent updated', Format(OldRent), Format(NewRent));
    end;

    procedure ValidateSublease(Contract: Record "REM Contract")
    var
        ParentContract: Record "REM Contract";
        ChildContract: Record "REM Contract";
        TotalSubleasedArea: Decimal;
    begin
        if not Contract."Is Sublease" then
            exit;

        Contract.TestField("Parent Contract No.");
        if not ParentContract.Get(Contract."Parent Contract No.") then
            Error('Parent contract %1 does not exist.', Contract."Parent Contract No.");
        if ParentContract."Is Sublease" then
            Error('Sub-subleasing is not allowed.');

        ChildContract.SetRange("Parent Contract No.", Contract."Parent Contract No.");
        ChildContract.SetRange("Is Sublease", true);
        ChildContract.SetFilter("No.", '<>%1', Contract."No.");
        ChildContract.SetFilter(Status, '<>%1', ChildContract.Status::Closed);
        if ChildContract.FindSet() then
            repeat
                TotalSubleasedArea += ChildContract."Sublease Area Sq. M.";
            until ChildContract.Next() = 0;
        TotalSubleasedArea += Contract."Sublease Area Sq. M.";

        if TotalSubleasedArea > GetContractArea(ParentContract) then
            Error('Sublease area %1 exceeds parent contract available area %2.', TotalSubleasedArea, GetContractArea(ParentContract));
    end;

    local procedure AddPrimaryPropertyLine(Contract: Record "REM Contract")
    var
        ContractLine: Record "REM Contract Property";
        Property: Record "REM Property";
    begin
        ContractLine.Init();
        ContractLine."Contract No." := Contract."No.";
        ContractLine."Line No." := 10000;
        ContractLine."Property No." := Contract."Primary Property No.";
        ContractLine."Allocation Start Date" := Contract."Start Date";
        ContractLine."Allocation End Date" := Contract."End Date";
        if Property.Get(Contract."Primary Property No.") then
            ContractLine."Area Sq. M." := Property."Area Sq. M.";
        ContractLine.Insert(true);
    end;

    local procedure GetContractArea(Contract: Record "REM Contract"): Decimal
    var
        ContractLine: Record "REM Contract Property";
        TotalArea: Decimal;
    begin
        ContractLine.SetRange("Contract No.", Contract."No.");
        if ContractLine.FindSet() then
            repeat
                TotalArea += ContractLine."Area Sq. M.";
            until ContractLine.Next() = 0;
        if (TotalArea = 0) and (Contract."Sublease Area Sq. M." <> 0) then
            TotalArea := Contract."Sublease Area Sq. M.";
        exit(TotalArea);
    end;
}

codeunit 50102 "REM Billing Mgt."
{
    procedure GenerateMonthlyRentSchedule(var Contract: Record "REM Contract"; FromDate: Date; ToDate: Date; Simulate: Boolean)
    var
        Schedule: Record "REM Billing Schedule";
        LineNo: Integer;
        PeriodStart: Date;
        PeriodEnd: Date;
    begin
        Contract.TestField("No.");
        Contract.TestField("Base Rent");
        if FromDate = 0D then
            FromDate := Contract."Start Date";
        if ToDate = 0D then
            ToDate := Contract."End Date";
        if (FromDate = 0D) or (ToDate = 0D) then
            Error('A valid schedule date range is required.');

        LineNo := GetNextScheduleLineNo(Contract."No.");
        PeriodStart := FromDate;
        while PeriodStart <= ToDate do begin
            PeriodEnd := CalcDate('<CM>', PeriodStart);
            if PeriodEnd > ToDate then
                PeriodEnd := ToDate;

            Schedule.Init();
            Schedule."Contract No." := Contract."No.";
            Schedule."Line No." := LineNo;
            Schedule."Billing Date" := PeriodStart;
            Schedule."Period Start" := PeriodStart;
            Schedule."Period End" := PeriodEnd;
            Schedule."Concept Code" := 'RENT';
            Schedule.Description := 'Rent';
            Schedule.Amount := Contract."Base Rent";
            if Simulate then
                Schedule.Status := Schedule.Status::Simulated
            else
                Schedule.Status := Schedule.Status::Open;
            Schedule.Insert(true);

            LineNo += 10000;
            PeriodStart := CalcDate('<1M>', PeriodStart);
        end;
    end;

    procedure GenerateIBIRecharge(var Contract: Record "REM Contract"; IBIYear: Integer; Amount: Decimal; Simulate: Boolean)
    var
        Schedule: Record "REM Billing Schedule";
        LineNo: Integer;
    begin
        Contract.TestField("No.");
        if IBIYear = 0 then
            Error('IBI Year is required.');
        if Amount = 0 then
            Error('IBI amount must not be zero.');

        Schedule.SetRange("Contract No.", Contract."No.");
        Schedule.SetRange("Concept Code", 'IBI');
        Schedule.SetRange("IBI Year", IBIYear);
        Schedule.SetFilter(Status, '%1|%2', Schedule.Status::Open, Schedule.Status::Invoiced);
        if not Schedule.IsEmpty() then
            Error('IBI recharge for year %1 is already open or invoiced for contract %2.', IBIYear, Contract."No.");

        LineNo := GetNextScheduleLineNo(Contract."No.");
        Schedule.Init();
        Schedule."Contract No." := Contract."No.";
        Schedule."Line No." := LineNo;
        Schedule."Billing Date" := Today();
        Schedule."Period Start" := DMY2Date(1, 1, IBIYear);
        Schedule."Period End" := DMY2Date(31, 12, IBIYear);
        Schedule."Concept Code" := 'IBI';
        Schedule.Description := 'Property Tax / IBI Recharge';
        Schedule.Amount := Amount;
        Schedule."IBI Year" := IBIYear;
        if Simulate then
            Schedule.Status := Schedule.Status::Simulated;
        Schedule.Insert(true);
    end;

    procedure CreateSalesInvoices(ContractNo: Code[20]; PostingDate: Date; Simulate: Boolean)
    var
        Contract: Record "REM Contract";
        Schedule: Record "REM Billing Schedule";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LineNo: Integer;
    begin
        Contract.Get(ContractNo);
        Contract.TestField("Primary Tenant No.");
        if PostingDate = 0D then
            PostingDate := Today();

        Schedule.SetRange("Contract No.", ContractNo);
        Schedule.SetRange(Status, Schedule.Status::Open);
        if Schedule.IsEmpty() then
            Error('There are no open billing schedule lines for contract %1.', ContractNo);
        if Simulate then
            exit;

        SalesHeader.Init();
        SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.Validate("Sell-to Customer No.", Contract."Primary Tenant No.");
        SalesHeader.Validate("Posting Date", PostingDate);
        SalesHeader.Validate("Document Date", PostingDate);
        SalesHeader.Validate("Payment Terms Code", Contract."Payment Terms Code");
        SalesHeader.Validate("Payment Method Code", Contract."Payment Method Code");
        SalesHeader.Insert(true);

        LineNo := 10000;
        if Schedule.FindSet(true) then
            repeat
                SalesLine.Init();
                SalesLine.Validate("Document Type", SalesHeader."Document Type");
                SalesLine.Validate("Document No.", SalesHeader."No.");
                SalesLine."Line No." := LineNo;
                SalesLine.Validate(Type, SalesLine.Type::"G/L Account");
                SalesLine.Validate("No.", GetConceptGLAccount(Schedule."Concept Code", Contract."Project No."));
                SalesLine.Validate(Description, Schedule.Description);
                SalesLine.Validate(Quantity, 1);
                SalesLine.Validate("Unit Price", Schedule.Amount);
                SalesLine.Insert(true);

                Schedule.Status := Schedule.Status::Invoiced;
                Schedule."Sales Invoice No." := SalesHeader."No.";
                Schedule.Modify(true);
                LineNo += 10000;
            until Schedule.Next() = 0;

        Contract."Last Billing Date" := PostingDate;
        Contract.Modify(true);
    end;

    local procedure GetNextScheduleLineNo(ContractNo: Code[20]): Integer
    var
        Schedule: Record "REM Billing Schedule";
    begin
        Schedule.SetRange("Contract No.", ContractNo);
        if Schedule.FindLast() then
            exit(Schedule."Line No." + 10000);
        exit(10000);
    end;

    local procedure GetConceptGLAccount(ConceptCode: Code[20]; ProjectNo: Code[20]): Code[20]
    var
        Concept: Record "REM Billing Concept";
        Project: Record "REM Project";
    begin
        if Concept.Get(ConceptCode) and (Concept."G/L Account No." <> '') then
            exit(Concept."G/L Account No.");
        if Project.Get(ProjectNo) then begin
            case Concept.Type of
                Concept.Type::TaxIBI:
                    if Project."Tax Recharge G/L Account No." <> '' then
                        exit(Project."Tax Recharge G/L Account No.");
                Concept.Type::Fee, Concept.Type::OneTime:
                    if Project."Fee G/L Account No." <> '' then
                        exit(Project."Fee G/L Account No.");
            end;
            if Project."Rent G/L Account No." <> '' then
                exit(Project."Rent G/L Account No.");
        end;
        Error('A G/L account must be configured for billing concept %1 or project %2.', ConceptCode, ProjectNo);
    end;
}

codeunit 50103 "REM Deposit Mgt."
{
    procedure PostInitialDeposit(var Contract: Record "REM Contract"; PostingDate: Date)
    begin
        Contract.TestField("Deposit Amount");
        if Contract."Deposit Posted" then
            Error('Deposit is already posted for contract %1.', Contract."No.");
        CreateDepositEntry(Contract, PostingDate, Enum::"REM Deposit Entry Type"::InitialPosting, Contract."Deposit Amount", 'Initial deposit posting');
        Contract."Deposit Posted" := true;
        Contract.Modify(true);
    end;

    procedure TransferToExternalAgency(var Contract: Record "REM Contract"; PostingDate: Date; AgencyCode: Code[20])
    begin
        Contract.TestField("Deposit Posted", true);
        if Contract."Deposit Holder" <> Contract."Deposit Holder"::ExternalAgency then
            Error('Contract %1 is not configured for external agency deposit holding.', Contract."No.");
        CreateDepositEntry(Contract, PostingDate, Enum::"REM Deposit Entry Type"::ExternalTransfer, -Contract."Deposit Amount", 'Transfer deposit to external agency');
    end;

    procedure SettleDeposit(var Contract: Record "REM Contract"; PostingDate: Date; SettlementAmount: Decimal; RefundAmount: Decimal)
    begin
        Contract.TestField("Deposit Posted", true);
        if SettlementAmount + RefundAmount <> Contract."Deposit Amount" then
            Error('Settlement plus refund must equal the deposit amount for contract %1.', Contract."No.");
        if SettlementAmount <> 0 then
            CreateDepositEntry(Contract, PostingDate, Enum::"REM Deposit Entry Type"::Settlement, -SettlementAmount, 'Deposit settlement');
        if RefundAmount <> 0 then
            CreateDepositEntry(Contract, PostingDate, Enum::"REM Deposit Entry Type"::Refund, -RefundAmount, 'Deposit refund');
    end;

    local procedure CreateDepositEntry(Contract: Record "REM Contract"; PostingDate: Date; EntryType: Enum "REM Deposit Entry Type"; Amount: Decimal; Description: Text[100])
    var
        DepositEntry: Record "REM Deposit Entry";
        AuditMgt: Codeunit "REM Audit Mgt.";
    begin
        if PostingDate = 0D then
            PostingDate := Today();
        DepositEntry.Init();
        DepositEntry."Contract No." := Contract."No.";
        DepositEntry."Posting Date" := PostingDate;
        DepositEntry."Entry Type" := EntryType;
        DepositEntry.Amount := Amount;
        DepositEntry.Description := Description;
        DepositEntry.Posted := true;
        DepositEntry.Insert(true);
        AuditMgt.LogEvent(Enum::"REM Audit Event Type"::Deposit, Database::"REM Contract", Contract."No.", Description, '', Format(Amount));
    end;
}
