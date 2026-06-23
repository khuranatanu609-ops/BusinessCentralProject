tableextension 50033 "Approvals Activities Cue" extends "Approvals Activities Cue"
{
    fields
    {
        field(50000; "Sales Orders - Pending"; Integer)
        {
            FieldClass = FlowField;
            AccessByPermission = TableData 110=R;
            CalcFormula = Count("Sales Header" WHERE("Document Type"=Const(Order), Status=Const("Pending Approval")));
            // CalcFormula = Count("Sales Header" WHERE("Document Type" = Const(Order),
            //                                           Status = Const("Pending Approval"),
            //                                           "Cancelled Order" = const(False),
            //                                           "Order Type" = FILTER(<> "Contract Order" & <> "Sample Order")
            //                                           ));
            Caption = 'Sales Orders - Released';
            Editable = false;
        }
    }
}
