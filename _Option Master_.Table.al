table 50002 "Option Master"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Type; Option)
        {
            OptionCaption = 'Quality,QSec,PO Type';
            OptionMembers = "Quality", "QSec", "PO Type";
            DataClassification = ToBeClassified;
        }
        field(2; Code; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Description:=Code;
            end;
        }
        field(10; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Type, Code)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; Code, Description)
        {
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
