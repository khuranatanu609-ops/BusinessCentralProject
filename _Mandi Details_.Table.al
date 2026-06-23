table 50033 "Mandi Details"
{
    Caption = 'Mandi Details';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Mandi Details"=RIMD;

    fields
    {
        field(1; "Pack Size"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Unit of Measure".Code;
            Caption = 'Pack Size';
        }
        field(2; "Vendor No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Vendor;

            trigger OnValidate()
            var
                VendorRec: Record Vendor;
            begin
                VendorRec.Reset();
                VendorRec.SetRange("No.", rec."Vendor No.");
                if VendorRec.FindFirst()then rec."Bardana Setup":=VendorRec."Bardana Setup";
                rec."Per Pack Qty":=VendorRec."Per Pack Qty";
            //  rec.Modify();
            end;
        }
        field(3; "Starting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Bardana Setup"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Expected Qty"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if rec."Expected Rate" > 2500 then HRDF:=("Expected Rate" * 2) / 100;
                if rec."Expected Rate" < 2500 then HRDF:=rec."Expected Qty" * 50;
            end;
        }
        field(8; "Expected Rate"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                VendorRec: Record Vendor;
            begin
                if rec."Expected Rate" > 2500 then HRDF:=("Expected Rate" * 2) / 100;
                if rec."Expected Rate" < 2500 then HRDF:=rec."Expected Qty" * 50;
                VendorRec.Reset();
                VendorRec.SetRange("No.", rec."Vendor No.");
                if VendorRec.FindFirst()then //     if rec.DAMMI <> 0 then
                    //         exit;
                    // if rec."MANDI LABOUR" <> 0 then
                    //     exit;
                    // if rec.COMMISSION <> 0 then
                    //     exit;
                    // if rec.DALALI <> 0 then
                    //     exit;
                    // if rec."MARKET FEES" <> 0 then
                    //     exit;
                    // if rec.HRDF <> 0 then
                    //     exit;
                    // if rec."CANCER FUND" <> 0 then
                    //     exit;
                    // if rec."MANDI DHARA FOF PAYMENT" <> '' then
                    //     exit;
                    rec.DAMMI:=(Rec."Expected Rate" * Rec."Expected Qty") * VendorRec.DAMMI / 100;
                //  rec."MANDI LABOUR" := (Rec."Expected Qty" / VendorRec."Per Pack Qty") * VendorRec."MANDI LABOUR";
                rec.COMMISSION:=(Rec."Expected Rate" * Rec."Expected Qty") * VendorRec.COMMISSION / 100;
                rec.DALALI:=(Rec."Expected Rate" * Rec."Expected Qty") * VendorRec.DALALI / 100;
                rec."MARKET FEES":=Rec."Expected Qty" * VendorRec."MARKET FEES";
                rec.HRDF:=Rec."Expected Qty" * VendorRec.RDF;
                rec."CANCER FUND":=Rec."Expected Rate" * VendorRec."CANCER FUND" / 100;
                //  rec."LOADING & STICHING" := (Rec."Expected Qty" / VendorRec."Per Pack Qty") * VendorRec."LOADING & STICHING";
                rec."MANDI DHARA FOF PAYMENT":=VendorRec."MANDI DHARA FOF PAYMENT";
                rec.Modify();
            end;
        }
        field(9; "Initail update time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Fills-Up time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Per Pack Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Item No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Item;

            trigger OnValidate()
            var
                itemRec: Record Item;
            begin
                itemRec.Reset();
                itemRec.SetRange("No.", rec."Item No");
                if itemRec.FindFirst()then rec.Validate(Description, itemRec.Description);
            end;
        }
        field(13; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; DAMMI; Decimal)
        {
        }
        field(15; "MANDI LABOUR"; Decimal)
        {
        }
        field(16; "LOADING & STICHING"; Decimal)
        {
        }
        field(17; COMMISSION; Decimal)
        {
        }
        field(18; DALALI; Decimal)
        {
        }
        field(19; "MARKET FEES"; Decimal)
        {
        }
        field(20; HRDF; Decimal)
        {
        }
        field(21; "CANCER FUND"; Decimal)
        {
        }
        field(22; "MANDI DHARA FOF PAYMENT"; Code[20])
        {
            TableRelation = "Payment Terms";
        }
    }
    keys
    {
        key(PK; "Vendor No.", "Starting Date", "Item No")
        {
            Clustered = true;
        }
    }
}
