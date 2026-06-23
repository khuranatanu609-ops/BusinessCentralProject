tableextension 50042 "Transfer Line" extends "Transfer Line"
{
    fields
    {
        field(50000; Bags; Decimal)
        {
            Caption = 'Bags';
            DataClassification = ToBeClassified;
        }
        field(50001; "Tare Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
}
