table 50035 "Daily Buy Item header"
{
    Caption = 'Daily Buy Item ';
    DataClassification = ToBeClassified;
    DataCaptionFields = "Vendor No.", Name;
    Permissions = tabledata "Daily Buy Item header"=rimd;

    fields
    {
        field(1; "Serial No."; Integer)
        {
            Caption = 'Serial No.';
            AutoIncrement = true;
        }
        field(2; "PO No."; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                dailybuyite: Record "Daily Buy Item  line";
            begin
            // dailybuyite.Reset();
            // dailybuyite.SetRange("Document No.", rec."No.");
            // if dailybuyite.FindSet() then
            //     repeat
            //         dailybuyite."PO No." := rec."PO No.";
            //     until dailybuyite.Next() = 0;
            // dailybuyite.Modify();
            end;
        }
        field(3; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;

            trigger OnValidate()
            var
                vendorRec: Record Vendor;
            begin
                vendorRec.Reset();
                if vendorRec.get(rec."Vendor No.")then rec.Validate("Vendor Name", vendorRec.Name);
            end;
        }
        field(6; "Vendor Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Total Weight"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line"."Weight" where("Document No."=field("No.")));

            trigger OnValidate()
            var
                AverageRate: Decimal;
            begin
            end;
        }
        field(8; "Total Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line".Amount where("Document No."=field("No.")));

            trigger OnValidate()
            begin
            end;
        }
        field(9; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    PurchasesSetup.Get();
                    NoSeriesMgt.TestManual(PurchasesSetup."Book Nos.");
                    "No. Series":='';
                end;
            end;
        }
        field(10; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
            Editable = false;
        }
        field(11; "Item No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(12; "Vehicle No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Average Rate"; Decimal)
        {
            Caption = 'Average Rate';
        }
        field(14; "Driver Name"; Text[100])
        {
        }
        field(15; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Closeed,Patial closed';
            OptionMembers = Open, Closeed, "Patial closed";
        }
        field(16; "Purchaser Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";

            trigger OnValidate()
            var
                SP: Record "Salesperson/Purchaser";
            begin
                SP.Reset();
                if SP.Get(rec."Purchaser Code")then rec."Purchaser Name":=SP.Name;
            end;
        }
        field(17; "Purchaser Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Challan No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnModify()
    var
        UserSetup: Record "User Setup";
    begin
    // UserSetup.Reset();
    // IF UserSetup.GET(USERID) THEN BEGIN
    //     IF UserSetup."Daily Buy item Page contraol" = true THEN begin
    //     end else
    //         if rec.Date <> today then
    //             ERROR('You donot have permmission to edit this page');
    // END;
    end;
    trigger OnInsert()
    var
    begin
        if "No." = '' then begin
            PurchasesSetup.Get();
            PurchasesSetup.TestField("Book Nos.");
            // NoSeriesMgt.InitSeries(PurchasesSetup."Book Nos.", xRec."No. Series", 0D, "No.", "No. Series"); //old code
            NoSeriesMgt.GetNextNo(PurchasesSetup."Indent No.Series", WorkDate(), true);
        end;
    end;
    var PurchasesSetup: Record "Purchases & Payables Setup";
    NoSeriesMgt: Codeunit "No. Series";
}
