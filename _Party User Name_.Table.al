table 50017 "Party User Name"
{
    Caption = 'Party User Name';
    DataClassification = ToBeClassified;
    LookupPageID = "Party User Name List";
    Permissions = tabledata "Party User Name"=RIMD;

    fields
    {
        field(1; "Full Name"; Text[200])
        {
            Caption = 'Full Name';
        }
        field(2; "Address "; Text[200])
        {
            Caption = 'Address ';
        }
        field(3; "Phone No"; Code[10])
        {
            Caption = 'Phone No';
        }
        field(4; "PAN No."; Code[20])
        {
            Caption = 'PAN No.';
        }
        field(5; "Adhar No."; Code[20])
        {
            Caption = 'Adhar No.';
        }
        field(6; "Line No"; Integer)
        {
            Caption = 'Line No';
            AutoIncrement = true;
        }
    }
    keys
    {
        key(PK; "Full Name", "Line No", "PAN No.")
        {
            Clustered = true;
        }
    }
}
