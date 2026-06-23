tableextension 50044 "Transfer Receipt Line" extends "Transfer Receipt Line"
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
