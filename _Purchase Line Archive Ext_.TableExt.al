tableextension 50006 "Purchase Line Archive Ext" extends "Purchase Line Archive"
{
    fields
    {
        field(50000; "Indent No."; Code[20])
        {
            Caption = 'Indent No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase line"."Indent No." WHERE("Document No."=field("Document No.")));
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
