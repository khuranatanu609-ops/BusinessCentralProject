table 50201 "Indent Header"
{
    DataClassification = ToBeClassified;
    Caption = 'Indent Header';
    DataCaptionFields = "Indent No.";
    Permissions = tabledata "Indent Header"=RIMD;

    fields
    {
        field(1; "Indent No."; Code[20])
        {
            Caption = 'Indent No.';
            // Editable = false;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
                IF "Indent No." <> xRec."Indent No." THEN BEGIN
                    PurchSetup.GET;
                    NoSeriesMgt.TestManual(PurchSetup."Indent No.Series");
                    "Indent No.":='';
                    // NoSeriesMgt.SetSeries("Indent No."); //old code
                    NoSeriesMgt.GetNextNo("Indent No.");
                END;
            end;
        }
        field(2; "Indent Date"; Date)
        {
            //Editable = false;
            DataClassification = ToBeClassified;
        }
        field(3; "User Id"; Code[30])
        {
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(4; "Date Time"; DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; Department; Text[100])
        {
            DataClassification = ToBeClassified;
            //TableRelation = "Dimension Value".Name WHERE("Dimension Code" = filter('DEPARTMENT'), "Dimension Value Type" = const("Begin-Total"), "Dimension Value Type" = const(Standard));
            TableRelation = "Dimension Value".code; //; WHERE("Global Dimension No." = CONST(2),
        // Blocked = CONST(false),
        //                                               "Dimension Value Type" = const(Standard));
        }
        field(6; "Status"; Option)
        {
            OptionMembers = Open, "Pending Approval", Released;
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; Approval; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "No. Series";
        }
        field(10; FA; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(pk; "Indent No.")
        {
            Clustered = true;
        }
    }
    var NoSeriesMgt: Codeunit "No. Series";
    PurchSetup: Record "Purchases & Payables Setup";
    IndentHDR: Record "Indent Header";
    Text051: Label 'The indent %1 already exists.';
    trigger OnInsert()
    begin
        IF "Indent No." = '' THEN BEGIN
            PurchSetup.GET;
            PurchSetup.TESTFIELD("Indent No.Series");
            // NoSeriesMgt.InitSeries(PurchSetup."Indent No.Series", xRec."Indent No.", 0D, "Indent No.", "No. Series"); //old code
            NoSeriesMgt.GetNextNo(PurchSetup."Indent No.Series", WorkDate(), true);
            "User Id":=UserId;
            "Date Time":=CurrentDateTime;
        END
        else
        begin
            "User Id":=UserId;
            "Date Time":=CurrentDateTime;
        end;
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
    procedure AssistEdit(OldIndentHDR: Record "Indent Header")Result: Boolean var
        SalesHeader2: Record "Indent Header";
    begin
        IndentHDR.Copy(Rec);
        PurchSetup.Get();
        PurchSetup.TestField("Indent No.Series");
        // if NoSeriesMgt.SelectSeries(IndentHDR.GetNoSeriesCode(), OldIndentHDR."No. Series", IndentHDR."No. Series") then begin
        //     NoSeriesMgt.SetSeries(IndentHDR."Indent No.");
        //     if SalesHeader2.Get(IndentHDR."Indent No.") then
        //         Error(Text051, LowerCase(IndentHDR."Indent No."));
        //     Rec := IndentHDR;
        //     exit(true); //old code
        if NoSeriesMgt.LookupRelatedNoSeries(IndentHDR.GetNoSeriesCode(), OldIndentHDR."No. Series", IndentHDR."No. Series")then begin
            NoSeriesMgt.GetNextNo(IndentHDR."Indent No.");
            if SalesHeader2.Get(IndentHDR."Indent No.")then Error(Text051, LowerCase(IndentHDR."Indent No."));
            Rec:=IndentHDR;
            exit(true);
        end;
    end;
    procedure GetNoSeriesCode(): Code[20]var
        NoSeriesCode: Code[20];
        IsHandled: Boolean;
        PurcSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        PurcSetup.Get();
        NoSeriesCode:=PurcSetup."Indent No.Series";
        //exit(NoSeriesMgt.GetNoSeriesWithCheck(NoSeriesCode, true, Rec."No. Series")); //old code
        exit(NoSeriesMgt.GetNextNo(NoSeriesCode, WorkDate(), true));
    end;
}
