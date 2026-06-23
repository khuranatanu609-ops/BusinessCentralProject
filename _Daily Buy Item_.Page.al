page 50096 "Daily Buy Item"
{
    Caption = 'Mandi Items';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Daily Buy Item header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    var
                        DAIlyheader: Record "Daily Buy Item header";
                    begin
                        rec.Date:=Today;
                    end;
                }
                // field("Item No"; Rec."Item No")
                // {
                //     ApplicationArea = all;
                // }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                // field(Name; Rec.Name)
                // {
                //     ApplicationArea = all;
                // }
                field("RPO No."; Rec."PO No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Date"; Rec."Date")
                {
                    ApplicationArea = all;
                // Editable = false;
                }
                field("Total Weight"; Rec."Total Weight")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Total Amount';
                }
                field("Average Rate"; Rec."Average Rate")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Visible = false;
                }
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = all;
                }
                field("Driver Name"; Rec."Driver Name")
                {
                    ApplicationArea = all;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = all;
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = all;
                }
                field("Challan No."; Rec."Challan No.")
                {
                    ApplicationArea = all;
                }
            }
            part("Mandi Items list"; "Daily Buy Item card")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Document No."=field("No.");
            // UpdatePropagation = Both;
            }
        }
        area(FactBoxes)
        {
            part("Mandi Details FactBox"; "Mandi Details FactBox")
            {
                ApplicationArea = Basic, Suite;
                SubPageLink = "Vendor No."=field("Vehicle No."), "Starting Date"=field(Date);
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreatePurchaseHeader)
            {
                Caption = 'Create Purchase Order';
                Image = NewDocument;
                ApplicationArea = all;
                Visible = false;

                // ApplicationArea = All;
                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                    VendorRec: Record Vendor;
                    LineNo: Integer;
                    DAIYLINE: Record "Daily Buy Item  line";
                    ItemRec: Record Item;
                begin
                    if Confirm('Do you want to post?')then begin
                        if not VendorRec.Get(rec."Vendor No.")then Error('Vendor not found.');
                        // Create Purchase Header
                        PurchHeader.Init();
                        PurchHeader."Document Type":=PurchHeader."Document Type"::Order;
                        PurchHeader.Insert(true);
                        PurchHeader.Validate("Buy-from Vendor No.", rec."Vendor No.");
                        PurchHeader.Validate("Order Date", rec.Date);
                        PurchHeader."Purchaser Code":=rec."Purchaser Code";
                        PurchHeader."Mandi Invoice No.":=rec."No.";
                        PurchHeader."Vehicle No.":=rec."Vehicle No.";
                        PurchHeader.Insert();
                        // PurchHeader."Shortcut Dimension 1 Code" := ''; // Optional
                        PurchHeader.Modify(true);
                        LineNo:=10000;
                        if Rec."Item No" <> '' then begin
                            PurchLine.Init();
                            PurchLine."Document Type":=PurchLine."Document Type"::Order;
                            PurchLine."Document No.":=PurchHeader."No.";
                            PurchLine."Line No.":=LineNo;
                            PurchLine.Type:=PurchLine.Type::Item;
                            PurchLine.Validate("No.", Rec."Item No");
                            PurchLine.Validate(Quantity, Rec."Total Weight");
                            PurchLine."Direct Unit Cost":=rec."Total Amount";
                            PurchLine.Insert();
                        end;
                        Message('Purchase Order %1 created.', PurchHeader."No.");
                    // PAGE.Run(PAGE::"Purchase Order", PurchHeader);
                    end;
                end;
            }
            action(OpenPurchaseList)
            {
                ApplicationArea = all;
                Caption = 'Open Purchase list';
                RunObject = page "Purchase Order List";
                RunPageLink = "Mandi Invoice No."=field("No.");
            }
            action(CheckPost)
            {
                Caption = 'Create Purchase Order';
                Image = NewDocument;
                ApplicationArea = All;

                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                    VendorRec: Record Vendor;
                    LineNo: Integer;
                    DAIYLINE: Record "Daily Buy Item  line";
                    LineRec: Record "Daily Buy Item  line";
                    iTemRec: Record Item;
                begin
                    if rec."PO No." = '' then begin
                        if Confirm('Do you want to post?')then begin
                            if not VendorRec.Get(rec."Vendor No.")then Error('Vendor not found.');
                            PurchHeader.Init();
                            PurchHeader."Document Type":=PurchHeader."Document Type"::Order;
                            PurchHeader.Insert(true);
                            PurchHeader.Validate("Buy-from Vendor No.", rec."Vendor No.");
                            PurchHeader.Validate("Order Date", rec.Date);
                            // PurchHeader.Validate("Location Code",VendorRec."Location Code");
                            PurchHeader."Mandi Invoice No.":=rec."No.";
                            PurchHeader."Vehicle No.":=rec."Vehicle No.";
                            PurchHeader.Validate("Location Code", 'HO');
                            PurchHeader.Modify(true);
                            LineRec.SetRange("Document No.", rec."No.");
                            if LineRec.FindSet()then begin
                                LineNo:=10000;
                                repeat PurchLine.Init();
                                    PurchLine."Document Type":=PurchLine."Document Type"::Order;
                                    PurchLine."Document No.":=PurchHeader."No.";
                                    PurchLine."Line No.":=LineNo;
                                    PurchLine."Type":=PurchLine."Type"::Item;
                                    PurchLine.Validate("No.", LineRec."item No.");
                                    PurchLine.Validate("PBT Quantity", LineRec."Fill Weight");
                                    PurchLine.Validate(PurchLine."PBT Quantity");
                                    PurchLine.Validate("Direct Unit Cost", LineRec.Rate);
                                    //  iTemRec.Reset();
                                    // if iTemRec.Get(PurchLine."No.")then
                                    PurchLine.Validate(PurchLine.Quantity, LineRec."Fill Weight"); //LineRec."Fill Weight"+(LineRec."Fill Weight"*iTemRec."Purchase Tolrence")/100);
                                    // PurchLine.Validate(PurchLine."Calculate Tolrence",true);
                                    PurchLine.Insert();
                                    LineNo+=10000;
                                until LineRec.Next() = 0;
                                PurchLine.Modify();
                                REC."PO No.":=PurchHeader."No.";
                                DAIYLINE.Reset();
                                DAIYLINE.SetRange("Document No.", rec."No.");
                                if DAIYLINE.FindSet()then begin
                                    repeat DAIYLINE."PO No.":=rec."PO No.";
                                        DAIYLINE.Modify();
                                    until DAIYLINE.Next() = 0;
                                end;
                                Message('Purchase Order %1 created.', PurchHeader."No.");
                                PAGE.Run(PAGE::"Purchase Order", PurchHeader);
                            end;
                        end;
                    end
                    else
                        Error('You have already Created Purchase order.');
                end;
            }
            action("Mandi Receipt")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = New;
                Caption = 'Mandi Receipt';
                Image = Receipt;

                trigger OnAction()
                var
                    DailyRec: Record "Daily Buy Item header";
                begin
                    DailyRec.Reset();
                    DailyRec.SetRange("No.", rec."No.");
                    DailyRec.SetRange("Vendor No.", Rec."Vendor No.");
                    Report.RunModal(Report::"Mandi Receipt", true, true, DailyRec);
                end;
            }
        }
    }
}
