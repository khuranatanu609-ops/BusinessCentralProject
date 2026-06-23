tableextension 50070 "Prod. Order Component ext" extends "Prod. Order Component" //OriginalId
{
    fields
    {
        field(50001; "Quantity New"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Consuption"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
}
