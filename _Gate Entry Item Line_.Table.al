table 50007 "Gate Entry Item Line"
{
    Caption = 'Gate Entry Item Line';
    Permissions = tabledata "Gate Entry Item Line"=RIMD;

    fields
    {
        field(1; "Entry Type";Enum "Gate Entry Type")
        {
            Caption = 'Entry Type';
            DataClassification = CustomerContent;
        }
        field(2; "Gate Entry No."; Code[20])
        {
            Caption = 'Gate Entry No.';
            TableRelation = "Gate Entry Header"."No." where("Entry Type"=field("Entry Type"));
            DataClassification = CustomerContent;
        }
        field(3; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            DataClassification = CustomerContent;
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(8; "PO Document No."; Code[20])
        {
            Caption = 'PO Document No.';
            DataClassification = CustomerContent;
        }
        field(9; "PO Line No."; Integer)
        {
            Caption = 'PO Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
        }
        field(11; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(12; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No."=FIELD("Item No."));
        }
        field(19; "PO Qty"; Decimal)
        {
            Caption = 'PO Qty';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(20; "PO Pending Qty"; Decimal)
        {
            Caption = 'PO Pending Qty';
            Editable = true;
            DataClassification = CustomerContent;
        }
        field(21; "Receive Qty"; Decimal)
        {
            Caption = 'Receive Qty';
            DecimalPlaces = 0: 3;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                PGEIL: Record 50008;
                Item: record Item;
            //PGEIL.
            begin //22/12/23 AB start
                PGEIL.SetRange("PO Document No.", Rec."PO Document No.");
                PGEIL.SetRange("PO Line No.", Rec."PO Line No.");
                PGEIL.SetRange("Entry Type", PGEIL."Entry Type"::Inward);
                PGEIL.CalcSums("Receive Qty");
                PGEIL.CalcSums("Rejected Qty");
                if Item.Get("Item No.")then;
                if Item."Purchase Tolrence" <> 0 then begin
                    if(PGEIL."Receive Qty" + "Receive Qty") - PGEIL."Rejected Qty" > "PO Qty" + ("PO Qty" * Item."Purchase Tolrence") / 100 then //-PGEIL."Rejected Qty"  Add MJ 041124
 //  if PGEIL."Receive Qty" + "Receive Qty" < "PO Pending Qty" then//17/4/24
                        Error('You can not enter greater than PO');
                end
                else
                begin //comment 041124
                    if PGEIL."Receive Qty" + "Receive Qty" > "PO Qty" then Error('You can not enter greater than PO')end;
            end; //end
        }
        field(25; "Qty in Bag"; Decimal)
        {
            Caption = 'Qty in Bag';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                VendorRec: Record Vendor;
            begin
                if VendorRec.Get(rec."Vendor No.")then rec.Validate("Receive Qty", "Qty in Bag" * VendorRec."Per Pack Qty");
            // "Receive Qty" := "Qty in Bag" * VendorRec."Per Pack Qty";
            end;
        }
        field(50004; "Vendor No."; Code[20])
        {
        }
        field(50005; "Vendor Name"; Text[50])
        {
        }
        field(50006; "Quality Spec"; Code[20])
        {
        }
        field(50011; "Approved Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Rejected Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Pre Quality Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50015; "Post Quality Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Quality To be Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "Retuen Order To be Create"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "Vehicle No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Invoice/Challan No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "Invoice/Challan Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50030; "Unloading Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50031; "First Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50032; "Secoand Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50033; "Final Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50034; "Short Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50035; "Excess Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50036; "Unloading Qty In Bag"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry Type", "Gate Entry No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }
    var PurchHeader: Record "Purchase Header";
    SalesShipHeader: Record "Sales Shipment Header";
    TransHeader: Record "Transfer Header";
    SalesHeader: Record "Sales Header";
    ReturnShipHeader: Record "Return Shipment Header";
    TransShptHeader: Record "Transfer Shipment Header";
    GateEntryHeader: Record "Gate Entry Header";
    SourceTypeErr: Label 'Source Type must not be blank in %1 %2.', Comment = ' %1= FieldCaption("Line No."),  %2 = "Line No."';
}
