tableextension 50028 "Posted Gate entry Line Ext" extends "Posted Gate Entry Line" //OriginalId
{
    fields
    {
        field(50001; "Source No. 2"; Code[20])
        {
            Caption = 'Source No. 2';
            DataClassification = CustomerContent;
        }
        field(50002; "Source  Name"; Code[100])
        {
            Caption = 'Source Name';
            DataClassification = ToBeClassified;
        }
        field(50003; "TARE Weight"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
        field(50004; "Net Weight"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
        field(50005; "Gross Weight"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
    }
    trigger OnAfterInsert()
    var
        myInt: Integer;
    begin
        if("Net Weight" <> 0)then begin
            "Gross Weight":="Net Weight";
            Modify();
        end;
    end;
}
