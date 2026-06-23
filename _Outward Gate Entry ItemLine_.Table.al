table 50011 "Outward Gate Entry ItemLine"
{
    DataClassification = ToBeClassified;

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
        field(8; "SO Document No."; Code[20])
        {
            Caption = 'SO Document No.';
            DataClassification = CustomerContent;
        }
        field(9; "SO Line No."; Integer)
        {
            Caption = 'SO Line No.';
            DataClassification = CustomerContent;
        }
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Item: Record Item;
                SalesLine: Record 37;
            begin
                if Item.Get("Item No.")then begin
                    Description:=Item.Description;
                    "Unit of Measure Code":=Item."Base Unit of Measure";
                end;
                SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                SalesLine.SetRange("Document No.", "SO Document No.");
                SalesLine.SetRange("Line No.", "SO Line No.");
                if SalesLine.FindFirst()then begin
                    "SO Qty":=SalesLine.Quantity;
                    "Varient Code":=SalesLine."Variant Code";
                    "No Of Bag":=SalesLine."No Of BaG";
                end;
            end;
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
        field(19; "SO Qty"; Decimal)
        {
            Caption = 'SO Qty';
            Editable = false;
            DataClassification = CustomerContent;
        }
        field(20; "SO Pending Qty"; Decimal)
        {
            Caption = 'SO Pending Qty';
            Editable = false;
        }
        field(21; "No Of Bag"; Decimal)
        {
            Caption = 'SO Pending Qty';
            Editable = false;
        }
        field(22; "Varient Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry Type", "Gate Entry No.", "SO Document No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    // Add changes to field groups here
    }
    var myInt: Integer;
    trigger OnInsert()
    begin
    end;
    trigger OnModify()
    begin
    end;
    trigger OnDelete()
    begin
    end;
    trigger OnRename()
    begin
    end;
}
