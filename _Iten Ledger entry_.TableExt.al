tableextension 50079 "Iten Ledger entry" extends "Item Ledger Entry" //OriginalId
{
    fields
    {
        field(50001; "Unit Price"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Item Blocked"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = min(Item.Blocked where("No."=field("Item No.")));
            Editable = false;
        }
        field(50004; "Customer Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; Remark; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "PSI Temp"; Text[30])
        {
            CalcFormula = lookup("Value Entry"."Document No." where("Item Ledger Entry No."=field("Entry No.")));
            FieldClass = FlowField;
        }
        field(50007; "Correct Cost Amount (Actual)"; Decimal)
        {
            FieldClass = FlowField;
            Caption = 'Correct Cost Amount (Actual)';
            CalcFormula = sum("Value Entry"."Cost Amount (Actual)" where("Item Ledger Entry No."=field("Entry No."), "Item No."=field("Item No."), "Posting Date"=field("Posting Date")));
        }
        field(50008; "Unit Price (Calculated)"; Decimal)
        {
        }
        field(50009; "Purchase Order No"; Code[20])
        {
        }
        field(50010; "Purchase Order Qty"; Decimal)
        {
        }
    }
}
