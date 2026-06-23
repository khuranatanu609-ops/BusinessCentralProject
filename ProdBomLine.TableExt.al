tableextension 50014 ProdBomLine extends "Production BOM Line"
{
    fields
    {
        field(50000; "Shorting Loss Qty"; Decimal)
        {
            Caption = 'Shorting Loss Qty';
            DecimalPlaces = 0: 5;
            DataClassification = ToBeClassified;
        }
        field(50001; "Cutting Loss Qty"; Decimal)
        {
            Caption = 'Cutting Loss Qty';
            DecimalPlaces = 0: 5;
            DataClassification = ToBeClassified;
        }
        field(50002; "Peeling Loss Qty"; Decimal)
        {
            Caption = 'Peeling Loss Qty';
            DecimalPlaces = 0: 5;
            DataClassification = ToBeClassified;
        }
        field(50003; "Any Other Loss Qty"; Decimal)
        {
            Caption = 'Any Other Loss Qty';
            DecimalPlaces = 0: 5;
            DataClassification = ToBeClassified;
        }
        field(50004; "Net Qty"; Decimal)
        {
            Caption = 'Net Qty';
            DecimalPlaces = 0: 5;
            DataClassification = ToBeClassified;
        }
    }
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
}
