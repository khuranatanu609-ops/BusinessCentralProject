tableextension 50008 PurchaseLineExt extends "Purchase Line"
{
    fields
    {
        // Add changes to table fields here
        field(50001; "Indent No."; Code[20])
        {
            Caption = 'Indent No.';
            DataClassification = ToBeClassified;
        }
        field(50002; "Select For Sauda"; Boolean)
        {
            Caption = 'Select For Sauda';
            DataClassification = ToBeClassified;
        }
        field(50003; "Sauda No."; Code[20])
        {
            Caption = 'Sauda No.';
            DataClassification = ToBeClassified;
        }
        field(50004; "Purchase Tolrence"; decimal)
        {
        }
        field(50005; "Calculate Tolrence"; Boolean)
        {
        }
        field(50006; "Quality Section Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Quality Section"."Section Code" where("Item No."=field("No."));
        }
        field(50007; "Short Qty"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Short Qty" WHERE("PO Document No." = FIELD("Document No."),
            //      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        //FieldClass = FlowField;
        }
        field(50008; "Excess Qty"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Excess Weight" WHERE("PO Document No." = FIELD("Document No."),
            //                                       "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        // FieldClass = FlowField;
        }
        field(50009; "Unloading Qty"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Unloading Qty" WHERE("PO Document No." = FIELD("Document No."),
            //                                                                      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        //FieldClass = FlowField;
        }
        field(50010; "Final Weight"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Final Weight" WHERE("PO Document No." = FIELD("Document No."),
            //                                                                      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        //FieldClass = FlowField;
        }
        field(50011; "Approved Qty"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Approved Qty" WHERE("PO Document No." = FIELD("Document No."),
            //                                                                      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        //FieldClass = FlowField;
        }
        field(50012; "Rejected Qty"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Rejected Qty" WHERE("PO Document No." = FIELD("Document No."),
            //                                                                      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        // FieldClass = FlowField;
        }
        field(50013; "Short Quantity"; Decimal)
        {
            Editable = true;
        }
        field(50015; "Quality To be Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        // field(50016; "Gross  Weight"; Decimal)
        // {
        // }
        field(50017; "TR WT"; Decimal)
        {
        }
        field(50020; "Qty After Tolrence"; Decimal)
        {
            Caption = 'PO Qty';

            trigger OnValidate()
            var
                Item: record Item;
            begin
                Clear(Item);
                if Item.get("No.")then begin
                    if Item."Purchase Tolrence" <> 0 then begin
                        Validate(Quantity, ("Qty After Tolrence" * Item."Purchase Tolrence") / 100);
                    end
                    else
                        Validate(Quantity, "Qty After Tolrence");
                end;
            end;
        }
        field(50021; "Bardana Weight"; Decimal)
        {
            Caption = 'Bardana Weight';
            CalcFormula = Sum("Posted Gate Entry Item Line"."Bardana Weight" WHERE("PO Document No."=FIELD("Document No."), "PO Line No."=FIELD("Line No."), "GRN Posted"=const(false)));
            Editable = false;
            FieldClass = FlowField;
            DecimalPlaces = 0: 3;
        }
        field(50022; "Item No."; Code[10])
        {
            DataClassification = ToBeClassified;
            caption = 'No.';

            // TableRelation = Item."No.";
            trigger OnLookup()
            var
                myInt: Integer;
                Item: Record Item;
            begin
                Item.Reset();
                if Page.RunModal(Page::"Item Lookup PB", Item) = Action::LookupOK then validate("Item No.", Item."No.");
            end;
            trigger OnValidate()
            var
                myInt: Integer;
            begin
                Validate("No.", "Item No.");
            end;
        }
        field(50023; "Farmer Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Mandi Name"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Contractor Name"; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Actual Quantity"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Final Weight" WHERE("PO Document No." = FIELD("Document No."),
            //                                                                      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            Editable = false;
        //FieldClass = FlowField;mjmj comment 090824
        }
        field(50029; "AmountExt"; Decimal)
        {
        }
        field(50070; "Recive Bag"; Decimal)
        {
            // FieldClass = FlowField;
            // CalcFormula = sum("Posted Gate Entry Item Line"."Recive Bag" WHERE("PO Document No." = FIELD("Document No."),
            //      "PO Line No." = field("Line No."), "GRN Posted" = const(false), "Item No." = field("No."))); //mjmj comment 090824
            Editable = false;
        }
        field(50071; "Short Bag"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Short Bag" WHERE("PO Document No." = FIELD("Document No."),
            //      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            // FieldClass = FlowField;//mjmj comment 090824
            Editable = false;
        }
        field(50072; "Reject Bag"; Decimal)
        {
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Reject Bag" WHERE("PO Document No." = FIELD("Document No."),
            //      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            // FieldClass = FlowField; //mjmj comment 090824
            Editable = false;
        }
        field(50073; "Qty in Bag"; Decimal)
        {
            Caption = 'Qty in Bag';
            // CalcFormula = Sum("Posted Gate Entry Item Line"."Qty in Bag" WHERE("PO Document No." = FIELD("Document No."),
            //      "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
            // FieldClass = FlowField; //mjmj comment 090824
            Editable = false;
        }
        field(50074; "Reject Qty"; Decimal)
        {
            Caption = 'Reject Qty';
            // CalcFormula = sum("Posted Gate Entry Item Line"."Rejected Qty" where("PO Document No." = field("Document No."),
            // "PO Line No." = field("Line No."), "GRN Posted" = const(false)));
            // FieldClass = FlowField; //mjmj comment 090824
            Editable = false;
        }
        field(50075; "PBT Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50076; "Total Bag"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gate Entry Item Line"."Qty in Bag" where("PO Document No."=field("Document No."), "Item No."=field("No."), "PO Line No."=field("Line No.")));
        }
        field(50077; "Alternet Unit"; Decimal)
        {
            Editable = false;
        }
        field(50078; "Current Stock"; Decimal)
        {
            Editable = false;
        }
        modify("Location Code")
        {
        trigger OnAfterValidate()
        var
            UserSetup: Record "User Setup";
        begin
        // if UserSetup.Get(UserId) then begin
        //     if (UserSetup."Location Filter" = false) and (Rec."Location Code" = 'FOOD') then
        //         Error('You are not allowed to select "FOOD" as Location.');
        // end;
        end;
        }
        /////
        // field(50070; "Recive Bag"; Decimal)
        // {
        //     FieldClass = FlowField;
        //     CalcFormula = sum("Posted Gate Entry Item Line"."Recive Bag" WHERE("PO Document No." = FIELD("Document No."),
        //          "PO Line No." = field("Line No."), "GRN Posted" = const(false), "Item No." = field("No.")));
        //     Editable = false;
        // }
        // field(50071; "Short Bag"; Decimal)
        // {
        //     CalcFormula = Sum("Posted Gate Entry Item Line"."Short Bag" WHERE("PO Document No." = FIELD("Document No."),
        //          "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        // field(50072; "Reject Bag"; Decimal)
        // {
        //     CalcFormula = Sum("Posted Gate Entry Item Line"."Reject Bag" WHERE("PO Document No." = FIELD("Document No."),
        //          "PO Line No." = FIELD("Line No."), "GRN Posted" = const(false)));
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        // field(50073; "Qty in Bag"; Decimal)
        // {
        //     Caption = 'Qty in Bag';
        //     CalcFormula = Sum("Posted Gate Entry Item Line"."Qty in Bag" WHERE("PO Document No." = FIELD("Document No."),
        //          "PO Line No." = FIELD("Line No."), "GRN Posted" = const(true)));
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        // field(50074; "Reject Qty"; Decimal)
        // {
        //     Caption = 'Reject Qty';
        //     CalcFormula = sum("Posted Gate Entry Item Line"."Rejected Qty" where("PO Document No." = field("Document No."),
        //     "PO Line No." = field("Line No."), "GRN Posted" = const(true)));
        //     FieldClass = FlowField;
        // }
        ///
        modify("No.")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
            PurHeader: Record "Purchase Header";
            ItemRec: Record Item;
            QualitySection: record "Quality Section";
        begin
            clear(PurHeader);
            if PurHeader.get(rec."Document Type", Rec."Document No.")then;
            PurHeader.TestField("Posting Date");
            clear(ItemRec);
            if ItemRec.get(Rec."No.")then rec."Quality To be Done":=ItemRec."Quality To Be Done";
            if rec."Quality Section Code" = '' then begin
                // if Date2DMY(PurHeader."Posting Date", 2) = 6 then
                //     rec."Quality Section Code" := 'JUN'
                // else
                //     if Date2DMY(PurHeader."Posting Date", 2) = 7 then
                // rec."Quality Section Code" := Format(PurHeader."Posting Date", 3, '<Month Text,3>');
                //rec."Quality Section Code" := '20' + copystr(format(PurHeader."Posting Date"), 7, 2);
                //   rec."Quality Section Code" := Format(PurHeader."Posting Date", 3, '<Year Text,3>');
                clear(QualitySection);
                QualitySection.Reset();
                QualitySection.SetRange("Item No.", Rec."No.");
                if QualitySection.FindFirst()then Rec."Quality Section Code":=QualitySection."Section Code";
            end;
        end;
        }
        modify("Qty. to Receive")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
            UOM: Record "Item Unit of Measure";
        begin
            ALterUnit;
        end;
        }
        modify(Description)
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
            SaleHeader: Record "Purchase Header";
        begin
            SaleHeader.Reset();
            SaleHeader.SetRange("No.", "Document No.");
            SaleHeader.SetRange("Document Type", SaleHeader."Document Type"::Invoice);
            SaleHeader.SetRange("No.", 'Receipt No. MRC**');
            if SaleHeader.FindFirst()then begin
                SaleHeader."Get Recipt No.":=GetOnlyReceiptNo(Description);
                SaleHeader.Modify();
            end;
        // /Receipt No. MRC/SP/2526/005:
        end;
        }
        modify(Quantity)
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            "Qty After Tolrence":=Quantity;
        // rec."PBT Quantity" := Quantity;
        end;
        }
    }
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
    var MaxTYolrence: Decimal;
    MinTolrence: Decimal;
    myInt: Integer;
    local procedure GetOnlyReceiptNo(InputText: Text): Text var
        StartPos: Integer;
        ResultText: Text;
    begin
        StartPos:=StrPos(InputText, 'Receipt No.');
        if StartPos > 0 then begin
            ResultText:=DelStr(InputText, 1, StartPos + StrLen('Receipt No.') - 1);
            ResultText:=DelChr(ResultText, '=', ':'); // remove colon
            ResultText:=(ResultText);
            exit(ResultText);
        end;
    // exit(InputText);
    end;
    Local procedure ALterUnit()
    var
        UOM: Record "Item Unit of Measure";
    begin
        Clear(UOM);
        UOM.SetRange(Code, Rec."Unit of Measure Code");
        if UOM.FindFirst()then Rec."Alternet Unit":=Rec."Qty. to Receive" * UOM.Weight
        else
            Rec."Alternet Unit":=Rec."Qty. to Receive" * Rec."Qty. per Unit of Measure";
        Rec.Validate(Rec."Alternet Unit");
    end;
}
