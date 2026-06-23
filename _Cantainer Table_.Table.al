table 50016 "Cantainer Table"
{
    Caption = 'Container';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Cantainer Table"=RIMD;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Document Type";Enum "Sales Document Type")
        {
            Caption = 'Document Type';
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; "Container No."; Code[30])
        {
            Caption = 'Container No.';
        }
    }
    keys
    {
        key(PK; "Document Type", "Document No.", "Line No.", "Entry No.")
        {
            Clustered = true;
        }
    }
}
