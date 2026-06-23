tableextension 50005 "vendor" extends Vendor //OriginalId
{
    fields
    {
        field(50000; Select; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Total Purchase Qty"; Decimal)
        {
            CalcFormula = sum("Purch. Inv. Line".Quantity where("Buy-from Vendor No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "Total Purchase Return Qty"; Decimal)
        {
            CalcFormula = sum("Purch. Cr. Memo Line".Quantity where("Buy-from Vendor No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Total Purchase Amount USD"; Decimal)
        {
            CalcFormula = sum("Purch. Inv. Line".Amount where("Buy-from Vendor No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "Total Purchase Return AMount USD"; Decimal)
        {
            CalcFormula = sum("Purch. Cr. Memo Line".Quantity where("Buy-from Vendor No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "Bank Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Bank Account No."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "IFSC Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "MSME"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if rec.MSME = true then rec.TestField(rec."MSME No.");
            end;
        }
        field(50010; "MSME No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; DAMMI; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "MANDI LABOUR"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "LOADING & STICHING"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; COMMISSION; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50015; DALALI; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "MARKET FEES"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; RDF; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "CANCER FUND"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "MANDI DHARA FOF PAYMENT"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payment Terms";
        }
        field(50020; "Bardana Setup"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0000;
        }
        field(50022; "Per Pack Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "MSME CATOGARTRY"; Option)
        {
            OptionMembers = Small, Micro, Manufacturing, Otherthen45Days;
        }
        field(50024; "AUCTION"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Other Calc 1."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "Other Calc 2."; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50027; MARKETFEE; Boolean)
        {
            Caption = 'MARKET FEE AMOUNT / QTY';
            DataClassification = ToBeClassified;
        }
        field(50028; HRDF; Boolean)
        {
            Caption = 'HRDF ';
            DataClassification = ToBeClassified;
        }
        field(50029; "MARKET %"; Decimal)
        {
            Caption = 'MARKET %';
            DataClassification = ToBeClassified;
        }
        field(50030; "HRDF %"; Decimal)
        {
            Caption = 'HRDF %';
            DataClassification = ToBeClassified;
        }
        modify("Assessee Code")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else begin
        //     if Rec."Assessee Code" = '' then
        //         TestField(Blocked, Blocked::All);
        // end;
        end;
        }
        modify("Country/Region Code")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else
        //     if "Country/Region Code" = '' then
        //         TestField(Blocked, Blocked::All);
        end;
        }
        modify("Gen. Bus. Posting Group")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else
        //     if "Gen. Bus. Posting Group" = '' then
        //         TestField(Blocked, Blocked::All);
        end;
        }
        modify("GST Vendor Type")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else
        // if "GST Vendor Type" = "GST Vendor Type"::" " then
        //     TestField(Blocked, Blocked::All);
        end;
        }
        modify("State Code")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else
        //     if "State Code" = '' then
        //         TestField(Blocked, Blocked::All);
        end;
        }
        modify("Vendor Posting Group")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else
        //     if "Vendor Posting Group" = '' then
        //         TestField(Blocked, Blocked::All);
        end;
        }
        modify(Blocked)
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
        // TestField("Vendor Posting Group");
        // TestField("GST Vendor Type");
        // TestField("Gen. Bus. Posting Group");
        // if Rec."GST Vendor Type" = Rec."GST Vendor Type"::Import then begin
        // end else begin
        //     TestField("State Code");
        //     TestField("Country/Region Code");
        //     TestField("Assessee Code");
        // end;
        end;
        }
    }
    trigger OnInsert()
    var
        myInt: Integer;
    begin
        Blocked:=Blocked::All;
    end;
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
}
