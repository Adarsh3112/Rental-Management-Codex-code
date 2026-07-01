enum 50100 "REM Property Type"
{
    Extensible = true;

    value(0; Apartment) { Caption = 'Apartment'; }
    value(1; Office) { Caption = 'Office'; }
    value(2; Retail) { Caption = 'Retail'; }
    value(3; Industrial) { Caption = 'Industrial'; }
    value(4; Land) { Caption = 'Land'; }
    value(5; Parking) { Caption = 'Parking'; }
    value(6; Other) { Caption = 'Other'; }
}

enum 50101 "REM Rental Status"
{
    Extensible = true;

    value(0; Available) { Caption = 'Available'; }
    value(1; Reserved) { Caption = 'Reserved'; }
    value(2; Leased) { Caption = 'Leased'; }
    value(3; Maintenance) { Caption = 'Maintenance'; }
    value(4; Blocked) { Caption = 'Blocked'; }
}

enum 50102 "REM Contract Status"
{
    Extensible = true;

    value(0; Draft) { Caption = 'Draft'; }
    value(1; PendingSignature) { Caption = 'Pending Signature'; }
    value(2; Active) { Caption = 'Active'; }
    value(3; Cancellation) { Caption = 'In Cancellation Process'; }
    value(4; Closed) { Caption = 'Historical / Closed'; }
}

enum 50103 "REM Deposit Holder"
{
    Extensible = true;

    value(0; Internal) { Caption = 'Internal Holding'; }
    value(1; ExternalAgency) { Caption = 'External Agency'; }
}

enum 50104 "REM Billing Status"
{
    Extensible = true;

    value(0; Open) { Caption = 'Open'; }
    value(1; Simulated) { Caption = 'Simulated'; }
    value(2; Invoiced) { Caption = 'Invoiced'; }
    value(3; Cancelled) { Caption = 'Cancelled'; }
}

enum 50105 "REM Billing Concept Type"
{
    Extensible = true;

    value(0; Rent) { Caption = 'Rent'; }
    value(1; TaxIBI) { Caption = 'Property Tax / IBI'; }
    value(2; Fee) { Caption = 'Fee'; }
    value(3; OneTime) { Caption = 'One-Time Charge'; }
}

enum 50106 "REM Deposit Entry Type"
{
    Extensible = true;

    value(0; InitialPosting) { Caption = 'Initial Posting'; }
    value(1; ExternalTransfer) { Caption = 'External Agency Transfer'; }
    value(2; Settlement) { Caption = 'Settlement'; }
    value(3; Refund) { Caption = 'Refund'; }
}

enum 50107 "REM Audit Event Type"
{
    Extensible = true;

    value(0; SetupChange) { Caption = 'Setup Change'; }
    value(1; ContractChange) { Caption = 'Contract Change'; }
    value(2; StatusChange) { Caption = 'Status Change'; }
    value(3; Billing) { Caption = 'Billing'; }
    value(4; Deposit) { Caption = 'Deposit'; }
    value(5; Compliance) { Caption = 'Compliance'; }
}
