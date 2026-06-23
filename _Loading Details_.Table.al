table 50010 "Loading Details"
{
    Caption = 'Loading Details';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Loading Details"=RIMD;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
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
        //DataClassification = ToBeClassified;
        }
        field(7; "Variant Code"; Code[20])
        {
            Caption = 'Variant Code';
            DataClassification = CustomerContent;
            TableRelation = "Item Variant".Code WHERE("Item No."=FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVar: Record "Item Variant";
                OutWaGEIL: Record "Outward Gate Entry ItemLine";
            begin
                "Variant Wt.":=0;
                "Bardana Weight":=0;
                ItemVar.Reset();
                Clear(ItemVar);
                if ItemVar.Get("Item No.", "Variant Code")then begin
                    "Variant Wt.":=ItemVar.Weight;
                    "Bardana Weight":=ItemVar."Bardana Weight";
                end;
            // OutWaGEIL.Reset();
            // OutWaGEIL.SetRange("Entry Type", OutWaGEIL."Entry Type"::Outward);
            // //OutWaGEIL.SetRange("Document Line No.", Rec."Document Line No.");01/08/24 mjmj
            // OutWaGEIL.SetRange("Line No.", Rec."Line No.");
            // OutWaGEIL.SetRange("Item No.", Rec."Item No.");
            // OutWaGEIL.SetRange("SO Document No.", Rec."Document No.");
            // if OutWaGEIL.FindFirst() then
            //     repeat
            //         Rec."Gate Entry No." := OutWaGEIL."Gate Entry No.";
            //     until OutWaGEIL.Next() = 0;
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
        field(11; "Brand"; Boolean)
        {
            Caption = 'Brand';
            DataClassification = CustomerContent;
        }
        field(19; "No. Of Bag"; Decimal)
        {
            Caption = 'No. Of Bag';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                if not Brand then TestField("Variant Wt.");
                // Weight := "Variant Wt." * "No. Of Bag";//comment 15/03/24
                "Bardana Tot Weight":="Bardana Weight" * "No. Of Bag";
            end;
        }
        field(20; "Location Code"; Code[20])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        // trigger OnLookup()
        // var
        //     myInt: Integer;
        //     Location: Record Location;
        //     OutWaGEIL: Record "Outward Gate Entry ItemLine";
        // begin
        //     // Location.Reset();
        //     // if Page.RunModal(Page::"Location List", Location) = Action::LookupOK then
        //     //     validate("Location Code", Location.Code);
        // end;
        // trigger OnValidate()
        // var
        //     myInt: Integer;
        //     OutWaGEIL: Record "Outward Gate Entry ItemLine";
        // begin
        //     OutWaGEIL.Reset();
        //     // OutWaGEIL.SetRange("Entry Type", OutWaGEIL."Entry Type"::Outward);
        //     OutWaGEIL.SetRange("Document Line No.", Rec."Document Line No.");//01/08/24 MJ
        //     // OutWaGEIL.SetRange("Line No.", Rec."Document Line No.");
        //     OutWaGEIL.SetRange("Item No.", Rec."Item No.");
        //     OutWaGEIL.SetRange("SO Document No.", Rec."Document No.");
        //     // Message(OutWaGEIL.GetFilters);
        //     if OutWaGEIL.FindFirst() then
        //         repeat
        //             Rec."Gate Entry No." := OutWaGEIL."Gate Entry No.";
        //             Rec.Modify();
        //         until OutWaGEIL.Next() = 0;
        // end;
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
            Editable = false;
            DecimalPlaces = 0: 3;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                if Rec.Brand = true then Rec.Weight:=Rec."No. Of Bag" * Rec."Variant Wt."
                else
                    Rec.Weight:=Rec."Second Weight" - Rec."first Weight";
            end;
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
        //mj start 15/03/2024
        field(50062; "first Weight"; Decimal)
        {
            DecimalPlaces = 0: 3;
            DataClassification = ToBeClassified;
        }
        field(50063; "Second Weight"; Decimal)
        {
            DecimalPlaces = 0: 3;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                //Validate(, "Second Weight" - "first Weight");
                Validate(Weight, "Second Weight" - "first Weight");
            end;
        }
        //mj end 15/03/24
        field(50064; "Gate Entry No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50065; "Entry Type"; Option)
        {
            OptionMembers = Inward, Outward;
            OptionCaption = 'Inward,Outward';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Document Line No.", "Item No.", "Gate Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
}
