tableextension 50016 GateEntryLineExtn extends "Gate Entry Line"
{
    fields
    {
        // modify("Challan No.")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         GIH: Record "Gate Entry Header";
        //     begin
        //         Clear(GIH);
        //         if GIH.Get("Entry Type", "Gate Entry No.") then begin
        //             GIH.TestField("Vendor No.");
        //             Rec."Vendor No." := GIH."Vendor No.";
        //         end;
        //     end;
        // }
        field(50001; "Source No. 2"; Code[20])
        {
            Caption = 'Source No. 2';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
            begin
                Rec.validate("Source No.", "Source No. 2");
            end;
            trigger OnLookup()
            begin
                GateEntryHeader.Get("Entry Type", "Gate Entry No.");
                case Rec."Source Type" of "Source Type"::"Sales Shipment": begin
                    SalesShipHeader.Reset();
                    SalesShipHeader.FilterGroup(2);
                    SalesShipHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                    SalesShipHeader.FilterGroup(0);
                    if Page.RunModal(0, SalesShipHeader) = Action::LookupOK then Validate("Source No. 2", SalesShipHeader."No.");
                end;
                "Source Type"::"Sales Return Order": begin
                    SalesHeader.Reset();
                    SalesHeader.FilterGroup(2);
                    SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Return Order");
                    SalesHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                    SalesHeader.SetRange("Bill-to Customer No.", GateEntryHeader."Vendor No.");
                    SalesHeader.FilterGroup(0);
                    if Page.RunModal(0, SalesHeader) = Action::LookupOK then Validate("Source No. 2", SalesHeader."No.");
                end;
                "Source Type"::"Sale Credit Memo": // AB
 begin
                    SalesHeader.Reset();
                    SalesHeader.FilterGroup(2);
                    SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Credit Memo");
                    SalesHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                    SalesHeader.SetRange("Bill-to Customer No.", GateEntryHeader."Vendor No.");
                    SalesHeader.FilterGroup(0);
                    if Page.RunModal(0, SalesHeader) = Action::LookupOK then Validate("Source No. 2", SalesHeader."No.");
                end;
                "Source Type"::"Sale Order": // AB
 begin
                    SalesHeader.Reset();
                    SalesHeader.FilterGroup(2);
                    SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
                    SalesHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                    SalesHeader.SetRange("Bill-to Customer No.", GateEntryHeader."Vendor No.");
                    SalesHeader.FilterGroup(0);
                    if Page.RunModal(0, SalesHeader) = Action::LookupOK then Validate("Source No. 2", SalesHeader."No.");
                end;
                "Source Type"::"Purchase Order": begin
                    PurchHeader.Reset();
                    PurchHeader.FilterGroup(2);
                    PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Order);
                    PurchHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                    PurchHeader.SetRange(PurchHeader."Buy-from Vendor No.", GateEntryHeader."Vendor No.");
                    PurchHeader.FilterGroup(0);
                    if Page.RunModal(0, PurchHeader) = Action::LookupOK then Validate("Source No. 2", PurchHeader."No.");
                end;
                "Source Type"::"Purchase Return Shipment": begin
                    ReturnShipHeader.Reset();
                    ReturnShipHeader.FilterGroup(2);
                    ReturnShipHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                    ReturnShipHeader.FilterGroup(0);
                    if Page.RunModal(0, ReturnShipHeader) = Action::LookupOK then Validate("Source No. 2", ReturnShipHeader."No.");
                end;
                "Source Type"::"Transfer Receipt": begin
                    TransHeader.Reset();
                    TransHeader.FilterGroup(2);
                    TransHeader.SetRange("Transfer-to Code", GateEntryHeader."Location Code");
                    TransHeader.FilterGroup(0);
                    if Page.RunModal(0, TransHeader) = Action::LookupOK then Validate("Source No. 2", TransHeader."No.");
                end;
                "Source Type"::"Transfer Shipment": begin
                    TransShptHeader.Reset();
                    TransShptHeader.FilterGroup(2);
                    TransShptHeader.SetRange("Transfer-from Code", GateEntryHeader."Location Code");
                    TransShptHeader.FilterGroup(0);
                    if Page.RunModal(0, TransShptHeader) = Action::LookupOK then Validate("Source No. 2", TransShptHeader."No.");
                end;
                // "Source Type"::"Sales Return Order":
                //     begin
                //         SalesheaderREC.Reset();
                //         SalesheaderREC.FilterGroup(2);
                //         SalesheaderREC.SetRange("Document Type", SalesheaderREC."Document Type"::Order);
                //         SalesheaderREC.SetRange("Location Code", GateEntryHeader."Location Code");
                //         SalesheaderREC.SetRange(SalesheaderREC."Sell-to Customer No.", GateEntryHeader."Vendor No.");
                //         SalesheaderREC.FilterGroup(0);
                //         if Page.RunModal(0, SalesheaderREC) = Action::LookupOK then
                //             Validate("Source No. 2", SalesheaderREC."No.");
                //     end;
                end;
            ///
             // begin
            //     if "Source Type" = "Source Type"::" " then
            //         Error(SourceTypeErr, FieldCaption("Line No."), "Line No.");
            //     if "Source No." <> "Source No." then
            //         "Source Name" := '';
            //     if "Source No." = '' then begin
            //         "Source Name" := '';
            //         exit;
            //     end;
            //     case "Source Type" of
            //         "Source Type"::"Sale Order":
            //             begin
            //                 Salesheader2.Get(Salesheader2."Document Type"::Order, "Source No.");
            //                 "Source  Name" := CopyStr(Salesheader2."Bill-to Name", 1, MaxStrLen("Source Name"));
            //             end;
            //     end;
            // end;
            end;
        }
        // field(50000; "Vendor No."; Code[20])
        // {
        //     Caption = 'Vendor No.';
        //     DataClassification = ToBeClassified;
        //     TableRelation = Vendor."No.";
        // }
        field(50002; "Source  Name"; Code[100])
        {
            Caption = 'Source Name';
            DataClassification = ToBeClassified;
        }
        modify("Source No.")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
            GateEntryHeader: Record "Gate Entry Header";
        begin
            GateEntryHeader.Reset();
            GateEntryHeader.SetRange("Entry Type", Rec."Entry Type");
            GateEntryHeader.SetRange("No.", Rec."Gate Entry No.");
            if GateEntryHeader.FindFirst()then begin
                Rec."Challan No.":=GateEntryHeader."Challan No.";
                Rec."Challan Date":=GateEntryHeader."Challan Date";
            end;
        //add
        //  Rec.validate("Source No.", "Source No. 2");
        // case Rec."Source Type" of
        //     "Source Type"::"Sale Order":
        //         begin
        //             SalesheaderREC.Reset();
        //             SalesheaderREC.FilterGroup(2);
        //             SalesheaderREC.SetRange("Document Type", SalesheaderREC."Document Type"::Order);
        //             SalesheaderREC.SetRange("Location Code", GateEntryHeader."Location Code");
        //             SalesheaderREC.SetRange(SalesheaderREC."Sell-to Customer No.", GateEntryHeader."Vendor No.");
        //             SalesheaderREC.FilterGroup(0);
        //             if Page.RunModal(0, SalesheaderREC) = Action::LookupOK then
        //                 Validate("Source No. 2", SalesheaderREC."No.");
        //         end;
        // end;
        end;
        }
    }
    var PurchHeader: Record "Purchase Header";
    SalesShipHeader: Record "Sales Shipment Header";
    TransHeader: Record "Transfer Header";
    SalesHeader: Record "Sales Header";
    SalesheaderREC: Record "Sales Header";
    OUTwardGAteENtheader: Record 18603;
    ReturnShipHeader: Record "Return Shipment Header";
    TransShptHeader: Record "Transfer Shipment Header";
    Salesheader2: Record "Sales Header";
    GateEntryHeader: Record "Gate Entry Header";
    SourceTypeErr: Label 'Source Type must not be blank in %1 %2.', Comment = ' %1= FieldCaption("Line No."),  %2 = "Line No."';
}
