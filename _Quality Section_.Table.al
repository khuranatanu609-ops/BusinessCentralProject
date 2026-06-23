table 50005 "Quality Section"
{
    Caption = 'Quality Section';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Quality Section"=RIMD;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Section Code"; Code[20])
        {
            Caption = 'Section Code';
            DataClassification = ToBeClassified;
            TableRelation = "Option Master".Code where(Type=const(QSec));

            trigger OnValidate()
            var
                OptionMaster: Record 50002;
            begin
                Clear(OptionMaster);
                if OptionMaster.Get(OptionMaster.Type::QSec, "Section Code")then "Section Name":=OptionMaster.Description
                else
                    "Section Name":='';
            end;
        }
        field(10; "Section Name"; Text[30])
        {
            Caption = 'Section Code';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Item No.", "Section Code")
        {
            Clustered = true;
        }
    }
}
