table 50012 "Posted Out. Gate. Item Line"
{
    DataClassification = ToBeClassified;
    Permissions = tabledata "Posted Out. Gate. Item Line"=RIMD;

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
        field(21; "Bag"; Decimal)
        {
            Caption = 'SO Pending Qty';
            Editable = false;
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
