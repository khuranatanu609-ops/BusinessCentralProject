tableextension 50012 PurInvHeader extends "Purch. Inv. Header"
{
    fields
    {
        field(50000; "PB Order Type"; Code[20])
        {
            Caption = 'Order Type';
            DataClassification = ToBeClassified;
            TableRelation = "Option Master".Code where(Type=const("PO Type"));
        }
        field(50002; Destination; Code[20])
        {
            Caption = 'Destination';
            DataClassification = ToBeClassified;
        }
        field(50003; Transportation; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Transportation Method"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Transporter Name"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "From Arrival"; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Broker Name"; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; Brokerage; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Delivery Terms"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,FOR,EXMIN,FOB,CIF';
            OptionMembers = "", FOR, EXMIN, FOB, CIF;
        }
        field(50014; "Ex.Invoice No."; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Control Sample"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Get Recipt No."; Code[20])
        {
        }
        field(50024; "Vendor Invoice Date"; Date)
        {
        }
        field(50029; Narration; Text[1000])
        {
            Caption = 'Narration';
            DataClassification = ToBeClassified;
        }
        field(50030; "Expence Vendor"; Decimal)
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
