tableextension 50046 "Item Journal line" extends "Item Journal Line" //OriginalId
{
    fields
    {
        field(50000; "Bag"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Current Stock"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; Remark; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Customer No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Customer Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Item No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Item Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; " Sales Order No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
}
