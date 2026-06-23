table 50006 "Brand Name"
{
    Caption = 'Brand Name';
    DataClassification = ToBeClassified;
    LookupPageId = "Brand Name ";
    Permissions = tabledata "Brand Name"=RIMD;

    fields
    {
        field(1; "Brank Code"; Code[20])
        {
            Caption = 'Brand Code';
            DataClassification = ToBeClassified;
        }
        field(2; "Brank Name"; text[100])
        {
            Caption = 'Brand Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Brank Code", "Line No")
        {
            Clustered = true;
        }
    }
}
