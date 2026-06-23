table 50014 "Port Code Master"
{
    Caption = 'Port Code Master';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Port Code Master"=RIMD;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
    }
    keys
    {
        key(PK; "Code", Name, "Line No")
        {
            Clustered = true;
        }
    }
}
