tableextension 50020 WareRecLine extends "Warehouse Receipt Line"
{
    fields
    {
        field(50007; "Short Qty"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Short Qty" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50008; "Excess Qty"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Excess Weight" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50009; "Unloading Qty"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Unloading Qty" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "Final Weight"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Final Weight" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "Approved Qty"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Approved Qty" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50012; "Rejected Qty"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Rejected Qty" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50013; "Short Quantity"; Decimal)
        {
            Editable = true;
        }
        field(50014; "Actual Quantity"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Final Weight" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50015; "Quality To be Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Bardana Weight"; Decimal)
        {
            CalcFormula = Sum("Posted Gate Entry Item Line"."Bardana Weight" WHERE("PO Document No."=FIELD("Source No."), "PO Line No."=FIELD("Source Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
            DecimalPlaces = 0: 3;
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
