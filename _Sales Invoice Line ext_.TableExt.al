tableextension 50024 "Sales Invoice Line ext" extends "Sales Invoice Line" //OriginalId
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
        field(50010; "PO No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Header"."Order No." where("No."=field("Shipment No.")));
        }
        field(50011; "Quantity 1"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Brand Name "; Code[20])
        {
            TableRelation = "Brand Name";
        }
        field(50020; "TARE Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "Pack Code "; Code[20])
        {
        }
        field(50022; "Container No."; Code[30])
        {
            Caption = 'Container No.';
            DataClassification = ToBeClassified;
        }
        field(50025; "Description 3"; Text[250])
        {
            Caption = 'Description 3';
            DataClassification = ToBeClassified;
        }
        field(50026; "Description 4"; Text[250])
        {
            Caption = 'Description 4';
            DataClassification = ToBeClassified;
        }
        field(50027; "Description 5"; Text[1000])
        {
            Caption = 'Description 5';
            DataClassification = ToBeClassified;
        }
        field(50028; "Item Work Description"; Text[1000])
        {
            Caption = 'Item Work Description';
            DataClassification = ToBeClassified;
        }
        field(50029; "Ship-to Bags"; Decimal)
        {
            Caption = 'Ship-to Bags';
            DataClassification = ToBeClassified;
        }
        field(50030; "MT Rate"; Decimal)
        {
            Caption = 'MT Rate';
            DataClassification = ToBeClassified;
        }
        field(50031; "MT Weight"; Decimal)
        {
            Caption = 'MT Weight';
            DataClassification = ToBeClassified;
        }
        field(50032; "Report Variant Code"; Code[20])
        {
            Caption = 'Report Variant Code';
            DataClassification = ToBeClassified;
        // TableRelation = "Item Variant".Code;
        }
        field(50033; "Bag For Report"; Decimal)
        {
            Caption = 'Bag For Report';
            DataClassification = ToBeClassified;
        }
        field(50046; "Unit Price(LCY)"; Decimal)
        {
            Caption = 'Unit Price(LCY)';
            DataClassification = ToBeClassified;
        }
        field(50048; "Insurence Rate"; Decimal)
        {
            Caption = 'Insurence Rate';
            DataClassification = ToBeClassified;
        }
        field(50049; "Freight Rate"; Decimal)
        {
            Caption = 'Freight Rate';
            DataClassification = ToBeClassified;
        }
        field(50050; "Container Rate"; Decimal)
        {
            Caption = 'Container Rate';
            DataClassification = ToBeClassified;
        }
        field(50051; "Customer Rate"; Decimal)
        {
            Caption = 'Customer Rate';
            DataClassification = ToBeClassified;
        }
    }
}
