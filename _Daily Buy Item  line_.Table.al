table 50034 "Daily Buy Item  line"
{
    Caption = 'Daily Buy Item ';
    DataClassification = ToBeClassified;
    DataCaptionFields = "Serial No.", Name;
    Permissions = tabledata "Daily Buy Item  line"=RIMD;

    fields
    {
        field(1; "Serial No."; Integer)
        {
            Caption = 'Serial No.';
        }
        field(2; "item No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Item where("Item Category Code"=filter('PADDY'));

            trigger OnValidate()
            var
                DailyBuyHeader: Record "Daily Buy Item header";
                ItemRec: Record Item;
            begin
                DailyBuyHeader.Reset();
                DailyBuyHeader.SetRange("No.", rec."Document No.");
                if DailyBuyHeader.FindSet()then rec."PO No.":=DailyBuyHeader."PO No.";
                rec."Vendor No.":=DailyBuyHeader."Vendor No.";
                rec.Date:=DailyBuyHeader.Date;
                if ItemRec.Get(rec."item No.")then rec.Validate(Description, ItemRec.Description);
            end;
        }
        field(3; "PO No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                rec.Validate(rec.Amount, rec.Weight * rec.Rate);
            end;
        }
        field(14; "Fill Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            var
                calculatePec: Decimal;
                HeaderRec: Record "Daily Buy Item header";
                LineRec: Record "Daily Buy Item  line";
                TotalWeight: Decimal;
                TotalAmount: Decimal;
            begin
                Clear(calculatePec);
                calculatePec:=(rec."Filled Bag" - Bag) / Bag * 100;
                rec."Filled Percentage":=Round(calculatePec);
                Clear(TotalWeight);
                Clear(TotalAmount);
            // HeaderRec.Reset();
            // HeaderRec.SetRange("No.", rec."Document No.");
            // if HeaderRec.FindSet() then begin
            //     LineRec.Reset();
            //     LineRec.SetRange("Document No.", rec."Document No.");
            //     if LineRec.FindSet() then begin
            //         repeat
            //             TotalWeight += LineRec."Updated Weight";
            //             TotalAmount += LineRec."Final Amount";
            //         until LineRec.Next() = 0;
            //     end;
            //     HeaderRec."Total Weight" := TotalWeight;
            //     HeaderRec."Total Amount" := TotalAmount;
            //     if TotalWeight <> 0 then
            //         HeaderRec."Average Rate" := TotalAmount / TotalWeight
            //     else
            //         HeaderRec."Average Rate" := 0;
            //     HeaderRec.Modify();
            end;
        //end;
        }
        field(5; Rate; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DailyHeader: Record "Daily Buy Item header";
                MandiDetail: Record "Mandi Details";
                Increament: Decimal;
                UserSetup: Record "User Setup";
            begin
                rec.Amount:=Weight * Rate;
                DailyHeader.Reset();
                Clear(Increament);
                DailyHeader.SetRange("No.", rec."Document No.");
                if DailyHeader.FindSet()then begin
                    MandiDetail.Reset();
                    MandiDetail.SetRange("Vendor No.", DailyHeader."Vendor No.");
                    MandiDetail.SetRange("Starting Date", Date);
                    MandiDetail.SetRange("Item No", rec."item No.");
                    if MandiDetail.FindSet()then begin
                        if MandiDetail.FindFirst()then begin
                            UserSetup.Reset();
                            IF UserSetup.GET(USERID)THEN BEGIN
                                IF UserSetup."Daily Buy item Page contraol" = false then begin
                                end
                                else
                                    Increament:=MandiDetail."Expected Rate" * UserSetup."Increment%" / 100;
                                if Rate > MandiDetail."Expected Rate" + Increament then Error('You cannot enter a rate higher than the expected rate (%1).', MandiDetail."Expected Rate");
                            END;
                        end;
                    end;
                end;
            end;
        }
        field(6; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            var
                calculatePec: Decimal;
                DailybuyHeader: Record "Daily Buy Item header";
            begin
                Clear(calculatePec);
                // calculatePec := rec."Filled Bag" - Bag / Bag * 100;
                rec."Filled Percentage":=Round(calculatePec);
            // rec.Modify();
            end;
        }
        field(7; Bag; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DailyHeader: Record "Daily Buy Item header";
                MandiDetail: Record "Mandi Details";
                Increament: Decimal;
                UserSetup: Record "User Setup";
                VendorRec: Record Vendor;
                ItemVariant: Record "Item Variant";
            begin
                // rec.Amount := rec.Weight * rec.Rate;
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", rec."item No.");
                ItemVariant.SetRange(Code, rec."Item Variant");
                if ItemVariant.FindFirst()then begin
                    rec.Validate(Weight, rec.Bag * ItemVariant.Weight);
                    rec.Validate(rec.Amount, rec.Weight * rec.Rate);
                end;
                DailyHeader.Reset();
                DailyHeader.SetRange("No.", rec."Document No.");
                if DailyHeader.FindSet()then begin
                    MandiDetail.Reset();
                    MandiDetail.SetRange("Vendor No.", DailyHeader."Vendor No.");
                    if MandiDetail.FindSet()then begin
                    // rec.Validate(Weight, rec.Bag * MandiDetail."Per Pack Qty");
                    // rec.Validate(rec.Amount, rec.Weight * rec.Rate);
                    end;
                end;
                // APX VAlue
                VendorRec.Reset();
                VendorRec.SetRange("No.", rec."Vendor No.");
                if VendorRec.FindFirst()then rec.CalcFields("Total Weight", rec."Total Bags", "Total Weight Amount", rec."Total Fill Bags", rec."Total Filled Weight", rec."Total filled Weight Amount");
                rec.DAMMI:=Rec."Total Weight Amount" * VendorRec.DAMMI / 100;
                //  rec."MANDI LABOUR" := (Rec."Total Weight" / VendorRec."Per Pack Qty") * VendorRec."MANDI LABOUR";
                rec.COMMISSION:=Rec."Total Weight Amount" * VendorRec.COMMISSION / 100;
                rec.DALALI:=Rec."Total Weight" * VendorRec.DALALI;
                rec."MARKET FEES":=Rec."Total Weight" * VendorRec."MARKET FEES";
                rec.HRDF:=Rec."Total Weight" * VendorRec.RDF;
                rec."CANCER FUND":=Rec."Total Weight Amount" * VendorRec."CANCER FUND" / 100;
                // rec."LOADING & STICHING" := (Rec."Total Weight" / VendorRec."Per Pack Qty") * VendorRec."LOADING & STICHING";
                //FILL VALUE
                rec."Fill BAG DAMMI":=Rec."Total filled Weight Amount" * VendorRec.DAMMI / 100;
                // rec."fill MANDI LABOUR" := (rec."Total Filled Weight" / VendorRec."Per Pack Qty") * VendorRec."MANDI LABOUR";
                rec."FILL COMMISSION":=rec."Total filled Weight Amount" * VendorRec.COMMISSION / 100;
                rec."FILL DALALI":=rec."Total Filled Weight" * VendorRec.DALALI;
                rec."fill MARKET FEES":=rec."Total Filled Weight" * VendorRec."MARKET FEES";
                rec."FILL HRDF":=rec."Total Filled Weight" * VendorRec.RDF;
                rec."fill CANCER FUND":=rec."Total filled Weight Amount" * VendorRec."CANCER FUND" / 100;
            //  rec."fill LOADING & STICHING" := (rec."Total Filled Weight" / VendorRec."Per Pack Qty") * VendorRec."LOADING & STICHING";
            //rec.Modify();
            end;
        }
        field(8; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
            Editable = false;
        }
        field(12; "Filled Percentage"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "Act. Rec. Bag"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                rec.Amount:="Fill Weight" * Rate;
            end;
        }
        field(15; "Filled Bag"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DailyHeader: Record "Daily Buy Item header";
                MandiDetail: Record "Mandi Details";
                ItemVariant: Record "Item Variant";
            begin
                // rec.Amount := rec.Weight * rec.Rate;
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", rec."item No.");
                ItemVariant.SetRange(Code, rec."Item Variant");
                if ItemVariant.FindFirst()then begin
                    rec.Validate(rec."Fill Weight", "Filled Bag" * ItemVariant.Weight);
                    // rec."Fill Weight" := "Filled Bag" * MandiDetail."Per Pack Qty";
                    rec.Validate("Fill Amount", rec.Rate * rec."Fill Weight");
                //  rec."Fill Amount" := rec.Rate * rec."Fill Weight";
                end;
                rec."Pending Bag":=rec."Filled Bag" - "Dispatch Bag";
                rec."Act. Rec. Bag":=rec."Filled Bag";
            // DailyHeader.Reset();
            // DailyHeader.SetRange("No.", rec."Document No.");
            // if DailyHeader.FindSet()
            // then begin
            //     MandiDetail.Reset();
            //     MandiDetail.SetRange("Vendor No.", DailyHeader."Vendor No.");
            //     if MandiDetail.FindSet() then begin
            //         rec.Validate(rec."Fill Weight", "Filled Bag" * MandiDetail."Per Pack Qty");
            //         // rec."Fill Weight" := "Filled Bag" * MandiDetail."Per Pack Qty";
            //         rec."Fill Amount" := rec.Rate * rec."Fill Weight";
            //     end;
            // end;
            end;
        }
        field(16; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Pending Bag"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Pending Weight"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
            begin
            end;
        }
        field(21; "Pending Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(18; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Fill Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Dispatch Bag"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DailyHeader: Record "Daily Buy Item header";
                MandiDetail: Record "Mandi Details";
                qrt: Decimal;
                ItemVariant: Record "Item Variant";
            begin
                // rec.Amount := rec.Weight * rec.Rate;
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", rec."item No.");
                ItemVariant.SetRange(Code, rec."Item Variant");
                if ItemVariant.FindFirst()then begin
                    rec."Dispatch Weight":="Dispatch Bag" * ItemVariant.Weight;
                    rec."Pending Weight":="Pending Bag" * ItemVariant.Weight;
                    rec."Pending Amount":=rec."Pending Bag" * rec.Rate;
                    rec."Pending Bag":=rec."Filled Bag" - "Dispatch Bag";
                    DailyHeader.Reset();
                    Clear(qrt);
                    DailyHeader.SetRange("No.", rec."Document No.");
                    if DailyHeader.FindSet()then begin
                        MandiDetail.Reset();
                        MandiDetail.SetRange("Vendor No.", DailyHeader."Vendor No.");
                        if MandiDetail.FindSet()then begin
                        // rec."Dispatch Weight" := "Dispatch Bag" * MandiDetail."Per Pack Qty";
                        // rec."Pending Weight" := "Pending Bag" * MandiDetail."Per Pack Qty";
                        // rec."Pending Amount" := rec."Pending Bag" * rec.Rate;
                        end;
                    end;
                    if rec."Dispatch Bag" > rec."Filled Bag" then Error('You can not fill the bag more then filled bag');
                end;
                rec.Validate(INTRASIT, "Dispatch Weight");
            end;
        }
        field(23; "Dispatch Weight"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
            end;
        }
        field(24; "Receipt Wieght"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(25; "Dispatched Wieght"; Decimal)
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gate Entry Item Line"."Receive Qty" where("PO Document No."=field("PO No."), "PO Line No."=field("Line No.")));

            trigger OnValidate()
            begin
                rec.INTRASIT:=rec.INTRASIT - rec."Dispatched Wieght";
            end;
        }
        field(26; "INTRASIT"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            var
                qrt: Decimal;
            begin
            // Clear(qrt);
            // Clear(rec."Dispatched Wieght");
            // qrt := "Dispatch Bag";
            //"Dispatched Wieght" += qrt;
            end;
        }
        field(27; "Shortaaged Wieght"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(28; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Closeed,Patial closed';
            OptionMembers = Open, Closeed, "Patial closed";

            trigger OnValidate()
            var
                PurchasHeed: Record "Purchase Header";
                PurchaseLine: Record "Purchase Line";
            begin
            // PurchasHeed.Reset();
            // PurchasHeed.SetRange("Mandi Invoice No.", rec."Document No.");
            // if PurchasHeed.FindSet() then
            //     PurchaseLine.Reset();
            // PurchaseLine.SetRange("Document No.", PurchasHeed."No.");
            // if PurchaseLine.FindSet() then
            //     rec."Dispatched Wieght" := PurchaseLine."Qty. to Receive";
            end;
        }
        field(29; "Total Bags"; Decimal)
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line".Bag where("Document No."=field("Document No.")));
        }
        field(30; "Total Weight"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line".Weight where("Document No."=field("Document No.")));
        }
        field(31; "Total Weight Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line".Amount where("Document No."=field("Document No.")));
        }
        field(32; "Total Fill Bags"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line"."Filled Bag" where("Document No."=field("Document No.")));
        }
        field(33; "Total Filled Weight"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line"."Fill Weight" where("Document No."=field("Document No.")));
        }
        field(34; "Total filled Weight Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Daily Buy Item  line"."Fill Amount" where("Document No."=field("Document No.")));
        }
        //lp
        field(35; DAMMI; Decimal)
        {
        }
        field(36; "MANDI LABOUR"; Decimal)
        {
        }
        field(37; "LOADING & STICHING"; Decimal)
        {
        }
        field(38; COMMISSION; Decimal)
        {
        }
        field(39; DALALI; Decimal)
        {
        }
        field(40; "MARKET FEES"; Decimal)
        {
        }
        field(41; HRDF; Decimal)
        {
        }
        field(42; "CANCER FUND"; Decimal)
        {
        }
        field(43; "Bardana Setup"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Per Pack Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "MARKET FEE"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DailyHeader: Record "Daily Buy Item header";
                MandiDetail: Record "Mandi Details";
                Increament: Decimal;
                UserSetup: Record "User Setup";
                VendorRec: Record Vendor;
            begin
                VendorRec.Reset();
                VendorRec.SetRange("No.", rec."Vendor No.");
                if VendorRec.FindFirst()then rec.CalcFields("Total Weight", rec."Total Bags", "Total Weight Amount", rec."Total Fill Bags", rec."Total Filled Weight", rec."Total filled Weight Amount");
                if rec."MARKET FEE" = true then rec."MARKET FEES":=Rec."Total Weight" * VendorRec."MARKET FEES";
                if rec."MARKET FEE" = false then rec."MARKET FEES":=(Rec."Total Weight Amount" * VendorRec."MARKET %") / 100;
                if rec."MARKET FEE" = true then rec."MARKET FEES":=rec."Total Filled Weight" * VendorRec."MARKET FEES";
                if rec."MARKET FEE" = false then rec."MARKET FEES":=(rec."Total filled Weight Amount" * VendorRec."MARKET %") / 100;
            //  rec.Modify();
            end;
        }
        field(46; "RDF"; Boolean)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                DailyHeader: Record "Daily Buy Item header";
                MandiDetail: Record "Mandi Details";
                Increament: Decimal;
                UserSetup: Record "User Setup";
                VendorRec: Record Vendor;
            begin
                VendorRec.Reset();
                VendorRec.SetRange("No.", rec."Vendor No.");
                if VendorRec.FindFirst()then rec.CalcFields("Total Weight", rec."Total Bags", "Total Weight Amount", rec."Total Fill Bags", rec."Total Filled Weight", rec."Total filled Weight Amount");
                if rec.RDF = true then rec.HRDF:=Rec."Total Weight" * VendorRec.RDF;
                if rec.RDF = false then rec.HRDF:=(Rec."Total Weight Amount" * VendorRec."HRDF %") / 100;
                if rec.RDF = true then rec.HRDF:=rec."Total Filled Weight" * VendorRec.RDF;
                if rec.RDF = false then rec.HRDF:=(rec."Total filled Weight Amount" * VendorRec."HRDF %") / 100;
            //   rec.Modify();
            end;
        }
        //FillED UP BAGS
        field(47; "Fill BAG DAMMI"; Decimal)
        {
        }
        field(48; "FILL MANDI LABOUR"; Decimal)
        {
        }
        field(49; "FILL LOADING & STICHING"; Decimal)
        {
        }
        field(50; "FILL COMMISSION"; Decimal)
        {
        }
        field(51; "FILL DALALI"; Decimal)
        {
        }
        field(52; "FILL MARKET FEES"; Decimal)
        {
        }
        field(53; "FILL HRDF"; Decimal)
        {
        }
        field(54; "FILL CANCER FUND"; Decimal)
        {
        }
        field(55; "FILL Bardana Setup"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(56; "FILL Per Pack Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(57; "Item Variant"; Code[20])
        {
            TableRelation = "Item Variant".Code where("Item No."=field("item No."));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                ItemVariant: Record "Item Variant";
            begin
                // rec.Amount := rec.Weight * rec.Rate;
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", rec."item No.");
                ItemVariant.SetRange(Code, rec."Item Variant");
                if ItemVariant.FindFirst()then begin
                    rec.Validate(Weight, rec.Bag * ItemVariant.Weight);
                    rec.Validate(rec.Amount, rec.Weight * rec.Rate);
                end;
            end;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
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
}
