table 50022 "Expence Header"
{
    Caption = 'Expence Header';
    DataClassification = ToBeClassified;
    DataCaptionFields = "PO NO", "Vendor Name";

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'No';
        }
        field(2; "PO NO"; Code[20])
        {
            Caption = 'PO NO';
            DataClassification = ToBeClassified;
        }
        field(3; "Mandi No"; Code[20])
        {
            Caption = 'Mandi No';
            DataClassification = ToBeClassified;
        }
        field(4; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = ToBeClassified;
        }
        field(5; "Vendor No"; Code[20])
        {
            Caption = 'Vendor No';
            DataClassification = ToBeClassified;
        }
        field(6; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            DataClassification = ToBeClassified;
        }
        field(7; "Total Bags"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Total Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Total Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "PO NO", "Vendor No")
        {
            Clustered = true;
        }
    }
}
