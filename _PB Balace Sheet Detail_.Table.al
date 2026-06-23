table 58000 "PB Balace Sheet Detail"
{
    Caption = 'Balace Sheet Details';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Account Category";Enum "G/L Account Category")
        {
            Caption = 'Account Category';
        }
        field(2; "Code"; Code[30])
        {
            Caption = 'Code';

            trigger OnValidate()
            var
                BSEntry: Record "PB Balace Sheet Detail";
            begin
            // BSEntry.Reset();
            // BSEntry.SetCurrentKey("Entry No.");
            // if BSEntry.FindLast() then
            //     "Entry No." := BSEntry."Entry No." + 1;
            end;
        }
        field(3; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(30; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(31; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(100; "Amount"; Decimal)
        {
            Caption = 'Amount';

            //FieldClass = FlowField;
            //CalcFormula = sum(g)
            trigger OnLookup()
            var
                GLAcc: Record "G/L Entry";
                GLPage: Page "General Ledger Entries";
            begin
                Clear(GLPage);
                GLAcc.Reset();
                GLAcc.SetRange(GLAcc."G/L Account No.", rec.Code);
                GLAcc.SetRange(GLAcc."Posting Date", Rec."Start Date", Rec."End Date");
                GLPage.SetTableView(GLAcc);
                GLPage.Run();
            end;
        }
        field(199; "Entry No."; Integer)
        {
            // AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(200; "Parent Entry No."; Integer)
        {
            Caption = 'Parent Entry No.';
        }
        field(201; "Sibling Sequence No."; Integer)
        {
            Caption = 'Sibling Sequence No.';
        }
        field(202; "Presentation Order"; Text[100])
        {
            Caption = 'Presentation Order';
        }
        field(203; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(204; "Has Children"; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = Exist("PB Balace Sheet Detail" where("Parent Entry No."=field("Entry No.")));
            Caption = 'Has Children';
        }
        field(500; "Parent Code"; Code[30])
        {
            Caption = 'Parent Code';
        }
        field(501; "Amount Calc Type"; Option)
        {
            Caption = 'Amount Calc Type';
            OptionMembers = "Net Change", "Opening", "Closing";
            OptionCaption = 'Net Change,Opening,Closing';
        }
        field(502; "Fields Type"; Code[250])
        {
            Caption = 'Fields Type';
            TableRelation = "PB Balace Sheet Detail".Code;
            ValidateTableRelation = false;
        }
        field(503; "Profit/Loss Expense Side Total"; Code[250])
        {
            Caption = 'Profit/Loss Expense Side Total';
        // TableRelation = "PB Balace Sheet Detail"."Entry No.";
        // ValidateTableRelation = false;
        // trigger OnLookup()
        // var
        //     BSList: Page "BS List";
        //     BSD: Record "PB Balace Sheet Detail";
        // begin
        //     BSD.Reset();
        //     if page.RunModal(51000, BSD) = action::LookupOK then begin
        //         //  page.
        //     end;
        // end;
        }
        field(504; "Profit/Loss Income Side Total"; Code[250])
        {
            Caption = 'Profit/Loss Income Side Total';
            TableRelation = "PB Balace Sheet Detail"."Entry No.";
            ValidateTableRelation = false;
        }
        field(505; "Sub Total Entry No."; Code[250])
        {
            Caption = 'Sub Total Entry No.';
            TableRelation = "PB Balace Sheet Detail"."Entry No.";
            ValidateTableRelation = false;
        }
        field(506; "Level 2 Page"; Boolean)
        {
            Caption = 'Level 2 Page';
        }
        field(507; "Hide"; Boolean)
        {
            Caption = 'Hide';
        }
        field(508; "Setup"; Boolean)
        {
            Caption = 'Setup';
        }
        field(509; "P and L"; Boolean)
        {
            Caption = 'P and L';
        }
        field(510; "Balance Sheet"; Boolean)
        {
            Caption = 'Balance Sheet';
        }
    }
    keys
    {
        key(PK; "Code", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Presentation Order", "Sibling Sequence No.")
        {
        }
        key(Key3; "Parent Entry No.")
        {
        }
    }
    fieldgroups
    {
    }
    // procedure UpdatePresentationOrder()
    // var
    //     GLAccountCategory: Record "PB Balace Sheet Detail";
    //     PresentationOrder: Text;
    //     IsHandled: Boolean;
    // begin
    //     IsHandled := false;
    //     if IsHandled then
    //         exit;
    //     if "Entry No." = 0 then
    //         exit;
    //     GLAccountCategory := Rec;
    //     if "Sibling Sequence No." = 0 then
    //         "Sibling Sequence No." := "Entry No." * 10000 mod 2000000000;
    //     Indentation := 0;
    //     PresentationOrder := CopyStr(Format(1000000 + "Sibling Sequence No."), 2);
    //     while GLAccountCategory."Parent Entry No." <> 0 do begin
    //         Indentation += 1;
    //         GLAccountCategory.Reset();
    //         Clear(GLAccountCategory);
    //         GLAccountCategory.SetRange(GLAccountCategory."Entry No.", GLAccountCategory."Parent Entry No.");
    //         if GLAccountCategory.FindFirst() then;
    //         PresentationOrder := CopyStr(Format(1000000 + GLAccountCategory."Sibling Sequence No."), 2) + PresentationOrder;
    //     end;
    //     case "Account Category" of
    //         "Account Category"::Assets:
    //             PresentationOrder := '0' + PresentationOrder;
    //         "Account Category"::Liabilities:
    //             PresentationOrder := '1' + PresentationOrder;
    //         "Account Category"::Equity:
    //             PresentationOrder := '2' + PresentationOrder;
    //         "Account Category"::Income:
    //             PresentationOrder := '3' + PresentationOrder;
    //         "Account Category"::"Cost of Goods Sold":
    //             PresentationOrder := '4' + PresentationOrder;
    //         "Account Category"::Expense:
    //             PresentationOrder := '5' + PresentationOrder;
    //     end;
    //     "Presentation Order" := CopyStr(PresentationOrder, 1, MaxStrLen("Presentation Order"));
    //     //Modify;
    // end;
    local procedure Move(Steps: Integer)
    var
        GLAccountCategory: Record "PB Balace Sheet Detail";
        SiblingOrder: Integer;
        IsHandled: Boolean;
    begin
        if "Entry No." = 0 then exit;
        GLAccountCategory:=Rec;
        GLAccountCategory.SetRange("Parent Entry No.", "Parent Entry No.");
        GLAccountCategory.SetRange("Account Category", "Account Category");
        GLAccountCategory.SetCurrentKey("Presentation Order", "Sibling Sequence No.");
        if GLAccountCategory.Next(Steps) = 0 then exit;
        SiblingOrder:="Sibling Sequence No.";
        "Sibling Sequence No.":=GLAccountCategory."Sibling Sequence No.";
        GLAccountCategory."Sibling Sequence No.":=SiblingOrder;
        UpdatePresentation(GLAccountCategory);
        GLAccountCategory.Modify();
        UpdatePresentation(Rec);
        Modify;
        UpdateDescendants(Rec);
        UpdateDescendants(GLAccountCategory);
    end;
    local procedure UpdateDescendants(ParentGLAccountCategory: Record "PB Balace Sheet Detail")
    var
        GLAccountCategory: Record "PB Balace Sheet Detail";
        IsHandled: Boolean;
    begin
        if ParentGLAccountCategory."Entry No." = 0 then exit;
        GLAccountCategory.SetRange("Parent Entry No.", ParentGLAccountCategory."Entry No.");
        if GLAccountCategory.FindSet()then repeat GLAccountCategory."Account Category":=ParentGLAccountCategory."Account Category";
                UpdatePresentation(GLAccountCategory);
                UpdateDescendants(GLAccountCategory);
            until GLAccountCategory.Next() = 0;
    end;
    procedure MoveUp()
    begin
        Move(-1);
    end;
    procedure MoveDown()
    begin
        Move(1);
    end;
    procedure UpdatePresentation(var BSDetails: Record "PB Balace Sheet Detail")
    var
        myInt: Integer;
        PresentationOrder: Text;
        GLAccountCategory: Record "PB Balace Sheet Detail";
        GLAccountCategoryNew: Record "PB Balace Sheet Detail";
    begin
        if BSDetails."Entry No." = 0 then exit;
        GLAccountCategory:=BSDetails;
        if BSDetails."Sibling Sequence No." = 0 then BSDetails."Sibling Sequence No.":=BSDetails."Entry No." * 10000 mod 2000000000;
        BSDetails.Indentation:=0;
        PresentationOrder:=CopyStr(Format(1000000 + BSDetails."Sibling Sequence No."), 2);
        while GLAccountCategory."Parent Entry No." <> 0 do begin
            BSDetails.Indentation+=1;
            // Clear(GLAccountCategoryNew);
            // GLAccountCategoryNew.SetRange(GLAccountCategoryNew."Entry No.", GLAccountCategory."Parent Entry No.");
            // // GLAccountCategoryNew.SetRange(GLAccountCategoryNew."Account Category", GLAccountCategory."Account Category");
            // if GLAccountCategoryNew.FindFirst() then begin
            GLAccountCategory.Get(GLAccountCategory."Parent Code", GLAccountCategory."Parent Entry No.");
            PresentationOrder:=CopyStr(Format(1000000 + GLAccountCategory."Sibling Sequence No."), 2) + PresentationOrder;
        // end;
        end;
        case BSDetails."Account Category" of BSDetails."Account Category"::Assets: PresentationOrder:='0' + PresentationOrder;
        BSDetails."Account Category"::Liabilities: PresentationOrder:='1' + PresentationOrder;
        BSDetails."Account Category"::Equity: PresentationOrder:='2' + PresentationOrder;
        BSDetails."Account Category"::Income: PresentationOrder:='3' + PresentationOrder;
        BSDetails."Account Category"::"Cost of Goods Sold": PresentationOrder:='4' + PresentationOrder;
        BSDetails."Account Category"::Expense: PresentationOrder:='5' + PresentationOrder;
        end;
        BSDetails."Presentation Order":=CopyStr(PresentationOrder, 1, MaxStrLen(BSDetails."Presentation Order"));
    // BSDetails."Presentation Order" :=
    //Modify;
    end;
}
