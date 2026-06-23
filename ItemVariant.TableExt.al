tableextension 50019 ItemVariant extends "Item Variant"
{
    fields
    {
        field(50000; Weight; Decimal)
        {
            Caption = 'Weight';
            DataClassification = ToBeClassified;
        }
        field(50001; "Bardana Weight"; Decimal)
        {
            Caption = 'Bardana Weight';
            DecimalPlaces = 0: 5;
            DataClassification = ToBeClassified;
        }
    }
    trigger OnBeforeDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // UserSetup.Reset();
    // if UserSetup.Get(UserId) then begin
    //     if not (UserSetup."Delete Permison") then
    //         Error('You Do Not Have Permison');
    // end;
    end;
    trigger OnBeforeInsert()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // UserSetup.Reset();
    // if UserSetup.Get(UserId) then begin
    //     if not (UserSetup."Delete Permison") then
    //         Error('You Do Not Have Permison');
    // end;
    end;
}
