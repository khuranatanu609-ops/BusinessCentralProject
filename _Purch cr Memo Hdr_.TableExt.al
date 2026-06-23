tableextension 50022 "Purch cr Memo Hdr" extends "Purch. Cr. Memo Hdr." //OriginalId
{
    fields
    {
        field(50014; "Ex.Invoice No."; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Control Sample"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Vendor Invoice Date"; Date)
        {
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
