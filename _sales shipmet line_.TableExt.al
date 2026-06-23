tableextension 50026 "sales shipmet line" extends "Sales Shipment Line" //OriginalId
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
            TableRelation = Customer;
        }
        field(50009; "No Of BaG"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Quantity 1"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Brand Name "; Code[20])
        {
            Caption = 'Code';
            TableRelation = "Brand Name"."Brank Code";
        }
        field(50020; "TARE Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "Container No."; Code[30])
        {
            Caption = 'Container No.';
            DataClassification = ToBeClassified;
        }
        field(50024; "Description 3"; Text[250])
        {
            Caption = 'Description 3';
            DataClassification = ToBeClassified;
        }
        field(50025; "Description 4"; Text[250])
        {
            Caption = 'Description 4';
            DataClassification = ToBeClassified;
        }
        field(50026; "Description 5"; Text[250])
        {
            Caption = 'Description 5';
            DataClassification = ToBeClassified;
        }
        field(50027; "Item Work Description"; Text[1000])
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
        //  TableRelation = "Item Variant".Code;
        }
        field(50033; "Bag For Report"; Decimal)
        {
            Caption = 'Bag For Report';
            DataClassification = ToBeClassified;
        }
        field(50035; "Posting No."; Code[20])
        {
            Caption = 'Posting No.';
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Header"."posting No" where("No."=field("Document No.")));
        // trigger OnValidate()
        // var
        //     salesshipline: Record "Sales Shipment Line";
        // begin
        //     salesshipline.Reset();
        //     salesshipline.SetRange("Document No.", SalesShptHeader."No.");
        //     salesshipline.Validate("posting No", SalesShptHeader."posting No");
        // end;
        }
        field(50036; "Posted Invoice No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Invoice Line"."Document No." where("Shipment No."=field("Document No."), "Shipment Line No."=field("Line No.")));
        }
        field(50037; "Posted Invoice Item No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Invoice Line"."No." where("Shipment No."=field("Document No."), "Shipment Line No."=field("Line No.")));
        }
        field(50038; "Posted Invoice Quantity"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Sales Invoice Line".Quantity where("Shipment No."=field("Document No."), "Shipment Line No."=field("Line No.")));
        }
        field(50039; "Posted Invoice Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Sales Invoice Line".Amount where("Shipment No."=field("Document No."), "Shipment Line No."=field("Line No.")));
        }
        field(50040; "Posted Invoice Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = min("Sales Invoice Line"."Posting Date" where("Shipment No."=field("Document No."), "Shipment Line No."=field("Line No.")));
        }
        field(50041; "Posted Invoice Price"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Sales Invoice Line"."Unit Price" where("Shipment No."=field("Document No."), "Shipment Line No."=field("Line No.")));
        }
        field(50042; "Resolved Invoice No."; Code[20])
        {
        }
        field(50043; DirectInvoiceFilter; Boolean)
        {
        }
        field(50044; "LR No."; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Header"."LR/RR No." where("No."=field("Document No.")));
        }
        field(50045; "Name of Transport"; Code[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Header"."Name Of Transporter" where("No."=field("Document No.")));
        }
        field(50046; "Unit Price(LCY)"; Decimal)
        {
            Caption = 'Unit Price(LCY)';
            DataClassification = ToBeClassified;
        }
        field(50047; "R Brand"; Text[100])
        {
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
