table 50004 "Quality Specification Line"
{
    Caption = 'Quality Specification Line';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Quality Specification Line"=RIMD;

    fields
    {
        field(1; "Type"; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Pre,Post,PO';
            OptionMembers = "Pre", "Post", "PO";
            DataClassification = ToBeClassified;
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            DataClassification = ToBeClassified;
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Quality Section Code"; Code[20])
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(7; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure".Code;
        }
        field(8; "Quality Code"; Code[20])
        {
            Caption = 'Quality Code';
            DataClassification = ToBeClassified;
        }
        field(9; Specification; Text[50])
        {
            Caption = 'Specification';
            DataClassification = ToBeClassified;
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
        field(20; "As Expected"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Actual Value"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Actual Standard Value"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Actual Range Value"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                myInt: Integer;
            begin
            //  if ("Actual Range Value" > "Quality To") and ("Actual Range Value" < "Quality From") then
            // Error('');}
            end;
        }
        field(40; "Total PO Quantity"; Decimal)
        {
            Editable = false;
            Caption = 'Total PO Quantity';
            DataClassification = ToBeClassified;
        }
        field(42; "Qty Inspucted As per Parameter"; Decimal)
        {
            Caption = 'Qty Inspucted As per Parameter';
            DataClassification = ToBeClassified;
        }
        field(45; "Qty to Approve"; Decimal)
        {
            Caption = 'Qty to Approve';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
            begin
                if Type = Type::Pre then begin
                    if("Qty to Approve" + "Qty Approved") > "Total Pending Qty" then Error('Please check quantity');
                    "Qty to Reject":="Total Pending Qty" - "Qty to Approve";
                    UpdateQtyToApprove("Qty to Approve");
                end
                else if Type = Type::Post then begin
                        if("Qty to Approve") > "Qty Approved" then Error('Qty to Approve is going exceed');
                        "Qty to Reject":="Total Pending Qty" - "Qty to Approve";
                        UpdateQtyToApprove("Qty to Approve");
                    end;
            end;
        }
        field(46; "Qty to Reject"; Decimal)
        {
            Caption = 'Qty to Reject';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
            begin
                if("Qty to Reject" + "Qty Approved") > "Total PO Quantity" then Error('Please check quantity');
            //   "Qty to Approve" := "Total Pending Qty" - "Qty to Reject";
            //    UpdateQtyToApprove("Qty to Approve");
            end;
        }
        field(49; "Qty Approved"; Decimal)
        {
            Caption = 'Qty Approved';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
            begin
            // "Qty Rejected" := "Total PO Quantity" - "Qty Approved";
            end;
        }
        field(60; "Qty Rejected"; Decimal)
        {
            Caption = 'Qty Rejected';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
            begin
            //"Qty Approved" := "Total PO Quantity" - "Qty Rejected";
            end;
        }
        field(65; "Total Pending Qty"; Decimal)
        {
            Editable = false;
            Caption = 'Total Pending Qty';
            DataClassification = ToBeClassified;
        }
        field(100; Remarks; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(101; "Remarks for receive in store"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(105; "Pre Actual Value"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(150; "PO UOM"; Code[10])
        {
            Caption = 'PO UOM';
            DataClassification = CustomerContent;
            TableRelation = "Unit of Measure".Code;
        }
        field(151; "PO Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; Rejected; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(52; "Item No."; Code[10])
        {
            CalcFormula = lookup("Purchase Line"."No." where("Document No."=field("PO Doc No")));
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Item."No.";
        }
        field(53; "Posting Date"; Date)
        {
            CalcFormula = lookup("Purchase Line"."Posting Date" where("Document No."=field("PO Doc No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(54; "Inward Date"; Date)
        {
            CalcFormula = lookup("Posted Gate Entry Header"."Document Date" where("No."=field("Document No.")));
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {
        //   key(PK; "Type", "Document No.", "Document Line No.", "Line No." ) //old Mk
        key(PK; "Type", "Document No.", "Document Line No.", "Line No.", "PO Doc No") //kartik
        {
            Clustered = true;
        }
    }
    procedure UpdateQtyToApprove(ParaQty: Decimal)
    var
        QualityLine: Record "Quality Specification Line";
        PostedGateEntryItemLine: Record "Posted Gate Entry Item Line";
        PurchaseLine_rec: Record "Purchase Line";
    begin
        QualityLine.Reset();
        QualityLine.SetRange(QualityLine.Type, Rec.Type);
        QualityLine.SetRange("Document No.", Rec."Document No.");
        QualityLine.SetRange("Document Line No.", "Document Line No.");
        QualityLine.SetFilter("Line No.", '<>%1', "Line No.");
        if QualityLine.FindSet()then repeat QualityLine."Qty to Approve":=ParaQty;
                QualityLine."Qty to Reject":=QualityLine."Total Pending Qty" - QualityLine."Qty to Approve";
                QualityLine.Modify();
            until QualityLine.Next() = 0;
        //Kartik/Manoj
        PostedGateEntryItemLine.Reset();
        PostedGateEntryItemLine.SetRange("Gate Entry No.", rec."Document No.");
        if PostedGateEntryItemLine.FindFirst()then begin
            PurchaseLine_rec.Reset();
            PurchaseLine_rec.SetRange("Document No.", PostedGateEntryItemLine."PO Document No.");
            PurchaseLine_rec.SetRange("No.", PostedGateEntryItemLine."Item No.");
            if PurchaseLine_rec.FindFirst()then begin
                PurchaseLine_rec."Rejected Qty":=Rec."Qty to Reject";
                PurchaseLine_rec.Modify();
            end;
        end;
    //Kartik/Manoj
    end;
}
