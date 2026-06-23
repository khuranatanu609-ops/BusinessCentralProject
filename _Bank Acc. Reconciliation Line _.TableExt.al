tableextension 50049 "Bank Acc. Reconciliation Line " extends "Bank Acc. Reconciliation Line"
{
    fields
    {
        field(50000; "Description 2"; Text[500])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if StrLen("Description 2") > 100 then Description:=CopyStr("Description 2", 1, 100)
                else
                    Description:="Description 2";
                Rec.Modify();
            end;
        }
        field(50001; "Transaction  Code"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Bank Account Ledger Entry"."Bal. Account No." where("Bank Account No."=field("Bank Account No."), "Statement No."=field("Statement No."), "Statement Line No."=field("Statement Line No."), Open=const(True)));
        }
    }
}
