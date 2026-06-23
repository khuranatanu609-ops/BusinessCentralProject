tableextension 50027 "sales Credit memo Line" extends "Sales Cr.Memo Line" //OriginalId
{
    fields
    {
        field(50000; "Sales Tolrence"; decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Calculate Tolrence"; Boolean)
        {
        }
        field(50003; "TR WT"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "HS CODE"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "BAR CODE"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "Farmer Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Mandi Name"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Contractor Name"; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "No Of BaG"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Quantity 1"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
}
