tableextension 50057 "Gen. Journal Line Ext" extends "Gen. Journal Line" //OriginalId
{
    fields
    {
        // field(50001; "Balance Account Name"; Decimal)
        // {
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Gen. Journal Line"."Balance Account Name";
        // }
        field(50002; "Narration TWO"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Current Balance"; Decimal)
        {
        }
        field(50004; "Voucher Amount"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = sum("Gen. Journal Line"."Amount (LCY)");
        }
    }
    procedure GetCurrentBalance(Tabref: Record "Gen. Journal Line"): Decimal var
        VendorLedgEntry: Record "Vendor Ledger Entry";
        CustLedgEntry: Record "Cust. Ledger Entry";
        BankAcc: Record "Bank Account";
        CurrBalance: Decimal;
    begin
        CurrBalance:=0;
        case Tabref."Account Type" of Tabref."Account Type"::Vendor: begin
            VendorLedgEntry.Reset();
            VendorLedgEntry.SetRange("Vendor No.", Tabref."Account No.");
            VendorLedgEntry.SetRange(Open, true);
            VendorLedgEntry.SetFilter("Remaining Amt. (LCY)", '<>%1', 0);
            if VendorLedgEntry.FindSet()then repeat VendorLedgEntry.CalcFields("Remaining Amt. (LCY)");
                    CurrBalance+=VendorLedgEntry."Remaining Amt. (LCY)";
                until VendorLedgEntry.Next() = 0;
        end;
        Tabref."Account Type"::Customer: begin
            CustLedgEntry.Reset();
            CustLedgEntry.SetRange("Customer No.", Tabref."Account No.");
            CustLedgEntry.SetRange(Open, true);
            CustLedgEntry.SetFilter("Remaining Amt. (LCY)", '<>%1', 0);
            if CustLedgEntry.FindSet()then repeat CustLedgEntry.CalcFields("Remaining Amt. (LCY)");
                    CurrBalance+=CustLedgEntry."Remaining Amt. (LCY)";
                until CustLedgEntry.Next() = 0;
        end;
        Tabref."Account Type"::"Bank Account": begin
            if BankAcc.Get(Tabref."Account No.")then begin
                BankAcc.CalcFields("Balance (LCY)");
                CurrBalance:=BankAcc."Balance (LCY)";
            end;
        end;
        end;
        exit(CurrBalance);
    end;
    procedure GetFormattedAmount(Amount: Decimal): Text begin
        if Amount > 0 then exit(Format(Amount) + ' DR')
        else if Amount < 0 then exit(Format(-Amount) + ' CR')
            else
                exit('0.00');
    end;
}
