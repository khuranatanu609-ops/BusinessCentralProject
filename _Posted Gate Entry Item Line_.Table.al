table 50008 "Posted Gate Entry Item Line"
{
    Caption = 'Posted Gate Entry Item Line';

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
            TableRelation = "Unit of Measure".Code;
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
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(21; "Receive Qty"; Decimal)
        {
            Caption = 'Receive Qty';
            DecimalPlaces = 0: 3;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
            //  if rec."PO Pending Qty" >= rec."Receive Qty" then;
            end;
        }
        field(25; "Qty in Bag"; Decimal)
        {
            Caption = 'Qty in Bag';
            DataClassification = CustomerContent;
        }
        field(4; "Document Date"; Date)
        {
            Caption = 'Document Date';
            DataClassification = CustomerContent;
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
        field(50028; "Unloading To Be Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50029; "Unloading Done"; Decimal)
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

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                WeightCal end;
        }
        field(50032; "Secoand Weight"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                WeightCal();
            end;
        }
        field(50033; "Final Weight"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
            // if (Rec."First Weight" <> 0) and (Rec."Secoand Weight" <> 0) then
            //     WeightCal
            // else
            //     if "Final Weight" < "Receive Qty" then begin
            //         "Short Qty" := "Receive Qty" - "Final Weight" - "Rejected Qty";
            //         "Excess Weight" := 0;
            //     end else begin
            //         "Excess Weight" := "Final Weight" - "Receive Qty" - "Rejected Qty";
            //         "Short Qty" := 0;
            //     end;
            end;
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
        field(50040; "GRN Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50041; "Bardana Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0: 3;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                WeightCal end;
        }
        field(50050; "Include Bardana"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                WeightCal end;
        }
        field(50051; "Crop Year"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50070; "Recive Bag"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50071; "Short Bag"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                BillQuantity: Integer;
            begin
                TestField("Receive Qty");
                if rec."Receive Qty" <> 0 then begin
                    "Short Quantity":=((Rec."Receive Qty" / Rec."Qty in Bag") * rec."Short Bag");
                end;
                If Rec."Receive Qty" <> 0 then begin
                    Rec."Actual Quantity":=(Rec."Receive Qty" - Rec."Short Quantity" - Rec."Rejected Qty");
                end
                else
                    "Actual Quantity":=0;
            end;
        }
        field(50072; "Reject Bag"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                BillQuantity: Integer;
            begin
                TestField("Receive Qty");
                if rec."Receive Qty" <> 0 then begin
                    "Rejected Qty":=((Rec."Receive Qty" / Rec."Qty in Bag") * rec."Reject Bag");
                end;
                If Rec."Receive Qty" <> 0 then begin
                    Rec."Actual Quantity":=(Rec."Receive Qty" - Rec."Rejected Qty");
                end
                else
                    "Actual Quantity":=0;
            end;
        }
        field(50073; "Weight Slip No."; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50074; "Freight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        // field(50075; "RejectedQuantity"; Decimal)
        // {
        //     DataClassification = ToBeClassified;
        //     Editable = false;
        // }
        field(50076; "Actual Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50077; "Short Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50078; "Variant Code"; Code[20])
        {
        }
        field(50079; "Final Unloading Weight"; Decimal)
        {
        }
        field(50080; FOR; Boolean)
        {
        }
        field(50081; "Party Weight"; Decimal)
        {
        }
        field(50082; "Weight diff."; Decimal)
        {
        }
        field(50083; "LR/RR No."; Code[20])
        {
        }
        field(50084; "LR/RR Date"; Date)
        {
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
    local procedure WeightCal()
    var
        myInt: Integer;
    begin
        if rec."Entry Type" = rec."Entry Type"::Inward then begin
            if "Include Bardana" then "Final Weight":="First Weight" - "Secoand Weight" - "Bardana Weight"
            else
                "Final Weight":="First Weight" - "Secoand Weight";
            if "Final Weight" < "Receive Qty" then begin
                "Short Qty":="Receive Qty" - "Final Weight" - "Rejected Qty";
                "Excess Weight":=0;
            end
            else
            begin
                "Excess Weight":="Final Weight" - "Receive Qty" - "Rejected Qty";
                "Short Qty":=0;
            end;
        end;
    end;
}
