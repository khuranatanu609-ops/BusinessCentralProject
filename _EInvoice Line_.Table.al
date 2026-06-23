Table 50020 "EInvoice Line"
{
    Permissions = tabledata "EInvoice Line"=RIMD;

    fields
    {
        field(3; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'Sales Invoice,Sales Cr Memo,Sales Shipment,Purchse Cr Memo,Import,Delivery Challan';
            OptionMembers = "Sales Invoice", "Sales Cr Memo", "Sales Shipment", "Purchse Cr Memo", "Import", "Delivery Challan";
        }
        field(6; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'Invoice,Credit Note,Debit Note,Import,Sales Shipment';
            OptionMembers = Invoice, "Credit Note", "Debit Note", "Import", "Sales Shipment";
        }
        field(7; "Document No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Document Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(9; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(20; Type; Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = ' ,G/L Account,Item,Resource,Fixed Asset,Charge (Item)';
            OptionMembers = " ", "G/L Account", Item, Resource, "Fixed Asset", "Charge (Item)";
        }
        field(21; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(22; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(23; "HSN Code"; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                HSNSAC: Record "HSN/SAC";
            begin
                IsService:=false;
                HSNSAC.Reset;
                HSNSAC.Get("GST Group Code", "HSN Code");
                if HSNSAC.Type = HSNSAC.Type::SAC then IsService:=true
                else
                    IsService:=false;
            end;
        }
        field(31; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0: 5;
            Editable = false;

            trigger OnValidate()
            var
                ItemLedgEntry: Record "Item Ledger Entry";
                SalesHeader2: Record "Sales Header";
                ReturnRcptLine: Record "Return Receipt Line";
            begin
            end;
        }
        field(32; "Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(33; Amount; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(35; "GST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(36; "Amount to Customer"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(37; "IGST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(38; "CGST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(39; "SGST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(40; "Other Charge Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(101; "Batch Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(102; "Bar Code"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(103; "Warrenty Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(104; "Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(105; "Unit of Measure Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(106; "GST Jurisdiction Type"; Option)
        {
            Caption = 'GST Jurisdiction Type';
            DataClassification = ToBeClassified;
            OptionCaption = 'Intrastate,Interstate';
            OptionMembers = Intrastate, Interstate;
        }
        field(107; "Description 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(108; GST; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(109; "GST Base Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(110; "Discount Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(111; "Free Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(112; "Cess Non Advol Val"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(113; "State Cess Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(114; "State Cess Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(115; "State Cess Non Advol Val"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(116; "Order Line Reference"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(117; "Orgin Country"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(118; "Cess Rate"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(119; "Cess Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(120; IsService; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(121; "GST Group Code"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "GST Group";
        }
    }
    keys
    {
        key(Key1; "Entry Type", "Document Type", "Document No.", "Document Line No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
}
