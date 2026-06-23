tableextension 50050 "G/L Account" extends "G/L Account"
{
    fields
    {
        field(50001; "Net Change With Loc"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("G/L Entry".Amount WHERE("G/L Account No."=FIELD("No."), "G/L Account No."=FIELD(FILTER(Totaling)), "Business Unit Code"=FIELD("Business Unit Filter"), "Global Dimension 1 Code"=FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code"=FIELD("Global Dimension 2 Filter"), "Posting Date"=FIELD("Date Filter"), "Dimension Set ID"=FIELD("Dimension Set ID Filter")));
            Caption = 'Net Change With Loc';
            Editable = false;
            FieldClass = FlowField;
        }
        field(52023; "Balance Sheet Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Branch / Divisions,Capital Account,Reserves & Surplus,Current Assets,Bank Accounts,Cash-in-hand,Deposits (Asset),Loans & Advances (Asset),Stock-in-hand,Sundry Debtors,Current Liabilities,Duties & Taxes,Provisions,Sundry Creditors,Direct Expenses,Direct Incomes,Fixed Assets,Indirect Expenses,Indirect Incomes,Investments,Loans (Liability),Bank OD A/c,Secured Loans,Unsecured Loans,Misc. Expenses (ASSET),Purchase Accounts,Sales Accounts,Suspense A/c,Advances Tax,Export INCENTIVE RECEIVABLE,GRATUITY RECEIVABLE,INTEREST RECEIVABLE,Other';
            OptionMembers = " ", "Branch / Divisions", "Capital Account", "Reserves & Surplus", "Current Assets", "Bank Accounts", "Cash-in-hand", "Deposits (Asset)", "Loans & Advances (Asset)", "Stock-in-hand", "Sundry Debtors", "Current Liabilities", "Duties & Taxes", Provisions, "Sundry Creditors", "Direct Expenses", "Direct Incomes", "Fixed Assets", "Indirect Expenses", "Indirect Incomes", Investments, "Loans (Liability)", "Bank OD A/c", "Secured Loans", "Unsecured Loans", "Misc. Expenses (ASSET)", "Purchase Accounts", "Sales Accounts", "Suspense A/c", "Advances Tax", "Export INCENTIVE RECEIVABLE", "GRATUITY RECEIVABLE", "INTEREST RECEIVABLE", Other;

            trigger OnValidate()
            begin
                //UserSetup.AdminOnly;
                if "Balance Sheet Type" in["balance sheet type"::"Capital Account", "balance sheet type"::"Reserves & Surplus", "balance sheet type"::"Current Liabilities", "balance sheet type"::"Duties & Taxes", "balance sheet type"::Provisions, "balance sheet type"::"Sundry Creditors", "balance sheet type"::"Loans (Liability)", "balance sheet type"::"Bank OD A/c", "balance sheet type"::"Secured Loans", "balance sheet type"::"Unsecured Loans"]then "Balance Type":="balance type"::Liabilities
                else if "Balance Sheet Type" in["balance sheet type"::"Branch / Divisions", "balance sheet type"::"Current Assets", "balance sheet type"::"Bank Accounts", "balance sheet type"::"Cash-in-hand", "balance sheet type"::"Deposits (Asset)", "balance sheet type"::"Loans & Advances (Asset)", "balance sheet type"::"Stock-in-hand", "balance sheet type"::"Sundry Debtors", "balance sheet type"::"Fixed Assets", "balance sheet type"::Investments]then "Balance Type":="balance type"::Assets
                    else if "Balance Sheet Type" in["balance sheet type"::"Direct Expenses", "balance sheet type"::"Indirect Expenses", "balance sheet type"::"Misc. Expenses (ASSET)", "balance sheet type"::"Purchase Accounts"]then "Balance Type":="balance type"::Expense
                        else if "Balance Sheet Type" in["balance sheet type"::"Direct Incomes", "balance sheet type"::"Indirect Incomes", "balance sheet type"::"Sales Accounts"]then "Balance Type":="balance type"::Income;
            end;
        }
        field(52024; "Balance Type";Enum "G/L Account Category")
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
            //UserSetup.AdminOnly;
            end;
        }
        field(52028; "Balance Sub Group"; Text[100])
        {
            CalcFormula = lookup("G/L Account Category".Description where("Entry No."=field("Account Subcategory Entry No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(52029; "LocationGSTNo."; Code[15])
        {
            FieldClass = FlowFilter;
        }
        field(58000; "PB BS Type"; Code[30])
        {
            Caption = 'BS Type';
            DataClassification = ToBeClassified;
            TableRelation = "PB Balace Sheet Detail".Code WHERE("Account Category"=field("Account Category"), "Parent Entry No."=const(0));
        }
    }
}
