tableextension 50037 "Location Ext" extends Location
{
    fields
    {
        field(50000; "Main Location"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
        }
        field(50001; "PO No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(50002; "Indent No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(50003; "PI No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(50004; "Transportor No.Series"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series".Code;
        }
        field(50011; "Bank Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account"."No.";
        }
        field(50030; "Transporter No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50031; "Transporter Name"; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(50032; "Transporter Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50100; "JW PAN No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50101; "JW GST No."; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(50102; "JW Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
        }
    }
    trigger OnDelete()
    var
    begin
    //  Error('You do not have permission.');
    end;
    trigger OnBeforeRename()
    var
    begin
    // if (UserId = 'INDIA\BCDEV4') or (UserId = 'INDIA\ABHIMANYU')
    // then begin
    // end else
    //     Error('You do not have permission Please Contact to ABHIMANYU.');
    end;
}
