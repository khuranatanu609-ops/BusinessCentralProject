table 50202 "Indent Line"
{
    DataClassification = ToBeClassified;
    DataCaptionFields = "Indent No.";
    Permissions = tabledata "Indent Line"=RIMD;

    fields
    {
        field(1; "Indent No."; Code[20])
        {
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(2; "Indent Line No."; Integer)
        {
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(3; "Indent Date"; Date)
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Indent Header"."Indent Date" WHERE("Indent No."=field("Indent No.")));
        }
        field(4; "Item List"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Item No.';
            TableRelation = IF(Type=CONST(" "))"Standard Text"
            ELSE IF(Type=CONST("G/L Account"))"G/L Account" where("Account Type"=const(Posting))
            ELSE IF(Type=CONST("Fixed Asset"))"Fixed Asset" WHERE(Blocked=CONST(false))
            ELSE IF(Type=CONST("Charge (Item)"))"Item Charge"
            ELSE IF(Type=CONST(Item))Item WHERE(Blocked=CONST(false))
            ELSE if(Type=const(Resource))Resource;

            trigger OnValidate()
            var
                myInt: Integer;
                Itemrec: Record Item;
                ILE: Record "Item Ledger Entry";
                IndentHdr: Record "Indent Header";
                GLAccRec: Record "G/L Account";
                ResourceRec: Record Resource;
                FARec: Record "Fixed Asset";
                ItemChargeRec: Record "Item Charge";
                FALedEntRec: Record "FA Ledger Entry";
            begin
                if IndentHdr.Get("Indent No.")then "Indent Date":=IndentHdr."Indent Date"
                else
                    "Indent Date":=0D;
                Itemrec.Reset();
                Itemrec.SetRange("No.", "Item List");
                if Itemrec.FindFirst()then begin
                    "Item Particulars":=Itemrec.Description;
                    "Unit of Measurment":=Itemrec."Base Unit of Measure";
                    "Inventory Posting Group":=Itemrec."Inventory Posting Group";
                //    "Quality To be Done" := Itemrec."Quality To Be Done";
                end;
                ILE.Reset();
                ILE.SetRange("Item No.", rec."Item List");
                if Location <> '' then ILE.SetRange("Location Code", Rec.Location);
                ILE.CalcSums(Quantity);
                rec."Current Stock":=ILE.Quantity;
                GLAccRec.Reset();
                GLAccRec.SetRange("No.", "Item List");
                if GLAccRec.FindFirst()then begin
                    "Item Particulars":=GLAccRec.Name;
                end;
                ResourceRec.Reset();
                ResourceRec.SetRange("No.", "Item List");
                if ResourceRec.FindFirst()then begin
                    "Item Particulars":=ResourceRec.Name;
                end;
                FARec.Reset();
                FARec.SetRange("No.", "Item List");
                if FARec.FindFirst()then begin
                    "Item Particulars":=FARec.Description;
                end;
                FALedEntRec.Reset();
                FALedEntRec.SetRange("FA No.", Rec."Item List");
                if FALedEntRec.FindFirst()then begin
                    FALedEntRec.CalcSums(Quantity);
                    rec."Current Stock":=FALedEntRec.Quantity;
                end;
                ItemChargeRec.Reset();
                ItemChargeRec.SetRange("No.", "Item List");
                if ItemChargeRec.FindFirst()then begin
                    "Item Particulars":=ItemChargeRec.Description;
                end;
            // Location := 'NHR1';
            end;
        }
        field(5; "Item Particulars"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(6; "Current Stock"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Requested Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Vendor No."; Code[20])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(9; Location; Code[20])
        {
            TableRelation = Location.Code;
            DataClassification = ToBeClassified;
        }
        field(10; "Unit of Measurment"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure".Code;
        }
        field(11; "Approx Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; Remarks; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(40; "PO Qty"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                if "PO Qty" > "Remaining Qty" then Error('PO Qty should not be more then Remaining Qty');
            end;
        }
        field(41; "Remaining Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(42; "Po Created Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50; "Po Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(60; "Inventory Posting Group"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(61; Type;Enum "Type")
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
                IndentHdr: Record "Indent Header";
            begin
                IndentHdr.Reset();
                IndentHdr.SetRange("Indent No.", Rec."Indent No.");
                if IndentHdr.FindFirst()then begin
                    if rec.Type = Rec.Type::"Fixed Asset" then IndentHdr.TestField(FA, true)
                    else
                        IndentHdr.TestField(FA, false)end;
            end;
        }
        field(100; "Approved Qty"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                "Remaining Qty":="Approved Qty";
            end;
        }
        field(102; "Approval Status"; Option)
        {
            OptionMembers = Open, "Pending Approval", Released;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Indent Header".Status where("Indent No."=field("Indent No.")));
        }
        // field(50002; "Quality To be Done"; Boolean)
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(103; "Approvar Remark"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(104; "Department For"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(110; Department; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Indent Header".Department where("Indent No."=field("Indent No.")));
            TableRelation = "Dimension Value".code WHERE("Global Dimension No."=CONST(2), Blocked=CONST(false), "Dimension Value Type"=const(Standard));
        }
    }
    keys
    {
        key(Key1; "Indent No.", "Indent line no.")
        {
            Clustered = true;
        }
    }
    var Indent_Header: Record "Indent Header";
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
