tableextension 50047 "TDS Entry" extends "TDS Entry"
{
    fields
    {
        field(50000; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Entry"."Global Dimension 1 Code" where("G/L Account No."=field("Account No.")));
        }
    }
}
