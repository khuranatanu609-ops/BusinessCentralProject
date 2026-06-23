table 50023 "Expence Line"
{
    Caption = 'Expence Line';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Option"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "", Amount, Bag, QTY, "Fix on Bag", "Fix On Amount", "N/A";
        }
        field(4; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(5; "Total Amount"; Decimal)
        {
            Caption = 'Total Amount';
            FieldClass = FlowField;
            CalcFormula = sum("Expence Line".Amount);
        }
        field(6; "Per %"; Decimal)
        {
            Caption = 'Per %';
            DataClassification = ToBeClassified;
        }
        field(7; Line; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(8; "PO NO"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Vendor No"; Code[20])
        {
            Caption = 'Vendor No';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "PO NO", "Vendor No", Line)
        {
            Clustered = true;
        }
    }
}
