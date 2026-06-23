table 50009 "Unloading Details"
{
    Caption = 'Unloading Details';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Unloading Details"=RIMD;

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
        field(6; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(7; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code WHERE("Item No."=FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVar: Record "Item Variant";
            begin
                "Variant Wt.":=0;
                "Bardana Weight":=0;
                ItemVar.Reset();
                Clear(ItemVar);
                if ItemVar.Get("Item No.", "Variant Code")then begin
                    "Variant Wt.":=ItemVar.Weight;
                    "Bardana Weight":=ItemVar."Bardana Weight";
                end;
            end;
        }
        field(9; "PO Line No."; Integer)
        {
            Caption = 'PO Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "PO No."; Code[20])
        {
            Caption = 'PO No.';
            DataClassification = CustomerContent;
        }
        field(19; "No. Of Bag"; Decimal)
        {
            Caption = 'No. Of Bag';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                myInt: Integer;
                PGEIL: Record 50008;
            begin
                MaxAllowedWeight:=Rec."Variant Wt." * Rec."No. Of Bag";
                TestField("Variant Wt.");
                // PGEIL.Reset();
                // PGEIL.SetRange("Gate Entry No.", Rec."Gate Entry No.");
                // PGEIL.SetRange("PO Document No.", Rec."PO No.");
                // PGEIL.SetRange("Document Line No.", Rec."PO Line No.");
                // PGEIL.SetRange("Entry Type", Rec."Entry Type");
                // if PGEIL.FindFirst() then
                //     Weight := PGEIL."Actual Quantity" - PGEIL."Short Qty";//lK
                MaxAllowedWeight1:=Rec."Variant Wt." * Rec."No. Of Bag";
                PGEIL.Reset();
                PGEIL.SetRange("Gate Entry No.", Rec."Gate Entry No.");
                PGEIL.SetRange("PO Document No.", Rec."PO No.");
                PGEIL.SetRange("Document Line No.", Rec."PO Line No.");
                PGEIL.SetRange("Entry Type", Rec."Entry Type");
                if PGEIL.FindFirst()then MaxAllowedWeight2:=PGEIL."Actual Quantity" - PGEIL."Short Qty"
                else
                    MaxAllowedWeight2:=MaxAllowedWeight1;
                if MaxAllowedWeight1 < MaxAllowedWeight2 then FinalMaxWeight:=MaxAllowedWeight1
                else
                    FinalMaxWeight:=MaxAllowedWeight2;
                Weight:=FinalMaxWeight;
                //Weight := "Variant Wt." * "No. Of Bag";
                "Bardana Tot Weight":="Bardana Weight" * "No. Of Bag";
            end; //lkeight" := "Bardana Weight" * "No. Of Bag";
        }
        field(20; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(21; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            DataClassification = CustomerContent;
            TableRelation = Bin.Code WHERE("Location Code"=FIELD("Location Code"));
        }
        field(50; "Variant Wt."; Decimal)
        {
            Caption = 'Variant Wt.';
            DataClassification = CustomerContent;
        }
        field(51; "Weight"; Decimal)
        {
            Caption = 'Weight';
            DataClassification = CustomerContent;
        }
        field(50060; "Bardana Weight"; Decimal)
        {
            Caption = 'Bardana Weight';
            DecimalPlaces = 0: 3;
            DataClassification = ToBeClassified;
        }
        field(50061; "Bardana Tot Weight"; Decimal)
        {
            Caption = 'Bardana Tot Weight';
            DecimalPlaces = 0: 3;
            DataClassification = ToBeClassified;
        }
        field(50062; "Unloading Supervisor"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50063; "Bardana Quality"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50064; "Shortage Bags"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50065; "Rejected Bags"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50066; "Remarks"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50067; "Total Bag"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gate Entry Item Line"."Recive Bag" where("Entry Type"=field("Entry Type"), "Gate Entry No."=field("Gate Entry No."), "Item No."=field("Item No."), "Line No."=field("Line No."), "PO Line No."=field("PO Line No."), "PO Document No."=field("PO No.")));
        }
        field(50068; "Total Quantity Recive"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gate Entry Item Line"."Final Weight" where("Entry Type"=field("Entry Type"), "Gate Entry No."=field("Gate Entry No."), "Item No."=field("Item No."), "Line No."=field("Line No."), "PO Line No."=field("PO Line No."), "PO Document No."=field("PO No.")));

            trigger OnValidate()
            var
                myInt: Integer;
            begin
            end;
        }
        field(50070; "Total Quantity Actual"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gate Entry Item Line"."Actual Quantity" where("Entry Type"=field("Entry Type"), "Gate Entry No."=field("Gate Entry No."), "Item No."=field("Item No."), "Line No."=field("Line No."), "PO Line No."=field("PO Line No."), "PO Document No."=field("PO No.")));

            trigger OnValidate()
            var
                myInt: Integer;
            begin
            end;
        }
        field(50069; "Calculated Weight"; Decimal)
        {
            DecimalPlaces = 0: 3;
        }
    }
    keys
    {
        key(Key1; "Entry Type", "Gate Entry No.", "Line No.", "Item No.", "Variant Code", "PO Line No.", "PO No.", "Document Line No.")
        {
            Clustered = true;
        }
    }
    var myInt: Integer;
    PGEIL: Record 50008;
    MaxAllowedWeight: Decimal;
    MaxAllowedWeight1: Decimal;
    MaxAllowedWeight2: Decimal;
    FinalMaxWeight: Decimal;
}
