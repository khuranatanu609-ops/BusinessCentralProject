tableextension 50045 "Vendor Ledger Entry Ext" extends "Vendor Ledger Entry"
{
    fields
    {
        field(50000; "Group"; Code[20])
        {
            Caption = 'Group';
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor."Gen. Bus. Posting Group" where("No."=field("Vendor No.")));
        }
        field(50001; "Narration"; Text[1000])
        {
            DataClassification = ToBeClassified;
        }
    }
}
