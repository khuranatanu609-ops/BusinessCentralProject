tableextension 50001 "GST rate" extends "GST Group" //OriginalId
{
    fields
    {
        field(50000; " PP GST Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "GST Rate"; Code[20])
        {
            Caption = 'GST Rate';
            DataClassification = ToBeClassified;
        }
    }
}
