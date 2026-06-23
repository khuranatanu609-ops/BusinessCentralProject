tableextension 50013 "Sales line " extends 37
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
        field(50010; "Order Date"; Date)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Order Date" where("No."=field("Document No.")));
        }
        field(50011; "Quantity 1"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Party Rate List"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Temp Quantity Shipped"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Brand Name "; Code[20])
        {
            Caption = 'Code';
            TableRelation = "Brand Name";
        }
        field(50015; "Rate Diff."; Decimal)
        {
        // TableRelation = "Brand Name";
        }
        field(50016; "Total Qty"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = sum("Sales Line".Quantity where("Document No." = field("Document No."), "No." = field("No."), "Line No." = field("Line No.")));
        }
        field(50017; "Total Bags"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = sum("Sales Line"."No Of BaG" where("Document No." = field("Document No."), "No." = field("No."), "Line No." = field("Line No.")));
        }
        field(50018; "Ship-to Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Brand Name 1"; Text[100])
        {
            Caption = 'Brand Name';
            DataClassification = ToBeClassified;
        }
        field(50020; "TARE Weight"; Decimal)
        {
            Caption = 'Tare Weight';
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
        field(50026; "Description 5"; Text[1000])
        {
            Caption = 'Description 5.';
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
        field(50034; "Ship-to Port Qty"; Decimal)
        {
            Caption = 'Ship-to Port Qty';
            FieldClass = FlowField;
            // CalcFormula = sum("Item Ledger Entry".Quantity where("Document No." = field("Document No.")));//"Item No." = field("No."), "Variant Code" = field("Variant Code"), Quantity = filter(> 0), "Location Code" = filter('KANDLA')));
            CalcFormula = sum("Item Ledger Entry".Quantity where("Document No."=field("Document No."), "Item No."=field("No."), "Variant Code"=field("Variant Code"), Quantity=filter(>0), "Location Code"=filter('KANDLA')));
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
        modify("Gross Weight")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            calctareweight();
        end;
        }
        modify("Location Code")
        {
        trigger OnAfterValidate()
        var
            UserSetup: Record "User Setup";
        begin
        end;
        }
        modify("Net Weight")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            calctareweight();
        end;
        }
    }
    trigger OnBeforeInsert()
    begin
    // rec.Type := rec.Type::Item;
    // rec.Modify();
    end;
    local procedure calctareweight()
    begin
        "TARE Weight":="Gross Weight" - "Net Weight";
    end;
}
