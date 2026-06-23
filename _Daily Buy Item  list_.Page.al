page 50093 "Daily Buy Item  list"
{
    ApplicationArea = All;
    Caption = 'Mandi List';
    PageType = List;
    SourceTable = "Daily Buy Item header";
    UsageCategory = Lists;
    CardPageId = "Daily Buy Item";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Challan No."; Rec."Challan No.")
                {
                    ApplicationArea = all;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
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
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = all;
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
                }
                field("Average Rate"; Rec."Average Rate")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreatePurchaseOrder)
            {
                ApplicationArea = All;
                Caption = 'Create Purchase Order';
                Image = Order;

                trigger OnAction()
                var
                    HeaderRec: Record "Daily Buy Item header";
                    LineRec: Record "Daily Buy Item  line";
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                    PurchHeaderTemp: Record "Purchase Header";
                    LineNo: Integer;
                begin
                    if Confirm('Do you want to post?')then begin
                        // Get the header record
                        HeaderRec.Get(Rec."No.");
                        // Create Purchase Header
                        PurchHeader.Init();
                        PurchHeader."Document Type":=PurchHeader."Document Type"::Order;
                        PurchHeader."Buy-from Vendor No.":=HeaderRec."Vendor No.";
                        PurchHeader."Buy-from Vendor Name":=HeaderRec."Vendor Name";
                        PurchHeader."Mandi Invoice No.":=HeaderRec."No."; // Custom field?
                        PurchHeader."Order Date":=HeaderRec.Date;
                        PurchHeader.Insert(true);
                        LineRec.SetRange("Document No.", HeaderRec."No.");
                        if LineRec.FindSet()then begin
                            LineNo:=10000;
                            repeat PurchLine.Init();
                                PurchLine."Document Type":=PurchLine."Document Type"::Order;
                                PurchLine."Document No.":=PurchHeader."No.";
                                PurchLine."Line No.":=LineNo;
                                PurchLine."Type":=PurchLine."Type"::Item;
                                PurchLine."No.":=LineRec."item No.";
                                PurchLine."PBT Quantity":=LineRec.Weight;
                                PurchLine."Direct Unit Cost":=LineRec.Rate;
                                PurchLine.Insert();
                                LineNo+=10000;
                            until LineRec.Next() = 0;
                            // Validate important fields after loop
                            LineRec.SetRange("Document No.", HeaderRec."No.");
                            if LineRec.FindFirst()then begin
                                LineRec.TestField(Weight);
                                LineRec.TestField("Filled Bag");
                                LineRec.TestField(Bag);
                                LineRec.TestField("Filled Bag");
                                LineRec.TestField(Rate);
                            end;
                        end;
                        // Update current record (if applicable)
                        Rec."PO No.":=PurchHeader."No.";
                        Rec.Modify();
                        Message('Purchase Order %1 created.', PurchHeader."No.");
                    end;
                end;
            }
            action(CreatePurchaseHeader)
            {
                //This is Not woking 
                Caption = 'Create Purchase Header';
                Image = NewDocument;
                ApplicationArea = All;
                Visible = false;

                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                    VendorRec: Record Vendor;
                    LineNo: Integer;
                    LineRec: Record "Daily Buy Item  line";
                begin
                    // Validate Vendor
                    if not VendorRec.Get(rec."Vendor No.")then Error('Vendor not found.');
                    // Create Purchase Header
                    PurchHeader.Init();
                    PurchHeader."Document Type":=PurchHeader."Document Type"::Order;
                    PurchHeader.Insert(true);
                    PurchHeader.Validate("Buy-from Vendor No.", rec."Vendor No.");
                    PurchHeader.Validate("Order Date", rec.Date);
                    PurchHeader."Mandi Invoice No.":=rec."No.";
                    PurchHeader."Vehicle No.":=rec."Vehicle No.";
                    // PurchHeader."Shortcut Dimension 1 Code" := ''; // Optional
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
                            // Clear(FisAssetRec);
                            // if PurchLine.Type = PurchLine.Type::"Fixed Asset" then begin
                            //     if FisAssetRec.Get(PurchLine."No.") then begin
                            //         PurchLine.Validate(Quantity, PurchLine."PBT Quantity");
                            //     end;
                            // end;
                            // if PurchLine.Type = PurchLine.Type::Item then begin
                            //     Clear(Item_rec);
                            //     if Item_rec.Get(rec."Item No") then begin
                            //         if Item_rec."Purchase Tolrence" = 0 then begin
                            //             PurchLine.Validate(Quantity, PurchLine."PBT Quantity");
                            //         end;
                            //         if Item_rec."Purchase Tolrence" <> 0 then begin
                            //             SavePrevious_Qty := 0;
                            //             SavePrevious_Qty := PurchLine."PBT Quantity";
                            //             Save_Per := 0;
                            //             if Item_rec."Purchase Tolrence" <> 0 then begin
                            //                 Save_Per := round((PurchLine."PBT Quantity" * Item_rec."Purchase Tolrence") / 100);
                            //                 PurchLine.validate(Quantity, (round((PurchLine."PBT Quantity" * Item_rec."Purchase Tolrence") / 100) + PurchLine."PBT Quantity"));
                            //                 PurchLine.Quantity := SavePrevious_Qty;
                            //                 PurchLine.Validate(Quantity, SavePrevious_Qty + Save_Per);
                            //                 if PurchLine."Unit Cost" <> 0 then
                            //                     PurchLine.Validate("Line Amount", PurchLine."PBT Quantity" * PurchLine."Unit Cost");//add MJ 14/11/24
                            //                 PurchLine."Purchase Tolrence" := Save_Per;
                            //                 PurchLine."Calculate Tolrence" := true;
                            //                 PurchLine.Modify();
                            //             end;
                            //         end;
                            //     end;
                            // end;
                            PurchLine.Validate("PBT Quantity", LineRec.Weight);
                            PurchLine.Validate("PBT Quantity", PurchLine."PBT Quantity");
                            PurchLine.Validate("Direct Unit Cost", LineRec.Rate);
                            PurchLine.Insert();
                            LineNo+=10000;
                        until LineRec.Next() = 0;
                        Message('Purchase Order %1 created.', PurchHeader."No.");
                        PAGE.Run(PAGE::"Purchase Order", PurchHeader);
                    end;
                end;
            }
            group(PurchaseList)
            {
                Caption = 'Purchase list';

                action(OpenPurchaseList)
                {
                    Caption = 'Open Purchase list';
                    Promoted = true;
                    PromotedCategory = New;
                    RunObject = page "Purchase Order List";
                    RunPageLink = "Mandi Invoice No."=field("No.");
                    ApplicationArea = all;
                }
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
    trigger OnAfterGetRecord()
    var
        Dailybuyline: Record "Daily Buy Item  line";
    begin
    // Dailybuyline.Reset();
    // Dailybuyline.SetRange("Serial No.", rec."Serial No.");
    // Dailybuyline.SetRange("Vendor No.", rec."Vendor No.");
    // if Dailybuyline.FindSet() then
    //     repeat
    //         if Dailybuyline."Updated Weight" <> 0 then
    //             rec."Total Weight" += Dailybuyline."Updated Weight"
    //         else
    //             rec."Total Weight" += Dailybuyline.Weight;
    //         rec."Total Amount" += Dailybuyline.Amount;
    //     until Dailybuyline.Next = 0;
    // Dailybuyline.Modify();
    // rec.Modify();
    end;
    var Item_rec: Record Item;
    ItemREC: Record Item;
    SavePrevious_Qty: decimal;
    Save_Per: Decimal;
    myInt: Integer;
    NETWEIGHT: Decimal;
    FisAssetRec: record "Fixed Asset";
}
