table 50003 "Quality Specification"
{
    DataClassification = ToBeClassified;
    Permissions = tabledata "Quality Specification"=RIMD;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Section Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Option Master".Code where(Type=const(QSec));
        // trigger OnValidate()
        // var
        //     OptionMaster: Record 50002;
        // begin
        //     Clear(OptionMaster);
        //     if OptionMaster.Get(OptionMaster.Type::Quality, Code) then
        //         "Quality Specific" := OptionMaster.Description
        //     else
        //         "Quality Specific" := '';
        // end;
        }
        field(3; "Quality Specific"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Option Master".Code where(Type=const(Quality));

            trigger OnValidate()
            var
                OptionMaster: Record 50002;
            begin
                Clear(OptionMaster);
                if OptionMaster.Get(OptionMaster.Type::Quality, "Quality Specific")then "Quality Specific":=OptionMaster.Description
                else
                    "Quality Specific":='';
            end;
        }
        field(6; "Quality Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure".Code;
        }
        field(10; "Quality Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Range,Standard';
            OptionMembers = "Range", "Standard";
        }
        field(12; "Quality From"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Quality To"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Standard Value"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Item No.", "Section Code", "Quality Specific")
        {
            Clustered = true;
        }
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
