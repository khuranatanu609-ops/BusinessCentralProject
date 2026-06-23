table 50021 "Bulk Purchase"
{
    Caption = 'Bulk Purchase';
    DataClassification = ToBeClassified;
    LookupPageId = "Bulk Mandi Purchase ";
    Permissions = tabledata "Bulk Purchase"=RIMD;

    fields
    {
        field(1; "line no"; Integer)
        {
            Caption = 'line no';
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Party No"; Code[20])
        {
            Caption = 'Party No';
            DataClassification = ToBeClassified;
        }
        field(3; "Party Name"; Text[100])
        {
            Caption = 'Party Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Item No"; Code[20])
        {
            Caption = 'Item No';
            DataClassification = ToBeClassified;
        }
        field(5; "Posting  Date"; Date)
        {
            Caption = 'Posting  Date';
            DataClassification = ToBeClassified;
        }
        field(6; "Purchase Invoice No"; Code[20])
        {
            Caption = 'Purchase Invoice No';
            DataClassification = ToBeClassified;
        }
        field(7; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
        }
        field(8; select; Boolean)
        {
            Caption = 'select';
            DataClassification = ToBeClassified;
        }
        field(9; Qty; Decimal)
        {
            Caption = 'Qty';
            DataClassification = ToBeClassified;
        }
        field(10; Rate; Decimal)
        {
            Caption = 'Rate';
            DataClassification = ToBeClassified;
        }
        field(11; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(12; bag; Decimal)
        {
            Caption = 'bag';
            DataClassification = ToBeClassified;
        }
        field(13; "PO NO"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "I-Form"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "line no")
        {
            Clustered = true;
        }
    }
}
