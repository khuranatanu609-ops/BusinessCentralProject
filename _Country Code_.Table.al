table 50015 "Country Code"
{
    Caption = 'Country Code';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Country Code"=RIMD;

    fields
    {
        field(1; "Code"; Text[2])
        {
            Caption = 'Code';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; LineNo; Integer)
        {
            AutoIncrement = true;
        }
    }
    keys
    {
        key(PK; LineNo, "Code", Name)
        {
            Clustered = true;
        }
    }
}
