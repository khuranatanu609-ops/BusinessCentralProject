tableextension 50030 "Cust. Ledger Entry " extends "Cust. Ledger Entry"
{
    fields
    {
        field(50000; "Narration"; Text[1000])
        {
            Caption = 'Narration';
            DataClassification = ToBeClassified;
        }
    }
}
