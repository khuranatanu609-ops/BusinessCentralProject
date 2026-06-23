tableextension 50007 "Purch. Inv. Line" extends "Purch. Inv. Line"
{
    fields
    {
        field(50001; "Indent No."; Code[20])
        {
            Caption = 'Indent No.';
            DataClassification = ToBeClassified;
        }
        field(50002; "Select For Sauda"; Boolean)
        {
            Caption = 'Select For Sauda';
            DataClassification = ToBeClassified;
        }
        field(50003; "Sauda No."; Code[20])
        {
            Caption = 'Sauda No.';
            DataClassification = ToBeClassified;
        }
        field(50004; "Purchase Tolrence"; decimal)
        {
        }
        field(50005; "Calculate Tolrence"; Boolean)
        {
        }
        field(50006; "Quality Spec"; Code[20])
        {
        }
        field(50007; "Short Qty"; Decimal)
        {
        }
        field(50008; "Excess Qty"; Decimal)
        {
        }
        field(50020; "Qty After Tolrence"; Decimal)
        {
        }
        field(50021; "Bardana Weight"; Decimal)
        {
            Caption = 'Bardana Weight';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0: 3;
        }
        field(50023; "Farmer Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Mandi Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Contractor Name"; code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;
        }
        field(50070; "Recive Bag"; Decimal)
        {
        }
        field(50071; "Short Bag"; Decimal)
        {
        }
        field(50072; "Reject Bag"; Decimal)
        {
        }
        field(50073; "Qty in Bag"; Decimal)
        {
            Caption = 'Qty in Bag';
        }
        field(50074; "Reject Qty"; Decimal)
        {
            Caption = 'Reject Qty';
        }
        field(50075; "PO No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Purch. Rcpt. Header"."Order No." where("No."=field("Receipt No.")));
        }
    }
}
