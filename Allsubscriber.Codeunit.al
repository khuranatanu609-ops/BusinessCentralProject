codeunit 50000 Allsubscriber
{
    Permissions = tabledata "Bank Account Ledger Entry"=RIMD;

    trigger OnRun()
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeFinalizePosting', '', false, false)]
    local procedure KeepSalesOrdersAfterInvoiced(var SalesHeader: Record "Sales Header"; var EverythingInvoiced: Boolean)
    begin
        if(SalesHeader."Document Type" = SalesHeader."Document Type"::Order) Or (SalesHeader."Document Type" = SalesHeader."Document Type"::"Blanket Order") or (SalesHeader."Document Type" = SalesHeader."Document Type"::Quote) or (SalesHeader."Document Type" = SalesHeader."Document Type"::"Blanket Order")then EverythingInvoiced:=false;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforeFinalizePosting', '', false, false)]
    local procedure KeepPurchOrdersAfterInvoiced(var PurchaseHeader: Record "Purchase Header"; var EverythingInvoiced: Boolean)
    begin
        if(PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order) Or (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Blanket Order") or (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Quote) or (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Blanket Order")then EverythingInvoiced:=false;
    end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", OnBeforeCheckEmptyQuantity, '', false, false)]
    // local procedure OnBeforeCheckEmptyQuantity(ItemJnlLine: Record "Item Journal Line"; var IsHandled: Boolean)
    // var
    //     //  IsHandled: Boolean;
    //     Text007: Label 'qty Blank';
    // begin
    //     if ItemJnlLine."Invoiced Qty. (Base)" <> 0 then
    //         exit;
    //     IsHandled := false;
    //     OnBeforeCheckEmptyQuantity(ItemJnlLine, IsHandled);
    //     if IsHandled then
    //         exit;
    //     if ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Output then begin
    //         if (ItemJnlLine."Output Quantity (Base)" = 0) and (ItemJnlLine."Scrap Quantity (Base)" = 0) and
    //            ItemJnlLine.TimeIsEmpty() and (ItemJnlLine."Invoiced Qty. (Base)" = 0)
    //         then
    //             Error(ErrorInfo.Create(Text007, true))
    //     end else
    //         if (ItemJnlLine."Quantity (Base)" = 0) then
    //             Error(ErrorInfo.Create(Text007, true));
    // end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeInsertInvoiceHeader, '', false, false)]
    local procedure OnBeforeInsertInvoiceHeader(SalesHeader: Record "Sales Header"; var IsHandled: Boolean; var SalesInvHeader: Record "Sales Invoice Header")
    begin
        SalesInvHeader."Mode of Transport":=SalesHeader."Mode of Transport";
        //  SalesInvHeader."Broker Name 1" := SalesHeader."Broker Name ";
        SalesInvHeader."Driver Name":=SalesHeader."Driver Name";
        SalesInvHeader."NOTIFY PARTY 1":=SalesHeader."Notify Party 1";
        SalesInvHeader."NOTIFY PARTY 2":=SalesHeader."Notify Party 2";
    end;
    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateShipToOptions(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)", "Alternate Shipping Address", "Custom Address"; var IsHandled: Boolean)
    begin
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeTestStatusOpen, '', false, false)]
    local procedure "Purchase Line_OnBeforeTestStatusOpen"(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; xPurchaseLine: Record "Purchase Line"; CallingFieldNo: Integer; var IsHandled: Boolean)
    begin
        IsHandled:=true;
    end;
    // [EventSubscriber(ObjectType::Page, Page::"Sales Order", OnBeforeValidateShipToOptions, '', false, false)]
    // local procedure Shiptocodemodify(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)","Alternate Shipping Address","Custom Address"; var IsHandled: Boolean)
    // var
    //     SaleslineRec: Record "Sales Line";
    // begin
    //     if ShipToOptions = ShipToOptions::"Alternate Shipping Address" then begin
    //         IsHandled := true;
    //         SaleslineRec.Reset();
    //         SaleslineRec.SetRange("Document No.", SalesHeader."No.");
    //         if SaleslineRec.FindFirst() then begin
    //             repeat
    //             //SaleslineRec.
    //             until SaleslineRec.Next() = 0;
    //         end;
    //     end;
    // end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPostInvoice, '', false, false)] //LK Due Date
    local procedure "Purch.-Post_OnAfterPostInvoice"(var PurchHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; TotalPurchLine: Record "Purchase Line"; TotalPurchLineLCY: Record "Purchase Line"; CommitIsSupressed: Boolean; var VendorLedgerEntry: Record "Vendor Ledger Entry")
    var
        VendLE: Record "Vendor Ledger Entry";
    begin
        // Safety check: Ensure that VendorLedgerEntry has a valid entry
        if VendorLedgerEntry."Entry No." <> 0 then begin
            VendLE.Get(VendorLedgerEntry."Entry No.");
            VendLE."Due Date":=PurchHeader."Due Date";
            VendLE.Modify();
        end;
    end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInitItemLedgEntry, '', true, true)]
    // local procedure OnBeforeInsertItemLedgerEntry(var ItemJournalLine: Record "Item Journal Line"; var ItemLedgEntryNo: Integer; var NewItemLedgEntry: Record "Item Ledger Entry")
    // var
    //     PurchLine: Record "Purchase Line";
    // begin
    //     // if ItemJournalLine."Document Type" = ItemJournalLine."Document Type"::"Purchase Receipt" then begin
    //     // Try to get the Purchase Line from Document No. + Line No.
    //     PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
    //     PurchLine.SetRange("Document No.", ItemJournalLine."Order No.");
    //     PurchLine.SetRange("Line No.", ItemJournalLine."Order Line No.");
    //     if PurchLine.FindFirst() then begin
    //         NewItemLedgEntry."Purchase Order No" := PurchLine."Document No.";
    //     end;
    //     NewItemLedgEntry.Modify();
    // end;
    //  end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnPostDistributeItemChargeOnAfterCalcAmountToAssign, '', false, false)]
    // local procedure "OnPostItemJnlLineJobConsumptionOnAfterItemLedgEntrySetFilters"(TempItemLedgerEntry: Record "Item Ledger Entry"; var PurchaseLine: Record "Purchase Line")
    // begin
    //     TempItemLedgerEntry."Purchase Order No" := PurchaseLine."Document No.";
    //     TempItemLedgerEntry.Modify();
    //     //  ItemLedgEntry."Purchase Order Qty":=PurchLine.
    // end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", 'OnCalcTotalAvailQtyToPickOnAfterCalcQtyInWhseBase', '', false, false)]
    local procedure OnAfterWhseEntryInsert(var WarehouseEntry: Record "Warehouse Entry")
    var
        PurchLine: Record "Purchase Line";
        WhseActivLine: Record "Warehouse Activity Line";
    begin
        // Match Purchase Line from Whse. Activity Line
        if(WhseActivLine."Source Document" = WhseActivLine."Source Document"::"Purchase Order")then begin
            if PurchLine.Get(WhseActivLine."Source Subtype", WhseActivLine."Source No.", WhseActivLine."Source Line No.")then begin
                WarehouseEntry.Rate:=PurchLine."Unit Price (LCY)";
                WarehouseEntry.Amount:=PurchLine."Line Amount";
                WarehouseEntry.Modify();
            end;
        end;
    end;
    //Aditya
    // [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforePost', '', false, false)]
    // local procedure ValidateOrderPosting(Rec: Record "Purchase Header"; var IsHandled: Boolean)
    // var
    //     ValidityEndDate: Date;
    // begin
    //     // Calculate the validity end date
    //     if Rec."Order Date" = 0D then
    //         exit;
    //     ValidityEndDate := Rec."Order Date" + Rec."Validity Days";
    //     // Allow posting within validity period
    //     if Today() <= ValidityEndDate then
    //         exit;
    //     // Block posting if today is beyond the validity period
    //     Error('You are not able to post the document because the validity period has expired.');
    // end;
    //Aditya
    //LK
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", OnAfterInsertInvoiceLineFromReceiptLine, '', false, false)]
    local procedure OnAfterInsertInvoiceLineFromReceiptLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchRcptLine2: Record "Purch. Rcpt. Line"; TransferLine: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderRec: Record "Purch. Rcpt. Header";
    begin
        PurchLine."Shortcut Dimension 1 Code":=PurchRcptLine."Shortcut Dimension 1 Code";
        PurchLine."Shortcut Dimension 2 Code":=PurchRcptLine."Shortcut Dimension 2 Code";
        PurchaseHeaderRec.Reset();
        PurchaseHeaderRec.SetRange("No.", PurchRcptLine."Document No.");
        if PurchaseHeaderRec.FindFirst()then;
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("No.", PurchLine."Document No.");
        if PurchaseHeader.FindFirst()then begin
            //   PurchaseHeader."Shortcut Dimension 1 Code" := PurchaseHeaderRec."Shortcut Dimension 1 Code";
            PurchaseHeader.Narration:=PurchaseHeaderRec.Narration;
            PurchaseHeader.Modify();
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post", 'OnBeforeCode', '', false, false)]
    local procedure OnBeforeCode(var ItemJournalLine: Record "Item Journal Line"; var HideDialog: Boolean; var SuppressCommit: Boolean; var IsHandled: Boolean)
    begin
        if ItemJournalLine."Journal Batch Name" = 'UNLOADING' then HideDialog:=true;
    end;
    //ADARSH
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptHeaderInsert, '', false, false)]
    local procedure OnBeforeSalesShptHeaderInsert(var SalesShptHeader: Record "Sales Shipment Header"; SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; var IsHandled: Boolean; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary; WhseReceive: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; WhseShip: Boolean; InvtPickPutaway: Boolean)
    var
        salesshipline: Record "Sales Shipment Line";
    begin
        //  Message(Format(SalesHeader."Posting No. Series" + '  >>   ' + Format(SalesShptHeader."Posting No. Series")));
        SalesShptHeader."posting No":=SalesHeader."Posting No.";
        //   SalesShptHeader."Broker Name 1" := SalesHeader."Broker Name ";
        SalesShptHeader."WORK DESCRIPTION 1":=SalesHeader."WORK DESCRIPTION 1";
    end;
    //Item Jnl Lk
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', true, true)]
    local procedure OnAfterInitItemLedgEntry(VAR NewItemLedgEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line"; VAR ItemLedgEntryNo: Integer)
    var
        PurchaseLineNew: Record "purchase header";
    begin
        NewItemLedgEntry.Remark:=ItemJournalLine.Remark end;
    //Manoj 
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPostPurchaseDoc', '', false, false)]
    procedure OnAfterPostPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20]; CommitIsSupressed: Boolean)
    var
        UnlodingDetail: Record "Unloading Details";
        PostedGateEntry: Record "Posted Gate Entry Attachment";
        PGEIL: Record "Posted Gate Entry Item Line";
        UnloadingDetails: Record "Unloading Details";
        PurRecHeader: Record "Purch. Rcpt. Line";
        ItemJou: Record "Item Journal Line";
        LineNo: Integer;
        WeightDe: Decimal;
        ReserveEntry: Record "Reservation Entry";
        REntry: Record "Reservation Entry";
        ItemJouPost: Codeunit "Item Jnl.-Post Line";
        itemRec: Record Item;
        ILE: Record "Item Ledger Entry";
        PurchRcpt_rec: Record "Purch. Rcpt. Header";
        //
        // ReserveEntryRec: Record "Reservation Entry";
        // REntryRec: Record "Reservation Entry";
        // ItemJouPostRec: Codeunit "Item Jnl.-Post Line";
        // Item_Rec: Record Item;
        // ILERec: Record "Item Ledger Entry";
        // PurchRcpt: Record "Purch. Rcpt. Header";
        // PurRecHeaderRec: Record "Purch. Rcpt. Line";
        // ItemJouRec: Record "Item Journal Line";
        // LineNo_Rec: Integer;
        // PostedGateEntry_Rec: Record "Posted Gate Entry Attachment";
        // PurchlineRec: Record "Purchase Line";
        QualityLine: Record "Quality Specification Line";
        ReservationEntry: Record "Reservation Entry";
        LastEntryNo: Integer;
        ItemLedgerEntry_gRec: Record "Item Ledger Entry";
        ItemJour: Record "Item Journal Line";
        LocationRec: Record Location;
        ItemJouPostNew: Codeunit "Item Jnl.-Post";
        ItemRecNew: Record Item;
        PurRecLine: Record "Purch. Rcpt. Line";
        LineNoNew: Integer;
        PurchaseHdr: Record "Purchase Header";
    begin
    //LP Start comment 
    // Message('GRN Successfully ' + Format(PurchRcpHdrNo));
    // PurchaseHdr.Reset();
    // PurchaseHdr.SetRange("Document Type", PurchaseHdr."Document Type"::Order);
    // if PurchaseHdr.FindFirst() then begin
    //     if Confirm('Do you want to allocate unloading location?') then begin
    //         Clear(PurchRcpt_rec);
    //         if PurchRcpt_rec.get(PurchRcpHdrNo) then;
    //         ItemJou.Reset();
    //         ItemJou.setrange("Journal Template Name", 'ITEM');
    //         ItemJou.setrange("Journal Batch Name", 'UNLOADING');
    //         ItemJou.DeleteAll();
    //         REntry.Reset();
    //         REntry.setrange("Source ID", 'ITEM');
    //         REntry.setrange(REntry."Source Batch Name", 'UNLOADING');
    //         REntry.DeleteAll();
    //         LineNo := 10000;
    //         PurRecHeader.Reset();
    //         PurRecHeader.SetRange(PurRecHeader."Document No.", PurchRcpHdrNo);
    //         PurRecHeader.SetFilter(Quantity, '<>0');
    //         if PurRecHeader.FindFirst() then
    //             repeat
    //                 ILE.Reset();
    //                 ILE.SetRange("Document No.", PurRecHeader."Document No.");
    //                 ILE.SetRange("Document Line No.", PurRecHeader."Line No.");
    //                 if ILE.FindFirst() then begin
    //                     // PGEIL
    //                     ItemJou.Init();
    //                     ItemJou."Journal Template Name" := 'ITEM';
    //                     ItemJou."Journal Batch Name" := 'UNLOADING';
    //                     ItemJou."Line No." := LineNo;
    //                     ItemJou.Validate("Entry Type", ItemJou."Entry Type"::"Negative Adjmt.");
    //                     ItemJou.Validate(ItemJou."Posting Date", Today());
    //                     ItemJou."Document No." := PurRecHeader."Document No.";
    //                     ItemJou.Validate(ItemJou."Item No.", PurRecHeader."No.");
    //                     //ItemJou.Validate(ItemJou.Quantity, ILE.Quantity);//0check it
    //                     ItemJou.Validate(ItemJou.Quantity, PurRecHeader."Final Weight");//0check it
    //                     ItemJou.Validate(ItemJou."Location Code", PurRecHeader."Location Code");
    //                     ItemJou.Validate(ItemJou."Variant Code", PurRecHeader."Variant Code");
    //                     ItemJou.Insert();
    //                     REntry.Reset();
    //                     if REntry.FindLast() then;
    //                     ReserveEntry.Init();
    //                     ReserveEntry."Entry No." := REntry."Entry No." + 1;
    //                     ReserveEntry.Positive := false;
    //                     ReserveEntry.Validate("Location Code", ItemJou."Location Code");
    //                     ReserveEntry.Validate("Item No.", ItemJou."Item No.");
    //                     ReserveEntry."Reservation Status" := ReserveEntry."reservation status"::Prospect;
    //                     ReserveEntry."Creation Date" := Today;
    //                     ReserveEntry."Source Type" := 83;
    //                     ReserveEntry."Source Subtype" := 3;
    //                     ReserveEntry."Source ID" := 'ITEM';
    //                     ReserveEntry."Source Batch Name" := 'UNLOADING';
    //                     ReserveEntry."Source Ref. No." := LineNo;
    //                     ReserveEntry."Shipment Date" := Today;
    //                     ReserveEntry."Created By" := UserId;
    //                     ReserveEntry."Item Tracking" := ILE."Item Tracking";
    //                     ReserveEntry."Variant Code" := ILE."Variant Code";
    //                     ReserveEntry.VALIDATE("Expiration Date", ItemJou."Expiration Date");
    //                     ReserveEntry.VALIDATE("New Expiration Date", ItemJou."Expiration Date");
    //                     ReserveEntry.VALIDATE(ReserveEntry."Warranty Date", ItemJou."Warranty Date");
    //                     // ReserveEntry.Validate(Quantity, -ILE.Quantity);
    //                     // ReserveEntry.Validate(ReserveEntry."Quantity (Base)", -ILE.Quantity);
    //                     // ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", -ILE.Quantity);
    //                     // ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", -ILE.Quantity);
    //                     //Aditya
    //                     ReserveEntry.Validate(Quantity, -PurRecHeader."Final Weight");
    //                     ReserveEntry.Validate(ReserveEntry."Quantity (Base)", -PurRecHeader."Final Weight");
    //                     ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", -PurRecHeader."Final Weight");
    //                     ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", -PurRecHeader."Final Weight");
    //                     //Aditya
    //                     ReserveEntry.Validate("Lot No.", ILE."Lot No.");
    //                     ReserveEntry.validate(ReserveEntry."Appl.-to Item Entry", ILE."Entry No.");
    //                     ReserveEntry.Insert;
    //                     PostedGateEntry.Reset();
    //                     PostedGateEntry.SetRange(PostedGateEntry."Receipt No.", PurchRcpHdrNo);
    //                     PostedGateEntry.SetRange(PostedGateEntry."Entry Type", PostedGateEntry."Entry Type"::Inward);
    //                     if PostedGateEntry.FindFirst() then begin
    //                         WeightDe := 0;
    //                         UnloadingDetails.Reset();
    //                         UnloadingDetails.SetRange("Gate Entry No.", PostedGateEntry."Gate Entry No.");
    //                         UnloadingDetails.SetRange("PO No.", PurchRcpt_rec."Order No.");
    //                         UnloadingDetails.SetRange("PO Line No.", PurRecHeader."Line No.");
    //                         if UnloadingDetails.FindFirst() then
    //                             repeat
    //                                 LineNo += 10000;
    //                                 ItemJou.Init();
    //                                 ItemJou."Journal Template Name" := 'ITEM';
    //                                 ItemJou."Journal Batch Name" := 'UNLOADING';
    //                                 ItemJou."Line No." := LineNo;
    //                                 ItemJou.Validate("Entry Type", ItemJou."Entry Type"::"Positive Adjmt.");
    //                                 ItemJou.Validate(ItemJou."Posting Date", Today());
    //                                 ItemJou."Document No." := PurRecHeader."Document No.";
    //                                 ItemJou."Document No." := PurRecHeader."Document No.";
    //                                 ItemJou.Validate(ItemJou."Item No.", PurRecHeader."No.");
    //                                 ItemJou.Validate(ItemJou."Variant Code", UnloadingDetails."Variant Code");
    //                                 ItemJou.Validate(ItemJou."Location Code", UnloadingDetails."Location Code");
    //                                 if UnloadingDetails."Bin Code" <> '' then
    //                                     ItemJou.Validate(ItemJou."Bin Code", UnloadingDetails."Bin Code");
    //                                 ItemJou.Validate(ItemJou.Quantity, UnloadingDetails.Weight);
    //                                 ItemJou.Insert();
    //                                 WeightDe += UnloadingDetails.Weight;
    //                                 //   Message(ItemJou."Bin Code");
    //                                 Clear(itemRec);
    //                                 if itemRec.Get(ItemJou."Item No.") and (itemRec."Item Tracking Code" <> '') then begin
    //                                     REntry.Reset();
    //                                     if REntry.FindLast() then;
    //                                     ReserveEntry.Init();
    //                                     ReserveEntry."Entry No." := REntry."Entry No." + 1;
    //                                     ReserveEntry.Positive := true;
    //                                     ReserveEntry.Validate("Location Code", ItemJou."Location Code");
    //                                     ReserveEntry.Validate("Item No.", ItemJou."Item No.");
    //                                     ReserveEntry."Reservation Status" := ReserveEntry."reservation status"::Prospect;
    //                                     ReserveEntry."Creation Date" := Today;
    //                                     ReserveEntry."Source Type" := 83;
    //                                     ReserveEntry."Source Subtype" := 2;
    //                                     ReserveEntry."Source ID" := 'ITEM';
    //                                     ReserveEntry."Source Batch Name" := 'UNLOADING';
    //                                     ReserveEntry."Source Ref. No." := LineNo;
    //                                     ReserveEntry."Expected Receipt Date" := Today;
    //                                     ReserveEntry."Created By" := UserId;
    //                                     ReserveEntry."Item Tracking" := ILE."Item Tracking";
    //                                     ReserveEntry.VALIDATE("Expiration Date", ItemJou."Expiration Date");
    //                                     ReserveEntry.VALIDATE("New Expiration Date", ItemJou."Expiration Date");
    //                                     ReserveEntry.VALIDATE(ReserveEntry."Warranty Date", ItemJou."Warranty Date");
    //                                     ReserveEntry.VALIDATE(ReserveEntry."Variant Code", ItemJou."Variant Code");
    //                                     ReserveEntry.Validate(Quantity, ItemJou.Quantity);
    //                                     ReserveEntry.Validate(ReserveEntry."Quantity (Base)", ItemJou.Quantity);
    //                                     ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", ItemJou.Quantity);
    //                                     ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", ItemJou.Quantity);
    //                                     ReserveEntry.Validate("Lot No.", ILE."Lot No.");
    //                                     ReserveEntry.Validate("New Lot No.", ILE."Lot No.");
    //                                     ReserveEntry.Insert;
    //                                 end;
    //                             until UnloadingDetails.Next() = 0;
    //                     end;
    //                 end;
    //             until PurRecHeader.Next() = 0;
    //         ItemJou.Reset();
    //         ItemJou.setrange("Journal Template Name", 'ITEM');
    //         ItemJou.setrange("Journal Batch Name", 'UNLOADING');
    //         if ItemJou.FindFirst() then
    //             repeat
    //                 ItemJnlPostD.SetSuppressCommit(true);
    //                 ItemJnlPostD.RUN(ItemJou)
    //             //  ItemJouPost.RunWithCheck(ItemJou);
    //             until ItemJou.Next() = 0;
    //         PurchRcpt_rec."Allocated Location" := true;
    //         PurchRcpt_rec.Modify();
    //         Message('Allocated');
    //     end;
    //Aditya
    //if CompanyName = '02012025|RICE' then begin
    // if Confirm('Do you want to allocate Rejected location?') then begin
    //     ItemJour.Reset();
    //     ItemJour.SetRange("Journal Template Name", 'TRANSFER');
    //     ItemJour.SetRange("Journal Batch Name", 'REJECTED');
    //     ItemJour.DeleteAll();
    //     LineNoNew := 10000;
    //     PurRecLine.Reset();
    //     PurRecLine.SetRange("Document No.", PurchRcpHdrNo);
    //     PurRecLine.SetFilter("Rejected Qty", '<>0');
    //     if PurRecLine.FindFirst() then
    //         repeat
    //             LineNoNew += 10000;
    //             //if StrPos(PurRecLine."Location Code", ' Q') > 0 then begin
    //             Clear(LocationRec);
    //             if LocationRec.Get(PurRecLine."Location Code") then;
    //             //  LocationRec.TestField("Main Location");
    //             Clear(ItemJour);
    //             ItemJour.Init();
    //             ItemJour."Journal Template Name" := 'TRANSFER';
    //             ItemJour."Journal Batch Name" := 'REJECTED';
    //             ItemJour."Line No." := LineNoNew;
    //             ItemJour.Validate(ItemJour."Entry Type", ItemJour."Entry Type"::Transfer);
    //             ItemJour.Validate("Item No.", PurRecLine."No.");
    //             ItemJour.Validate("Variant Code", PurRecLine."Variant Code");
    //             ItemJour.Validate("Document No.", PurRecLine."Document No.");
    //             ItemJour.Validate("Source Code", 'RECLASSJNL');
    //             ItemJour.Validate("Posting Date", Today);
    //             ItemJour.Validate("Location Code", PurRecLine."Location Code");
    //             ItemJour.Validate("New Location Code", 'REJECTED');
    //             ItemJour.Validate(Quantity, PurRecLine."Rejected Qty");
    //             ItemJour.Validate("Dimension Set ID", PurRecLine."Dimension Set ID");
    //             ItemJour.validate("Shortcut Dimension 1 Code", PurRecLine."Shortcut Dimension 1 Code");
    //             ItemJour.validate("New Shortcut Dimension 1 Code", PurRecLine."Shortcut Dimension 1 Code");
    //             ItemJour.Insert();
    //             Clear(ItemRecNew);
    //             if ItemRecNew.get(PurRecLine."No.") and (ItemRecNew."Item Tracking Code" = 'ALL') then begin
    //                 ItemLedgerEntry_gRec.Reset();
    //                 ItemLedgerEntry_gRec.SetRange("Document No.", PurRecLine."Document No.");
    //                 ItemLedgerEntry_gRec.SetRange("Document Line No.", PurRecLine."Line No.");
    //                 if ItemLedgerEntry_gRec.FindFirst() then begin
    //                     ReservationEntry.Reset();
    //                     if ReservationEntry.FindLast() then
    //                         LastEntryNo := ReservationEntry."Entry No." + 1;
    //                     ReservationEntry.Reset();
    //                     ReservationEntry.init();
    //                     ReservationEntry."Entry No." := LastEntryNo;
    //                     ReservationEntry.validate("Source Type", 83);
    //                     ReservationEntry.validate("Source SubType", 4);
    //                     ReservationEntry.validate("Source ID", 'TRANSFER');
    //                     ReservationEntry.validate("Source Ref. No.", LineNoNew);
    //                     ReservationEntry.validate("Item No.", PurRecLine."No.");
    //                     ReservationEntry.validate("Variant Code", PurRecLine."Variant Code");
    //                     ReservationEntry.validate("Location Code", PurRecLine."Location Code");
    //                     ReservationEntry.validate(ReservationEntry."Source Batch Name", 'REJECTED');
    //                     ReservationEntry.validate("Quantity", -PurRecLine."Rejected Qty");
    //                     ReservationEntry.validate("Quantity (Base)", -PurRecLine."Rejected Qty");
    //                     ReservationEntry.validate("Qty. to Handle (Base)", -PurRecLine."Rejected Qty");
    //                     ReservationEntry.validate("Qty. to Invoice (Base)", -PurRecLine."Rejected Qty");
    //                     ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
    //                     ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
    //                     ReservationEntry."Creation Date" := Today;
    //                     ReservationEntry."Expected Receipt Date" := Today;
    //                     ReservationEntry."Created By" := UserId;
    //                     ReservationEntry.Positive := true;
    //                     ReservationEntry."Lot No." := ItemLedgerEntry_gRec."Lot No.";
    //                     ReservationEntry."New Lot No." := ItemLedgerEntry_gRec."Lot No.";
    //                     ReservationEntry."Appl.-to Item Entry" := ItemLedgerEntry_gRec."Entry No.";
    //                     ReservationEntry."Creation Date" := Today;
    //                     ReservationEntry.Insert();
    //                 end;
    //             end;
    //             // end;
    //             PurRecLine."Pre Quality Done" := true;
    //             PurRecLine.Modify();
    //             Message('Done');
    //             CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ItemJour);
    //         until PurRecLine.Next() = 0;
    // end;
    // //Aditya
    // if Confirm('Do you want to allocate Short Qty. In Rejected location?') then begin
    //     ItemJour.Reset();
    //     ItemJour.SetRange("Journal Template Name", 'TRANSFER');
    //     ItemJour.SetRange("Journal Batch Name", 'REJECTED');
    //     ItemJour.DeleteAll();
    //     LineNoNew := 10000;
    //     PurRecLine.Reset();
    //     PurRecLine.SetRange("Document No.", PurchRcpHdrNo);
    //     PurRecLine.SetFilter("Short Qty", '<>0');
    //     if PurRecLine.FindFirst() then
    //         repeat
    //             LineNoNew += 10000;
    //             //if StrPos(PurRecLine."Location Code", ' Q') > 0 then begin
    //             Clear(LocationRec);
    //             if LocationRec.Get(PurRecLine."Location Code") then;
    //             //  LocationRec.TestField("Main Location");
    //             Clear(ItemJour);
    //             ItemJour.Init();
    //             ItemJour."Journal Template Name" := 'TRANSFER';
    //             ItemJour."Journal Batch Name" := 'REJECTED';
    //             ItemJour."Line No." := LineNoNew;
    //             ItemJour.Validate(ItemJour."Entry Type", ItemJour."Entry Type"::Transfer);
    //             ItemJour.Validate("Item No.", PurRecLine."No.");
    //             ItemJour.Validate("Variant Code", PurRecLine."Variant Code");
    //             ItemJour.Validate("Document No.", PurRecLine."Document No.");
    //             ItemJour.Validate("Source Code", 'RECLASSJNL');
    //             ItemJour.Validate("Posting Date", Today);
    //             ItemJour.Validate("Location Code", PurRecLine."Location Code");
    //             ItemJour.Validate("New Location Code", 'REJECTED');
    //             ItemJour.Validate(Quantity, PurRecLine."Short Qty");
    //             ItemJour.Validate("Dimension Set ID", PurRecLine."Dimension Set ID");
    //             ItemJour.validate("Shortcut Dimension 1 Code", PurRecLine."Shortcut Dimension 1 Code");
    //             ItemJour.validate("New Shortcut Dimension 1 Code", PurRecLine."Shortcut Dimension 1 Code");
    //             ItemJour.Insert();
    //             Clear(ItemRecNew);
    //             if ItemRecNew.get(PurRecLine."No.") and (ItemRecNew."Item Tracking Code" = 'ALL') then begin
    //                 ItemLedgerEntry_gRec.Reset();
    //                 ItemLedgerEntry_gRec.SetRange("Document No.", PurRecLine."Document No.");
    //                 ItemLedgerEntry_gRec.SetRange("Document Line No.", PurRecLine."Line No.");
    //                 if ItemLedgerEntry_gRec.FindFirst() then begin
    //                     ReservationEntry.Reset();
    //                     if ReservationEntry.FindLast() then
    //                         LastEntryNo := ReservationEntry."Entry No." + 1;
    //                     ReservationEntry.Reset();
    //                     ReservationEntry.init();
    //                     ReservationEntry."Entry No." := LastEntryNo;
    //                     ReservationEntry.validate("Source Type", 83);
    //                     ReservationEntry.validate("Source SubType", 4);
    //                     ReservationEntry.validate("Source ID", 'TRANSFER');
    //                     ReservationEntry.validate("Source Ref. No.", LineNoNew);
    //                     ReservationEntry.validate("Item No.", PurRecLine."No.");
    //                     ReservationEntry.validate("Variant Code", PurRecLine."Variant Code");
    //                     ReservationEntry.validate("Location Code", PurRecLine."Location Code");
    //                     ReservationEntry.validate(ReservationEntry."Source Batch Name", 'REJECTED');
    //                     ReservationEntry.validate("Quantity", -PurRecLine."Short Qty");
    //                     ReservationEntry.validate("Quantity (Base)", -PurRecLine."Short Qty");
    //                     ReservationEntry.validate("Qty. to Handle (Base)", -PurRecLine."Short Qty");
    //                     ReservationEntry.validate("Qty. to Invoice (Base)", -PurRecLine."Short Qty");
    //                     ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
    //                     ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
    //                     ReservationEntry."Creation Date" := Today;
    //                     ReservationEntry."Expected Receipt Date" := Today;
    //                     ReservationEntry."Created By" := UserId;
    //                     ReservationEntry.Positive := true;
    //                     ReservationEntry."Lot No." := ItemLedgerEntry_gRec."Lot No.";
    //                     ReservationEntry."New Lot No." := ItemLedgerEntry_gRec."Lot No.";
    //                     ReservationEntry."Appl.-to Item Entry" := ItemLedgerEntry_gRec."Entry No.";
    //                     ReservationEntry."Creation Date" := Today;
    //                     ReservationEntry.Insert();
    //                 end;
    //             end;
    //             // end;
    //             PurRecLine."Pre Quality Done" := true;
    //             PurRecLine.Modify();
    //             Message('Done');
    //             CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post", ItemJour);
    //         until PurRecLine.Next() = 0;
    //  end;
    //LP end comment 
    end;
    ///LK
     //Aditya
    //  end;
    //Manoj
    //Aditya
    //Aditya
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Preview", 'Onafterbindsubscription', '', false, false)]
    local procedure Onafterbindsubscription(var postingprevieweventhandler: Codeunit "Posting Preview Event Handler")
    var
        c23: Codeunit 23;
    begin
        UnbindSubscription(c23);
    end;
    //LK Control Transfer or Item Journal Posting Date Error
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", OnBeforeDateNotAllowed, '', false, false)]
    local procedure OnBeforeDateNotAllowed(ItemJnlLine: Record "Item Journal Line"; var DateCheckDone: Boolean)
    begin
        DateCheckDone:=true;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeDateNotAllowed, '', false, false)]
    local procedure "Gen. Jnl.-Check Line_OnBeforeDateNotAllowed"(var Sender: Codeunit "Gen. Jnl.-Check Line"; GenJnlLine: Record "Gen. Journal Line"; var DateCheckDone: Boolean)
    begin
        DateCheckDone:=true end;
    //LP
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post", OnCodeOnAfterGenJnlPostBatchRun, '', false, false)]
    // local procedure OnAfterCheckBalAccountNo(var GenJnlLine: Record "Gen. Journal Line")
    // var
    //     BankLedgerEntry: Record "Bank Account Ledger Entry";
    // begin
    //     BankLedgerEntry.Reset();
    //     BankLedgerEntry.SetRange("Document No.", GenJnlLine."Document No.");
    //     if BankLedgerEntry.FindFirst() then
    //         BankLedgerEntry."Cheque No." := GenJnlLine."Cheque No.";
    //     // BankLedgerEntry."Entry No." += 1000;
    //     BankLedgerEntry."Cheque Date" := GenJnlLine."Cheque Date";
    //     BankLedgerEntry.Modify(true);
    // end;
    procedure IsPostingDateValidWithVT(PostingDate: Date; var SetupRecordID: RecordID)Result: Boolean var
        UserSetup: Record "User Setup";
        AllowPostingFrom: Date;
        AllowPostingTo: Date;
        IsHandled: Boolean;
        GLSetup: Record "General Ledger Setup";
    begin
        if UserId <> '' then if UserSetup.Get(UserId)then begin
                // UserSetup.CheckAllowedPostingDates(1);
                AllowPostingFrom:=UserSetup."Allow Posting From";
                AllowPostingTo:=UserSetup."Allow Posting To";
                SetupRecordID:=UserSetup.RecordId;
            end;
        if(AllowPostingFrom = 0D) and (AllowPostingTo = 0D)then begin
            GLSetup.Get();
            // GLSetup.CheckAllowedPostingDates(1);
            AllowPostingFrom:=GLSetup."Allow Posting From";
            AllowPostingTo:=GLSetup."Allow Posting To";
            SetupRecordID:=GLSetup.RecordId;
        end;
        if AllowPostingTo = 0D then AllowPostingTo:=DMY2Date(31, 12, 9999);
        exit(PostingDate in[AllowPostingFrom .. AllowPostingTo]);
    end;
    //lk end
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptLineInsert', '', false, false)]
    local procedure OnBeforePurchRcptLineInsert(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchLine: Record "Purchase Line"; CommitIsSupressed: Boolean; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean)
    var
        PGEIL: Record "Posted Gate Entry Item Line";
    begin
        // PurchLine.CalcFields("Actual Quantity", "Unloading Qty", "Final Weight", "Approved Qty", "Rejected Qty", "Short Qty", "Excess Qty", "Recive Bag", "Short Bag", "Reject Bag", "Qty in Bag");
        //PurchLine.CalcFields("Actual Quantity", "Unloading Qty", "Final Weight", "Approved Qty", "Rejected Qty", "Short Qty", "Excess Qty", "Recive Bag", "Short Bag", "Reject Bag", "Qty in Bag");
        PurchRcptLine."Approved Qty":=PurchLine."Approved Qty";
        PurchRcptLine."Unloading Qty":=PurchLine."Unloading Qty";
        PurchRcptLine."Final Weight":=PurchLine."Final Weight";
        PurchRcptLine."Rejected Qty":=PurchLine."Rejected Qty";
        PurchRcptLine."Short Qty":=PurchLine."Short Qty";
        PurchRcptLine."Excess Qty":=PurchLine."Excess Qty";
        // //add manoj start
        // Clear(CompInfor);
        // CompInfor.get();
        // if CompInfor.Name <> '051223-1032' then begin
        PurchRcptLine."Recive Bag":=PurchLine."Recive Bag";
        PurchRcptLine."Short Bag":=PurchLine."Short Bag";
        PurchRcptLine."Reject Bag":=PurchLine."Reject Bag";
        PurchRcptLine."Qty in Bag":=PurchLine."Qty in Bag";
        //end;
        //end manoj End
        PurchRcptLine."Bardana Weight":=PurchLine."Bardana Weight";
        PGEIL.Reset();
        PGEIL.SetRange("PO Document No.", PurchLine."Document No.");
        PGEIL.SetRange("PO Line No.", PurchLine."Line No.");
        PGEIL.SetRange("GRN Posted", false);
        PGEIL.ModifyAll("GRN Posted", true);
    end;
    //281124 ADD MJ
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", OnAfterInsertLine, '', true, true)]
    local procedure OnAfterInsertLine(var SalesShptLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; SalesShptLine2: Record "Sales Shipment Line"; TransferLine: Boolean; var SalesHeader: Record "Sales Header")
    var
        SalesShipmentHeader_rec: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
    //LP
    // SalesShipmentHeader_rec.Reset();
    // SalesShipmentHeader_rec.SetRange("No.", SalesShptLine2."Document No.");
    // if SalesShipmentHeader_rec.FindFirst() then begin
    //     SalesHeader."Broker Name" := SalesShipmentHeader_rec."Broker Name";
    //     SalesHeader.Commison := SalesShipmentHeader_rec.Commison;
    //     //Ankit
    //     SalesHeader."Posting No." := SalesShipmentHeader_rec."posting No";
    //     SalesHeader.Modify();
    // end;
    end;
    //Lk Item Jour
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeShowFixedApplicationError, '', false, false)]
    local procedure "Item Jnl.-Post Line_OnBeforeShowFixedApplicationError"(var IsHandled: Boolean)
    begin
        IsHandled:=true;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforePostSalesDoc', '', false, false)]
    local procedure OnBeforePostSalesDoc(var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var HideProgressWindow: Boolean; var IsHandled: Boolean)
    begin
        if SalesHeader."Invoice Type" = SalesHeader."Invoice Type"::Export then begin
            SalesHeader.TestField("Currency Code");
            //SalesHeader.TestField("Bill Of Export No.");//mj 4/1/24
            //SalesHeader.TestField("Bill Of Export Date");//mj 4/1/24
            if SalesHeader."Document Type" <> SalesHeader."Document Type"::Invoice then if SalesHeader.Invoice then;
        //  SalesHeader.TestField("Posting No.");
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gate Entry Post mk", 'OnAfterPostGateEntry', '', false, false)]
    local procedure OnAfterPostGateEntry(var PGEH: Record "Posted Gate Entry Header")
    var
        PGEIL: Record "Posted Gate Entry Item Line";
        PoutGEIL: Record "Posted Out. Gate. Item Line";
        GEIL: Record "Gate Entry Item Line";
        OutGEIL: Record "Outward Gate Entry ItemLine";
        GateEntryLine_Rec: Record "Gate Entry Line";
        GateEntryHeader_Rec: Record "Gate Entry Header";
        PostedgateEntryPage: Page "Posted Inward Gate Entry List";
        PGEIHRec: Record "Posted Gate Entry Header";
    begin
        if PGEH."Entry Type" = PGEH."Entry Type"::Inward then begin
            GEIL.Reset();
            GEIL.SetRange("Entry Type", PGEH."Entry Type");
            GEIL.SetRange("Gate Entry No.", PGEH."Gate Entry No.");
            GEIL.SetFilter("Receive Qty", '>%1', 0);
            if GEIL.FindSet()then repeat PGEIL.Init();
                    PGEIL.TransferFields(GEIL);
                    //Kartik/Manoj
                    GateEntryLine_Rec.Reset();
                    GateEntryLine_Rec.SetRange("Entry Type", GEIL."Entry Type");
                    GateEntryLine_Rec.SetRange("Line No.", GEIL."Document Line No.");
                    GateEntryLine_Rec.SetRange("Gate Entry No.", GEIL."Gate Entry No.");
                    if GateEntryLine_Rec.FindFirst()then begin
                        PGEIL."Invoice/Challan Date":=GateEntryLine_Rec."Challan Date";
                        PGEIL."Invoice/Challan No.":=GateEntryLine_Rec."Challan No.";
                        GateEntryHeader_Rec.Reset();
                        GateEntryHeader_Rec.SetRange("No.", GateEntryLine_Rec."Gate Entry No.");
                        if GateEntryHeader_Rec.FindFirst()then PGEIL."Vehicle No.":=GateEntryHeader_Rec."Vehicle No.";
                        PGEIL."Document Date":=GateEntryHeader_Rec."Document Date";
                    end;
                    //Kartik/Manoj
                    PGEIL."Entry Type":=PGEH."Entry Type";
                    PGEIL."Gate Entry No.":=PGEH."No.";
                    PGEIL."Actual Quantity":=PGEIL."Receive Qty"; //kartik 4 feb
                    PGEIL.Insert();
                until GEIL.Next() = 0;
            if Confirm('Posted Gate Entry No. ' + '     ' + Format(PGEH."No."))then begin
            // PGEIHRec.Reset();
            // PGEIHRec.SetRange("Entry Type", PGEH."Entry Type");
            // PGEIHRec.SetRange("No.", PGEH."No.");
            // PostedgateEntryPage.SetTableView(PGEIHRec);
            // PAGE.RUNMODAL(PAGE::"Posted Inward Gate Entry", PGEH);
            end;
        end
        // AB 020524
        else
        begin
            OutGEIL.Reset();
            OutGEIL.SetRange("Entry Type", PGEH."Entry Type");
            OutGEIL.SetRange("Gate Entry No.", PGEH."Gate Entry No.");
            //    OutGEIL.SetFilter("Receive Qty", '<>%1', 0);
            if OutGEIL.FindSet()then repeat PoutGEIL.Init();
                    PoutGEIL.TransferFields(OutGEIL);
                    //Kartik/Manoj
                    GateEntryLine_Rec.Reset();
                    GateEntryLine_Rec.SetRange("Entry Type", OutGEIL."Entry Type");
                    GateEntryLine_Rec.SetRange("Line No.", OutGEIL."Document Line No.");
                    GateEntryLine_Rec.SetRange("Gate Entry No.", OutGEIL."Gate Entry No.");
                    if GateEntryLine_Rec.FindFirst()then begin
                        // PoutGEIL."Invoice/Challan Date" := GateEntryLine_Rec."Challan Date";
                        // PoutGEIL."Invoice/Challan No." := GateEntryLine_Rec."Challan No.";
                        GateEntryHeader_Rec.Reset();
                        GateEntryHeader_Rec.SetRange("No.", GateEntryLine_Rec."Gate Entry No.");
                        if GateEntryHeader_Rec.FindFirst()then;
                    //     PoutGEIL."Vehicle No." := GateEntryHeader_Rec."Vehicle No.";
                    // PoutGEIL."Document Date" := GateEntryHeader_Rec."Document Date";
                    end;
                    //Kartik/Manoj
                    PoutGEIL."Entry Type":=PGEH."Entry Type";
                    PoutGEIL."Gate Entry No.":=PGEH."No.";
                    PoutGEIL.Insert();
                until OutGEIL.Next() = 0;
            if Confirm('Posted Gate Entry No. ' + '     ' + Format(PGEH."No."))then begin
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Statistics", 'OnGetPurchaseHeaderCessAmount', '', false, false)]
    procedure OnGetPurchaseHeaderCessAmount(PurchaseHeader: Record "Purchase Header"; var CessAmount: Decimal)
    begin
        CessAmount:=0;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnAfterInsertInvoiceLineFromReceiptLine', '', false, false)]
    // local procedure OnAfterInsertInvoiceLineFromReceiptLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line"; PurchRcptLine2: Record "Purch. Rcpt. Line"; TransferLine: Boolean)
    local procedure OnInsertInvoiceLineFromReceiptLineOnBeforeInsertInvLine(var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchLine: Record "Purchase Line")
    var
        PurchHeader: Record "Purchase Header";
        PurchRcptHeader_rec: record "Purch. Rcpt. Header";
        //LP
        PostedGateEntry: Record "Posted Gate Entry Attachment";
        PGEIL: Record "Posted Gate Entry Item Line";
        UnloadingDetails: Record "Unloading Details";
        PurRecHeader: Record "Purch. Rcpt. Line";
        ItemJou: Record "Item Journal Line";
        LineNo: Integer;
        WeightDe: Decimal;
        ReserveEntry: Record "Reservation Entry";
        REntry: Record "Reservation Entry";
        ItemJouPost: Codeunit "Item Jnl.-Post Line";
        itemRec: Record Item;
        ILE: Record "Item Ledger Entry";
        TotalBag: Decimal;
        TotalRecived: Decimal;
        CalBagDIVRec: Decimal;
        TotalBag2: Decimal;
        TotalRecived2: Decimal;
        CalBagDIVRec2: Decimal;
        PurLine: Record "Purchase Line";
        IsFirstLocationHandled: Boolean;
        RoundedTotal: Decimal;
        RoundedTotal2: Decimal;
        ItemJnlPostD: Codeunit "Item Jnl.-Post Batch";
        PurH: Record "Purchase Header";
        PCMPage: Page "Purchase Credit Memo";
        Weight_SlipNo: Code[30];
    begin
        // PurchRcptLine.CalcFields("Final Weight","Rejected Qty", "Short Qty", "Excess Qty", "Recive Bag", "Short Bag", "Reject Bag", "Qty in Bag", "Reject Qty");
        // PurchLine."Short Qty inv" := PurchRcptLine."Short Qty inv";
        // PurchLine."Excess Qty inv" := PurchRcptLine."Excess Qty inv";
        // PurchLine."Final Weight inv" := PurchRcptLine."Final Weight inv";
        // PurchLine."Approved Qty inv" := PurchRcptLine."Approved Qty inv";
        // PurchLine."Rejected Qty inv" := PurchRcptLine."Rejected Qty inv";
        // PurchLine."Receive Bag Inv" := PurchRcptLine."Receive Bag Inv";
        // PurchLine."Short Bag inv" := PurchRcptLine."Short Bag inv";
        // PurchLine."Reject Bag inv" := PurchRcptLine."Reject Bag inv";
        // PurchLine."Qty in Bag inv" := PurchRcptLine."Qty in Bag inv";
        // PurchLine."Reject Qty inv" := PurchRcptLine."Reject Qty inv";
        // PurchLine."Gross Weight" := PurchRcptLine."Gross Weight";
        // PurchLine."Net Weight" := PurchRcptLine."Net Weight";
        // PurchLine."Bill Qty" := PurchRcptLine."Bill Qty";
        // PurchLine."Bardana Weight INV" := PurchRcptLine."Bardana Weight INV";
        // PurchLine.Modify();
        //LP start 
        PurchRcptHeader_rec.Reset();
        PurchRcptHeader_rec.SetRange("No.", PurchRcptLine."Document No.");
        if PurchRcptHeader_rec.FindFirst()then begin
            PurchHeader.Reset();
            PurchHeader.SetRange("No.", PurchLine."Document No.");
            if PurchHeader.FindFirst()then begin
                if Confirm('Do you want to allocate unloading location?')then begin
                    if PurchRcptHeader_rec."Allocated Location" = false then begin
                        ItemJou.Reset();
                        ItemJou.setrange("Journal Template Name", 'ITEM');
                        ItemJou.setrange("Journal Batch Name", 'UNLOADING');
                        ItemJou.DeleteAll();
                        REntry.Reset();
                        REntry.setrange("Source ID", 'ITEM');
                        REntry.setrange(REntry."Source Batch Name", 'UNLOADING');
                        REntry.DeleteAll();
                        LineNo:=10000;
                        PurRecHeader.Reset();
                        PurRecHeader.SetRange(PurRecHeader."Document No.", PurchRcptHeader_rec."No.");
                        PurRecHeader.SetFilter(Quantity, '<>0');
                        if PurRecHeader.FindFirst()then repeat ILE.Reset();
                                ILE.SetRange("Document No.", PurRecHeader."Document No.");
                                ILE.SetRange("Document Line No.", PurRecHeader."Line No.");
                                if ILE.FindFirst()then begin
                                    LineNo+=10000;
                                    ItemJou.Init();
                                    ItemJou."Journal Template Name":='ITEM';
                                    ItemJou."Journal Batch Name":='UNLOADING';
                                    ItemJou."Line No.":=LineNo;
                                    ItemJou.Validate("Entry Type", ItemJou."Entry Type"::"Negative Adjmt.");
                                    ItemJou.Validate(ItemJou."Posting Date", Today());
                                    ItemJou."Document No.":=PurRecHeader."Document No.";
                                    ItemJou.Validate(ItemJou."Item No.", PurRecHeader."No.");
                                    ItemJou.Validate(ItemJou.Quantity, Round(PurRecHeader."Final Weight", 0.1, '='));
                                    ItemJou.Validate(ItemJou."Invoiced Qty. (Base)", Round(PurRecHeader."Final Weight", 0.1, '='));
                                    ItemJou.Validate(ItemJou."Location Code", PurRecHeader."Location Code");
                                    ItemJou.Validate(ItemJou."Variant Code", PurRecHeader."Variant Code");
                                    ItemJou.Validate("Shortcut Dimension 1 Code", PurRecHeader."Shortcut Dimension 1 Code");
                                    ItemJou.Insert();
                                    REntry.Reset();
                                    if REntry.FindLast()then;
                                    ReserveEntry.Init();
                                    ReserveEntry."Entry No.":=REntry."Entry No." + 1;
                                    ReserveEntry.Positive:=false;
                                    ReserveEntry.Validate("Location Code", ItemJou."Location Code");
                                    ReserveEntry.Validate("Item No.", ItemJou."Item No.");
                                    ReserveEntry."Reservation Status":=ReserveEntry."reservation status"::Prospect;
                                    ReserveEntry."Creation Date":=Today;
                                    ReserveEntry."Source Type":=83;
                                    ReserveEntry."Source Subtype":=3;
                                    ReserveEntry."Source ID":='ITEM';
                                    ReserveEntry."Source Batch Name":='UNLOADING';
                                    ReserveEntry."Source Ref. No.":=LineNo;
                                    ReserveEntry."Shipment Date":=Today;
                                    ReserveEntry."Created By":=UserId;
                                    ReserveEntry."Item Tracking":=ILE."Item Tracking";
                                    ReserveEntry."Variant Code":=ILE."Variant Code";
                                    ReserveEntry.VALIDATE("Expiration Date", ItemJou."Expiration Date");
                                    ReserveEntry.VALIDATE("New Expiration Date", ItemJou."Expiration Date");
                                    ReserveEntry.VALIDATE(ReserveEntry."Warranty Date", ItemJou."Warranty Date");
                                    ReserveEntry.Validate(Quantity, ROUND(-PurRecHeader."Final Weight", 0.1, '='));
                                    ReserveEntry.Validate(ReserveEntry."Quantity (Base)", ROUND(-PurRecHeader."Final Weight", 0.1, '='));
                                    ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", ROUND(-PurRecHeader."Final Weight", 0.1, '='));
                                    ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", ROUND(-PurRecHeader."Final Weight", 0.1, '='));
                                    ReserveEntry.Validate("Lot No.", ILE."Lot No.");
                                    ReserveEntry.validate(ReserveEntry."Appl.-to Item Entry", ILE."Entry No.");
                                    ReserveEntry.Insert;
                                    WeightDe:=0;
                                    TotalBag:=0;
                                    TotalRecived:=0;
                                    CalBagDIVRec:=0;
                                    RoundedTotal:=0;
                                    TotalBag2:=0;
                                    TotalRecived2:=0;
                                    CalBagDIVRec2:=0;
                                    RoundedTotal2:=0;
                                    PostedGateEntry.Reset();
                                    PostedGateEntry.SetRange(PostedGateEntry."Receipt No.", PurchRcptHeader_rec."No.");
                                    PostedGateEntry.SetRange(PostedGateEntry."Entry Type", PostedGateEntry."Entry Type"::Inward);
                                    if PostedGateEntry.FindFirst()then begin
                                        UnloadingDetails.Reset();
                                        UnloadingDetails.SetRange("PO No.", PurchRcptHeader_rec."Order No.");
                                        UnloadingDetails.SetRange("PO Line No.", PurRecHeader."Line No.");
                                        UnloadingDetails.SetRange("Gate Entry No.", PostedGateEntry."Gate Entry No.");
                                        UnloadingDetails.SetCurrentKey("Document Line No.", "Location Code");
                                        if UnloadingDetails.FindFirst()then begin
                                            repeat PurLine.Reset();
                                                PurLine.SetRange("Document No.", UnloadingDetails."PO No.");
                                                PurLine.SetRange("Line No.", UnloadingDetails."PO Line No.");
                                                PurLine.SetRange("No.", UnloadingDetails."Item No.");
                                                if PurLine.FindFirst()then begin
                                                    UnloadingDetails.CalcFields("Total Quantity Recive", "Total Bag");
                                                    TotalBag2:=UnloadingDetails."Total Bag";
                                                    if PurLine."Final Weight" <> 0 then TotalRecived2:=PurLine."Final Weight"
                                                    else
                                                        TotalRecived2:=UnloadingDetails."Total Quantity Recive";
                                                // if TotalBag2 <> 0 then
                                                //     CalBagDIVRec2 := TotalRecived2 / TotalBag2;
                                                // RoundedTotal2 += ROUND(CalBagDIVRec2 * UnloadingDetails."No. Of Bag", 0.1, '=');
                                                end;
                                            until UnloadingDetails.Next() = 0;
                                        end;
                                        // Final check
                                        // if RoundedTotal2 > Round(PurRecHeader."Final Weight", 0.1, '=') then
                                        //     Error('Total Unloading Weight (%1) Short Qty. (%2) Rejected Qty. (%3) exceeds Final Net Qty Recive (%4).', RoundedTotal2, PurRecHeader."Short Qty", PurRecHeader."Rejected Qty", PurRecHeader."Final Weight");
                                        //    if (RoundedTotal2 + PurRecHeader."Short Qty" + PurRecHeader."Rejected Qty") > PurRecHeader.Quantity then
                                        //         Error('Total Unloading Weight (%1) Short Qty. (%2) Rejected Qty. (%3) exceeds Final MRC Weight (%4).', RoundedTotal2, PurRecHeader."Short Qty", PurRecHeader."Rejected Qty", PurRecHeader."Final Weight");
                                        UnloadingDetails.Reset();
                                        UnloadingDetails.SetRange("PO No.", PurchRcptHeader_rec."Order No.");
                                        UnloadingDetails.SetRange("PO Line No.", PurRecHeader."Line No.");
                                        UnloadingDetails.SetRange("Gate Entry No.", PostedGateEntry."Gate Entry No.");
                                        UnloadingDetails.SetCurrentKey("Document Line No.", "Location Code");
                                        if UnloadingDetails.FindFirst()then begin
                                            repeat UnloadingDetails.CalcFields("Total Quantity Recive", "Total Bag");
                                                // TotalBag := UnloadingDetails."Total Bag";
                                                // TotalRecived := UnloadingDetails."Total Quantity Recive";
                                                // PurLine.Reset();
                                                // PurLine.SetRange("Document No.", UnloadingDetails."PO No.");
                                                // PurLine.SetRange("Line No.", UnloadingDetails."PO Line No.");
                                                // PurLine.SetRange("No.", UnloadingDetails."Item No.");
                                                // if PurLine.FindFirst() then begin
                                                UnloadingDetails.CalcFields("Total Quantity Recive", "Total Bag", "Total Quantity Actual");
                                                TotalBag:=UnloadingDetails."No. Of Bag";
                                                if PurLine."Final Weight" <> 0 then TotalRecived:=PurLine."Final Weight"
                                                else
                                                    TotalRecived:=UnloadingDetails."Total Quantity Actual";
                                                if TotalBag <> 0 then CalBagDIVRec:=TotalRecived / TotalBag;
                                                RoundedTotal:=ROUND(CalBagDIVRec * UnloadingDetails."No. Of Bag", 0.1, '=');
                                                // // end;
                                                Message('Rounded Total: %1', RoundedTotal);
                                                LineNo+=10000;
                                                ItemJou.Init();
                                                ItemJou."Journal Template Name":='ITEM';
                                                ItemJou."Journal Batch Name":='UNLOADING';
                                                ItemJou."Line No.":=LineNo;
                                                ItemJou.Validate("Entry Type", ItemJou."Entry Type"::"Positive Adjmt.");
                                                ItemJou.Validate(ItemJou."Posting Date", Today());
                                                ItemJou."Document No.":=PurRecHeader."Document No.";
                                                ItemJou."Document No.":=PurRecHeader."Document No.";
                                                ItemJou.Validate(ItemJou."Item No.", PurRecHeader."No.");
                                                ItemJou.Validate(ItemJou."Variant Code", UnloadingDetails."Variant Code");
                                                ItemJou.Validate(ItemJou."Location Code", UnloadingDetails."Location Code");
                                                ItemJou.Validate(ItemJou."Variant Code", PurRecHeader."Variant Code"); //LK
                                                ItemJou.Validate("Shortcut Dimension 1 Code", PurRecHeader."Shortcut Dimension 1 Code");
                                                if UnloadingDetails."Bin Code" <> '' then ItemJou.Validate(ItemJou."Bin Code", UnloadingDetails."Bin Code");
                                                ItemJou.Validate(ItemJou.Quantity, RoundedTotal);
                                                ItemJou.Validate(ItemJou."Invoiced Qty. (Base)", RoundedTotal);
                                                // ItemJou.Validate(ItemJou."Invoiced Qty. (Base)", );
                                                // if (UnloadingDetails."Document Line No." = 10000) then begin
                                                //     if RoundedTotal >= PurRecHeader."Rejected Qty" then
                                                //         ItemJou.Validate(ItemJou.Quantity, RoundedTotal - PurRecHeader."Rejected Qty")
                                                //     else
                                                //         ItemJou.Validate(ItemJou.Quantity, RoundedTotal);
                                                // end else begin
                                                //     ItemJou.Validate(ItemJou.Quantity, RoundedTotal);
                                                // end;
                                                ItemJou.Insert();
                                                WeightDe+=PurRecHeader."Final Weight";
                                                // WeightDe += UnloadingDetails.Weight;//lK
                                                Clear(itemRec);
                                                if itemRec.Get(ItemJou."Item No.") and (itemRec."Item Tracking Code" <> '')then begin
                                                    REntry.Reset();
                                                    if REntry.FindLast()then;
                                                    ReserveEntry.Init();
                                                    ReserveEntry."Entry No.":=REntry."Entry No." + 1;
                                                    ReserveEntry.Positive:=true;
                                                    ReserveEntry.Validate("Location Code", ItemJou."Location Code");
                                                    ReserveEntry.Validate("Item No.", ItemJou."Item No.");
                                                    ReserveEntry."Reservation Status":=ReserveEntry."reservation status"::Prospect;
                                                    ReserveEntry."Creation Date":=Today;
                                                    ReserveEntry."Source Type":=83;
                                                    ReserveEntry."Source Subtype":=2;
                                                    ReserveEntry."Source ID":='ITEM';
                                                    ReserveEntry."Source Batch Name":='UNLOADING';
                                                    ReserveEntry."Source Ref. No.":=LineNo;
                                                    ReserveEntry."Expected Receipt Date":=Today;
                                                    ReserveEntry."Created By":=UserId;
                                                    ReserveEntry."Item Tracking":=ILE."Item Tracking";
                                                    ReserveEntry.VALIDATE("Expiration Date", ItemJou."Expiration Date");
                                                    ReserveEntry.VALIDATE("New Expiration Date", ItemJou."Expiration Date");
                                                    ReserveEntry.VALIDATE(ReserveEntry."Warranty Date", ItemJou."Warranty Date");
                                                    ReserveEntry.VALIDATE(ReserveEntry."Variant Code", ItemJou."Variant Code");
                                                    ReserveEntry.Validate(Quantity, RoundedTotal);
                                                    ReserveEntry.Validate(ReserveEntry."Quantity (Base)", RoundedTotal);
                                                    ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", RoundedTotal);
                                                    //  ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", RoundedTotal);
                                                    // ReserveEntry.Validate(Quantity, RoundedTotal);
                                                    // if (UnloadingDetails."Document Line No." = 10000) and (RoundedTotal >= PurRecHeader."Rejected Qty") then begin
                                                    //     if RoundedTotal >= PurRecHeader."Rejected Qty" then begin
                                                    //         ReserveEntry.Validate(ReserveEntry."Quantity (Base)", RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //         ReserveEntry.Validate(Quantity, RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //     end else begin
                                                    //         ReserveEntry.Validate(Quantity, RoundedTotal);
                                                    //         ReserveEntry.Validate(ReserveEntry."Quantity (Base)", RoundedTotal);
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", RoundedTotal);
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", RoundedTotal);
                                                    //     end;
                                                    // end else if (UnloadingDetails."Document Line No." = 20000) and ((RoundedTotal >= PurRecHeader."Rejected Qty")) then begin
                                                    //     if RoundedTotal >= PurRecHeader."Rejected Qty" then begin
                                                    //         ReserveEntry.Validate(ReserveEntry."Quantity (Base)", RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //         ReserveEntry.Validate(Quantity, RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", RoundedTotal - PurRecHeader."Rejected Qty");
                                                    //     end else begin
                                                    //         ReserveEntry.Validate(ReserveEntry."Quantity (Base)", RoundedTotal);
                                                    //         ReserveEntry.Validate(Quantity, RoundedTotal);
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", RoundedTotal);
                                                    //         ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", RoundedTotal);
                                                    //     end;
                                                    // end else begin
                                                    //     ReserveEntry.Validate(ReserveEntry."Quantity (Base)", RoundedTotal);
                                                    //     ReserveEntry.Validate(Quantity, RoundedTotal);
                                                    //     ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", RoundedTotal);
                                                    //     ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", RoundedTotal);
                                                    // end;
                                                    ReserveEntry.Validate("Lot No.", ILE."Lot No.");
                                                    ReserveEntry.Validate("New Lot No.", ILE."Lot No.");
                                                    ReserveEntry.Insert;
                                                end;
                                            until UnloadingDetails.Next() = 0;
                                        end
                                        else
                                        begin
                                            //lk
                                            PGEIL.Reset();
                                            PGEIL.SetRange("PO Document No.", PurchRcptHeader_rec."Order No.");
                                            PGEIL.SetRange("PO Line No.", PurRecHeader."Line No.");
                                            PGEIL.SetRange("Gate Entry No.", PostedGateEntry."Gate Entry No.");
                                            PGEIL.SetRange("Entry Type", PGEIL."Entry Type"::Inward);
                                            PGEIL.SetCurrentKey("Line No.");
                                            if PGEIL.FindFirst()then repeat LineNo+=10000;
                                                    ItemJou.Init();
                                                    ItemJou."Journal Template Name":='ITEM';
                                                    ItemJou."Journal Batch Name":='UNLOADING';
                                                    ItemJou."Line No.":=LineNo;
                                                    ItemJou.Validate("Entry Type", ItemJou."Entry Type"::"Positive Adjmt.");
                                                    ItemJou.Validate(ItemJou."Posting Date", Today());
                                                    ItemJou."Document No.":=PurRecHeader."Document No.";
                                                    ItemJou."Document No.":=PurRecHeader."Document No.";
                                                    ItemJou.Validate(ItemJou."Item No.", PurRecHeader."No.");
                                                    ItemJou.Validate(ItemJou."Variant Code", PurRecHeader."Variant Code");
                                                    ItemJou.Validate(ItemJou."Location Code", PurRecHeader."Location Code");
                                                    ItemJou.Validate(ItemJou."Variant Code", PurRecHeader."Variant Code"); //LK
                                                    ItemJou.Validate("Shortcut Dimension 1 Code", PurRecHeader."Shortcut Dimension 1 Code");
                                                    ItemJou.Validate(ItemJou.Quantity, PurRecHeader."Final Weight");
                                                    ItemJou.Insert();
                                                    WeightDe+=PurRecHeader."Final Weight";
                                                    Clear(itemRec);
                                                    if itemRec.Get(ItemJou."Item No.") and (itemRec."Item Tracking Code" <> '')then begin
                                                        REntry.Reset();
                                                        if REntry.FindLast()then;
                                                        ReserveEntry.Init();
                                                        ReserveEntry."Entry No.":=REntry."Entry No." + 1;
                                                        ReserveEntry.Positive:=true;
                                                        ReserveEntry.Validate("Location Code", ItemJou."Location Code");
                                                        ReserveEntry.Validate("Item No.", ItemJou."Item No.");
                                                        ReserveEntry."Reservation Status":=ReserveEntry."reservation status"::Prospect;
                                                        ReserveEntry."Creation Date":=Today;
                                                        ReserveEntry."Source Type":=83;
                                                        ReserveEntry."Source Subtype":=2;
                                                        ReserveEntry."Source ID":='ITEM';
                                                        ReserveEntry."Source Batch Name":='UNLOADING';
                                                        ReserveEntry."Source Ref. No.":=LineNo;
                                                        ReserveEntry."Expected Receipt Date":=Today;
                                                        ReserveEntry."Created By":=UserId;
                                                        ReserveEntry."Item Tracking":=ILE."Item Tracking";
                                                        ReserveEntry.VALIDATE("Expiration Date", ItemJou."Expiration Date");
                                                        ReserveEntry.VALIDATE("New Expiration Date", ItemJou."Expiration Date");
                                                        ReserveEntry.VALIDATE(ReserveEntry."Warranty Date", ItemJou."Warranty Date");
                                                        ReserveEntry.VALIDATE(ReserveEntry."Variant Code", ItemJou."Variant Code");
                                                        ReserveEntry.Validate(Quantity, ItemJou.Quantity);
                                                        ReserveEntry.Validate(ReserveEntry."Quantity (Base)", ItemJou.Quantity);
                                                        ReserveEntry.Validate(ReserveEntry."Qty. to Handle (Base)", ItemJou.Quantity);
                                                        ReserveEntry.Validate(ReserveEntry."Qty. to Invoice (Base)", ItemJou.Quantity);
                                                        ReserveEntry.Validate("Lot No.", ILE."Lot No.");
                                                        ReserveEntry.Validate("New Lot No.", ILE."Lot No.");
                                                        ReserveEntry.Insert;
                                                    end;
                                                until PGEIL.Next() = 0;
                                        //lk
                                        end;
                                    end;
                                end;
                            until PurRecHeader.Next() = 0;
                        ItemJou.Reset();
                        ItemJou.setrange("Journal Template Name", 'ITEM');
                        ItemJou.setrange("Journal Batch Name", 'UNLOADING');
                        ItemJnlPostD.SetSuppressCommit(true);
                        ItemJnlPostD.RUN(ItemJou);
                        PurchRcptHeader_rec."Allocated Location":=true;
                        PurchRcptHeader_rec.Modify();
                        Message('Allocated');
                    end;
                end;
                //LP END
                // Message(PurchRcptHeader_rec."Broker Name" + '   ' + PurchHeader."No.");
                PurchHeader."Broker Name":=PurchRcptHeader_rec."Broker Name";
                PurchHeader.Brokerage:=PurchRcptHeader_rec.Brokerage;
                // PurchHeader."LR/RR No." := PurchRcptHeader_rec."LR/RR No.";
                // PurchHeader."LR/RR Date" := PurchRcptHeader_rec."LR/RR Date";
                // PurchHeader.Variety := PurchRcptHeader_rec.Variety;
                // PurchHeader.Validity := PurchRcptHeader_rec.Validity;
                PurchHeader."Vendor Invoice No.":=PurchRcptHeader_rec."Vendor Shipment No."; //vivek
                PurchHeader."Delivery Terms":=PurchRcptHeader_rec."Delivery Terms";
                // PurchHeader."Cash Discount" := PurchRcptHeader_rec."Cash Discount";
                //  PurchHeader.Discount := PurchRcptHeader_rec.di;
                PurchHeader."Order Date":=PurchRcptHeader_rec."Order Date";
                PurchHeader."Vehicle No.":=PurchRcptHeader_rec."Vehicle No.";
                PurchHeader."Vendor Invoice No.":=PurchRcptHeader_rec."Vendor Invoice No";
                PurchHeader."Vendor Invoice Date":=PurchRcptHeader_rec."Vendor Invoice Date";
                PurchHeader."LR/RR No.":=PurchRcptHeader_rec."LR/RR No.";
                PurchHeader."LR/RR Date":=PurchRcptHeader_rec."LR/RR Date";
                PurchHeader."Your Reference":=PurchRcptHeader_rec."Your Reference";
                PurchHeader."Control Sample":=PurchRcptHeader_rec."Control Sample";
                PurchHeader.Destination:=PurchRcptHeader_rec.Destination;
                PurchHeader.Brokerage:=PurchRcptHeader_rec.Brokerage;
                //PurchHeader."Vendor Invoice No.":=PurchRcptHeader_rec.BUY
                PurchHeader.Modify();
                Commit();
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnAfterCreateInvLines', '', true, true)]
    local procedure OnAfterCreateInvLines(var SalesShipmentLine2: Record "Sales Shipment Line"; var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
        SalesHeader."Broker Name ":=SalesShipmentHeader."Broker Name 1";
        SalesHeader."Name Of Transporter":=SalesShipmentHeader."Name Of Transporter";
        SalesHeader."Dispatch From ":=SalesShipmentHeader."Dispatch From ";
        SalesHeader."HS CODE":=SalesShipmentHeader."HS CODE";
        SalesHeader."Container No.":=SalesShipmentHeader."Container No.";
        SalesHeader."Seal No.":=SalesShipmentHeader."Seal No.";
        SalesHeader."PRE-CARRIAGE BY":=SalesShipmentHeader."PRE-CARRIAGE BY";
        SalesHeader."VESSEL & VOYAGE NO.":=SalesShipmentHeader."VESSEL & VOYAGE NO.";
        SalesHeader."External Document No.":=SalesShipmentHeader."External Document No.";
        SalesHeader."Your Reference":=SalesShipmentHeader."Your Reference";
        SalesHeader."Broker Code":=SalesShipmentHeader."Broker Name";
        SalesHeader."Delivery Terms":=SalesShipmentHeader."Delivery Terms";
        SalesHeader.Discount:=SalesShipmentHeader.Discount;
        SalesHeader."Requested Delivery Date":=SalesShipmentHeader."Requested Delivery Date";
        SalesHeader."Promised Delivery Date":=SalesShipmentHeader."Promised Delivery Date";
        SalesHeader."Country of final Destination":=SalesShipmentHeader."Country of final Destination";
        SalesHeader."Place of Receipt by pre-carrier":=SalesShipmentHeader."Place of Receipt by pre-carrier";
        SalesHeader."Terms of Delivery and Payment":=SalesShipmentHeader."Terms of Delivery and Payment";
        SalesHeader."Delivery Terms":=SalesShipmentHeader."Delivery Terms";
        SalesHeader.Discount:=SalesShipmentHeader.Discount;
        SalesHeader.Commison:=SalesShipmentHeader.Commison;
        SalesHeader."Port of loading":=SalesShipmentHeader."Port of loading";
        SalesHeader."Port of Discharge":=SalesShipmentHeader."Port of Discharge";
        SalesHeader."Vehicle No.":=SalesShipmentHeader."Vehicle No.";
        SalesHeader."Vehicle Type":=SalesShipmentHeader."Vehicle Type";
        SalesHeader."LR/RR No.":=SalesShipmentHeader."LR/RR No.";
        SalesHeader."LR/RR Date":=SalesShipmentHeader."LR/RR Date";
        SalesHeader."Policy No.":=SalesShipmentHeader."Policy No.";
        SalesHeader."PRE-CARRIAGE BY":=SalesShipmentHeader."PRE-CARRIAGE BY";
        SalesHeader.Narration:=SalesShipmentHeader.Narration;
        SalesHeader."HS CODE":=SalesShipmentHeader."HS CODE";
        SalesHeader."VESSEL & VOYAGE NO.":=SalesShipmentHeader."VESSEL & VOYAGE NO.";
        SalesHeader.Commison:=SalesShipmentHeader.Commison;
        // SalesHeader."Dispatch No." := SalesShipmentHeader."No.";
        SalesHeader."Port of loading":=SalesShipmentHeader."Port of loading";
        SalesHeader."Port of Discharge":=SalesShipmentHeader."Port of Discharge";
        SalesHeader."Payment Terms Code":=SalesShipmentHeader."Payment Terms Code";
        SalesHeader."Payment Method Code":=SalesShipmentHeader."Payment Method Code";
        //SalesHeader."Shipping No." := SalesShipmentHeader."Shipping No.";
        SalesHeader."Final Destination":=SalesShipmentHeader."Final Destination";
        SalesHeader."Delivery ":=SalesShipmentHeader."Delivery ";
        SalesHeader.Deduction:=SalesShipmentHeader.Deduction;
        SalesHeader."FOb Value":=SalesShipmentHeader."FOb Value";
        SalesHeader.Commison:=SalesShipmentHeader.Commison;
        SalesHeader."Driver Name":=SalesShipmentHeader."Driver Name";
        SalesHeader."Driver Number":=SalesShipmentHeader."Driver Number";
        SalesHeader."Transporter Name":=SalesShipmentHeader."Name Of Transporter";
        SalesHeader."Transport Method":=SalesShipmentHeader."Transport Method";
        SalesHeader."To Port of Discharge":=SalesShipmentHeader."To Port of Discharge";
        SalesHeader."Order Date":=SalesShipmentHeader."Order Date";
        // SalesHeader."Rice Variety" := SalesShipmentHeader."Rice Variety";
        // SalesHeader.Validity := SalesShipmentHeader.Validity;
        SalesHeader."Salesperson Code":=SalesShipmentHeader."Salesperson Code";
        SalesHeader."LR/RR No.":=SalesShipmentHeader."LR/RR No.";
        SalesHeader."LR/RR Date":=SalesShipmentHeader."LR/RR Date";
        SalesHeader."Vehicle No.":=SalesShipmentHeader."Vehicle No.";
        SalesHeader."Notify Party":=SalesShipmentHeader."Notify Party";
        SalesHeader."Vehicle Type":=SalesShipmentHeader."Vehicle Type";
        SalesHeader."Location Code":=SalesShipmentHeader."Location Code";
        // SalesHeader."General Terms" := SalesShipmentHeader."General Terms";
        // SalesHeader."Crop Year" := SalesShipmentHeader."Crop Year";
        // SalesHeader."Other Detail" := SalesShipmentHeader."Other Detail";
        // SalesHeader."Production Date of Goods" := SalesShipmentHeader."Production Date of Goods";
        // SalesHeader."Expiry Date of Goods" := SalesShipmentHeader."Expiry Date of Goods";
        // SalesHeader."Export HS Code" := SalesShipmentHeader."Export HS Code";
        // SalesHeader."Type of Container " := SalesShipmentHeader."Type of Container ";
        // SalesHeader."Buyer 2" := SalesShipmentHeader."Buyer 2";
        // SalesHeader."New Order No." := SalesShipmentHeader."Order No.";//vk
        // SalesHeader."Documentary Credit Issuing Bank" := SalesShipmentHeader."Documentary Credit Issuing Bank";
        // SalesHeader."Documentary Credit Number & Date" := SalesShipmentHeader."Documentary Credit Number & Date";
        // SalesHeader."Insurance Value" := SalesShipmentHeader."Insurance Value";
        SalesHeader."Policy No.":=SalesShipmentHeader."Policy No.";
        // SalesLine."Description 2" := SalesShipmentLine2."Description 2";
        SalesLine."Ship-to Bags":=SalesShipmentLine2."Ship-to Bags";
        SalesLine."Unit Price(LCY)":=SalesShipmentLine2."Unit Price(LCY)";
        SalesLine."Purchase Order No.":=SalesShipmentLine2."Purchase Order No.";
        SalesLine."Purch. Order Line No.":=SalesShipmentLine2."Purch. Order Line No.";
        SalesLine."Customer Rate":=SalesShipmentLine2."Customer Rate";
        // SalesHeader."Transport Name." := SalesShipmentHeader."Transport Name.";
        // SalesHeader."Sales Contract No." := SalesShipmentHeader."Sales Contract No.";
        SalesHeader.Modify();
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gate Entry Post mk", 'OnBeforePostGateEntry', '', false, false)]
    local procedure OnBeforePostGateEntry(var GateEntryHeader: Record "Gate Entry Header")
    var
        GateEntryItemLine: Record "Gate Entry Item Line";
        GEL: Record "Gate Entry Line";
        gateentry: Record "Gate Entry Header";
        ItemRec: Record Item;
    begin
        if GateEntryHeader."Entry Type" = GateEntryHeader."Entry Type"::Inward then begin
            // if GateEntryHeader."Challan No." = '' then
            //     Error('Challan No. must have a value in Gate Entry Header');
            //manoj 25/4/24 start
            if GateEntryHeader."Item Description" = '' then Error('Plese Fill Item Description');
            //manoj 25/4/24 end
            if GateEntryHeader.Type = GateEntryHeader.Type::Vendor then begin
                GEL.Reset();
                GEL.SetRange("Entry Type", GateEntryHeader."Entry Type");
                GEL.SetRange(GEL."Gate Entry No.", GateEntryHeader."No.");
                if GEL.FindFirst()then repeat GateEntryItemLine.Reset();
                        GateEntryItemLine.SetRange(GateEntryItemLine."Gate Entry No.", GateEntryHeader."No.");
                        // GateEntryItemLine.SetRange(GateEntryItemLine."Document Line No.", GEL."Line No.");
                        if not GateEntryItemLine.FindFirst()then //  Error('Please fill Item details.');
                            GateEntryItemLine.SetFilter(GateEntryItemLine."Receive Qty", '>%1', 0);
                        if not GateEntryItemLine.FindFirst()then Error('Please fill Receive Qty in Item details. ' + GateEntryItemLine."Item No.");
                    until GEL.Next() = 0;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePostPurchaseDoc', '', false, false)]
    local procedure OnBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; CommitIsSupressed: Boolean; var HideProgressWindow: Boolean; var ItemJnlPostLine: Codeunit "Item Jnl.-Post Line"; var IsHandled: Boolean)
    var
        PostedGateEntry: Record "Gate Entry Attachment";
        PurchaseLine: Record "Purchase Line";
        PGETL: Record "Posted Gate Entry Item Line";
        Purheder: Record "Purchase Header";
        NoSerise: Record "No. Series";
        Unlodingdetail: Record "Unloading Details";
        PGEIL: Record "Posted Gate Entry Item Line";
        ITEMREC: Record Item;
    begin
        // PurchaseHeader.TestField("PB Order Type");////comment manoj
        //start mj
        if(PurchaseHeader."Location Code" <> 'JOBWORK')then begin
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item); //kartik 2 sep
            if PurchaseLine.FindFirst()then repeat PostedGateEntry.Reset();
                    PostedGateEntry.SetRange("Source No.", PurchaseLine."Document No.");
                    PostedGateEntry.SetRange("Source Type", PostedGateEntry."Source Type"::"Purchase Order");
                    PostedGateEntry.SetRange("Entry Type", PostedGateEntry."Entry Type"::Inward);
                    if PostedGateEntry.FindFirst()then begin
                        Unlodingdetail.Reset();
                        Unlodingdetail.SetRange("Entry Type", Unlodingdetail."Entry Type"::Inward);
                        Unlodingdetail.SetRange("PO No.", PurchaseLine."Document No.");
                        Unlodingdetail.SetRange("Item No.", PurchaseLine."No.");
                        Unlodingdetail.SetRange("PO Line No.", PurchaseLine."Line No.");
                        Unlodingdetail.SetRange("Gate Entry No.", PostedGateEntry."Gate Entry No.");
                    // if not Unlodingdetail.FindFirst() then begin
                    //     // if (PurchaseLine."Location Code" <> 'FOOD') and (PurchaseLine."Location Code" <> 'STORE') and (PurchaseLine."Location Code" <> 'FOOD-STORE') then
                    //     //     Error('Plese Unloding Detail Fill');
                    // end;
                    end;
                    //start Manoj 24/4/24
                    PostedGateEntry.SetRange("Source No.", PurchaseLine."Document No.");
                    PostedGateEntry.SetRange("Source Type", PostedGateEntry."Source Type"::"Purchase Order");
                    PostedGateEntry.SetRange("Entry Type", PostedGateEntry."Entry Type"::Inward);
                    if PostedGateEntry.FindFirst()then begin
                        PGEIL.SetRange("Entry Type", Unlodingdetail."Entry Type"::Inward);
                        PGEIL.SetRange("PO Document No.", PurchaseLine."Document No.");
                        PGEIL.SetRange("Item No.", PurchaseLine."No.");
                        PGEIL.SetRange("PO Line No.", PurchaseLine."Line No.");
                        PGEIL.SetRange("Gate Entry No.", PostedGateEntry."Gate Entry No.");
                        if PGEIL.FindFirst()then begin
                        // if PGEIL."Receive Qty" <> PGEIL."Rejected Qty" then//2/07/24 add mjmj
                        // if PGEIL."Final Weight" = 0 then
                        //     Error('Please fill Net Qty Recive in Posted Gate Entry Item List');
                        end;
                    end;
                /// end Manoj 24/4/24
                until PurchaseLine.Next() = 0;
            //end mj 
            if(PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice)then PurchaseHeader.TestField("Vendor Invoice No."); //add 19-6-24 add manoj
            if(PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice) or (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Credit Memo") or (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Return Order")then exit;
            PurchaseHeader.TestField("Payment Terms Code");
            PurchaseHeader.TestField("Payment Method Code");
            PurchaseHeader.TestField("Location Code");
            if not PreviewMode then begin
                PostedGateEntry.Reset();
                PostedGateEntry.SetRange(PostedGateEntry."Entry Type", PostedGateEntry."Entry Type"::Inward);
                PostedGateEntry.SetRange(PostedGateEntry."Source Type", PostedGateEntry."Source Type"::"Purchase Order");
                PostedGateEntry.SetRange(PostedGateEntry."Source No.", PurchaseHeader."No.");
                if NOT PostedGateEntry.FindFirst()then //Adarsh 7-1-25
                    if PurchaseLine."Location Code" <> '' then begin
                        ITEMREC.Reset();
                        if ITEMREC.get(PurchaseLine."No.")then if ITEMREC."Inventory Posting Group" = 'RICE BASMATI' then begin
                            end
                            else if PurchaseHeader."Ship-to Code" = '' THEN //) and (PurchaseHeader."Skip Gate Enrty" = false) then;
 //add MJ 030924 and (PurchaseHeader."Skip Gate Enrty" = false)
                                    Error('Please Post Gate Entry and attach with this PO.');
                    end;
                usersetup.Reset();
                usersetup.Get(UserId);
                if usersetup.SkipQuality = false then begin
                    PurchaseLine.Reset();
                    PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                    PurchaseLine.SetRange(PurchaseLine.Type, PurchaseLine.Type::Item);
                    PurchaseLine.SetFilter("Qty. to Receive", '<>0');
                    PurchaseLine.SetRange("Quality To be Done", true);
                    if PurchaseLine.FindFirst()then repeat PostedGateEntry.Reset();
                            PostedGateEntry.SetRange(PostedGateEntry."Entry Type", PostedGateEntry."Entry Type"::Inward);
                            PostedGateEntry.SetRange(PostedGateEntry."Source Type", PostedGateEntry."Source Type"::"Purchase Order");
                            PostedGateEntry.SetRange(PostedGateEntry."Source No.", PurchaseHeader."No.");
                            if PostedGateEntry.FindFirst()then begin
                                PGETL.Reset();
                                PGETL.SetRange(PGETL."Gate Entry No.", PostedGateEntry."Gate Entry No.");
                                PGETL.SetRange("Post Quality Done", false);
                                if PGETL.FindFirst()then Error('Please Post Quality for this PO.');
                            end;
                        until PurchaseLine.Next() = 0;
                end;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnValidatePaymentTermsCodeOnBeforeValidateDueDate, '', false, false)]
    local procedure "Purchase Header_OnValidatePaymentTermsCodeOnBeforeValidateDueDate"(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterGetNoSeriesCode', '', false, false)]
    local procedure OnAfterGetNoSeriesCode(var PurchHeader: Record "Purchase Header"; PurchSetup: Record "Purchases & Payables Setup"; var NoSeriesCode: Code[20])
    begin
        case PurchHeader."Document Type" of PurchHeader."Document Type"::Sauda: NoSeriesCode:=PurchSetup."Sauda No.";
        end;
    end;
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnBeforeUpdateLocationCode', '', false, false)]
    local procedure OnBeforeUpdateLocationCode(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; var IsHandled: Boolean)
    begin
        if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Sauda then IsHandled:=true;
    end;
    [EventSubscriber(ObjectType::codeunit, codeunit::"Purch.-Post (Yes/No)", 'OnBeforeSelectPostOrderOption', '', false, false)]
    local procedure OnBeforeSelectPostOrderOption(var PurchaseHeader: Record "Purchase Header"; DefaultOption: Integer; var Result: Boolean; var IsHandled: Boolean)
    var
        UserSetup_rec: Record "User Setup";
        PostingSelectionManagement: Codeunit "Posting Selection Management";
    begin
        Clear(UserSetup_rec);
        if UserSetup_rec.get(UserId)then begin
            if(UserSetup_rec."Purchase Invoice" = false) and (UserSetup_rec."Purchase Receive" = false)then IsHandled:=true;
            if(UserSetup_rec."Purchase Invoice" = true) and (UserSetup_rec."Purchase Receive" = false)then begin
                Result:=ConfirmPostPurchaseDocumentInvoice(PurchaseHeader, DefaultOption, false, false);
                IsHandled:=true;
            end;
            if(UserSetup_rec."Purchase Invoice" = false) and (UserSetup_rec."Purchase Receive" = true)then begin
                Result:=ConfirmPostPurchaseDocumentReceive(PurchaseHeader, DefaultOption, false, false);
                IsHandled:=true;
            end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnPostSalesLineOnAfterCollectValueEntryRelation, '', false, false)]
    local procedure OnPostSalesLineOnAfterCollectValueEntryRelation(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesInvoiceLine: Record "Sales Invoice Line"; var SalesLine: Record "Sales Line")
    var
    begin
        SalesInvoiceLine."Brand Name ":=SalesLine."Brand Name ";
        SalesInvoiceLine."Container No.":=SalesLine."Container No.";
        SalesInvoiceLine."Contractor Name":=SalesLine."Contractor Name";
        SalesInvoiceHeader."Container No.":=SalesHeader."Container No.";
        SalesInvoiceHeader."To Port of Discharge":=SalesHeader."To Port of Discharge";
        SalesInvoiceHeader."WORK DESCRIPTION 1":=SalesHeader."WORK DESCRIPTION 1";
        SalesInvoiceLine."Description 3":=SalesLine."Description 3";
        SalesInvoiceLine."Description 4":=SalesLine."Description 4";
        SalesInvoiceLine."Description 5":=SalesLine."Description 5";
        SalesInvoiceLine."Item Work Description":=SalesLine."Item Work Description";
        SalesInvoiceLine."Ship-to Bags":=SalesLine."Ship-to Bags";
    end;
    //     Clear(UserSetup_rec);
    //     if UserSetup_rec.get(UserId) then begin
    //         if (UserSetup_rec."Sales Invoice" = false) and (UserSetup_rec."Sales Invoice" = false)
    //         then
    //             IsHandled := true;
    //         if (UserSetup_rec."Sales Invoice" = true) and (UserSetup_rec."Sales Invoice" = false)
    //          then begin
    //             Result := ConfirmPostSalesDocument(SalesHeader, DefaultOption, false, false);
    //             IsHandled := true;
    //         end;
    //         if (UserSetup_rec."Purchase Invoice" = false) and (UserSetup_rec."Purchase Receive" = true)
    //         then begin
    //             Result := ConfirmPostPurchaseDocumentReceive(SalesHeader, DefaultOption, false, false);
    //             IsHandled := true;
    //         end;
    //     end;
    // end;
    procedure ConfirmPostPurchaseDocumentReceive(var PurchaseHeaderToPost: Record "Purchase Header"; DefaultOption: Integer; WithPrint: Boolean; WithEmail: Boolean)Result: Boolean var
        PurchaseHeader: Record "Purchase Header";
        UserSetupManagement: Codeunit "User Setup Management";
        ConfirmManagement: Codeunit "Confirm Management";
        Selection: Integer;
    begin
        if DefaultOption > 3 then DefaultOption:=3;
        if DefaultOption <= 0 then DefaultOption:=1;
        PurchaseHeader.Copy(PurchaseHeaderToPost);
        case PurchaseHeader."Document Type" of PurchaseHeader."Document Type"::Order: begin
            UserSetupManagement.GetPurchaseInvoicePostingPolicy(PurchaseHeader.Receive, PurchaseHeader.Invoice);
            case true of not PurchaseHeader.Receive and not PurchaseHeader.Invoice: begin
                Selection:=StrMenu('Receive', 1);
                if Selection = 0 then exit(false);
                PurchaseHeader.Receive:=Selection in[1, 3];
                PurchaseHeader.Invoice:=Selection in[2, 3];
            end;
            PurchaseHeader.Receive and not PurchaseHeader.Invoice: if not ConfirmManagement.GetResponseOrDefault(GetReceiveConfirmationMessage(), true)then exit(false);
            PurchaseHeader.Receive and PurchaseHeader.Invoice: if not ConfirmManagement.GetResponseOrDefault(GetReceiveInvoiceConfirmationMessage(), true)then exit(false);
            end;
        end;
        end;
        PurchaseHeaderToPost.Copy(PurchaseHeader);
        exit(true);
    end;
    procedure ConfirmPostPurchaseDocumentInvoice(var PurchaseHeaderToPost: Record "Purchase Header"; DefaultOption: Integer; WithPrint: Boolean; WithEmail: Boolean)Result: Boolean var
        PurchaseHeader: Record "Purchase Header";
        UserSetupManagement: Codeunit "User Setup Management";
        ConfirmManagement: Codeunit "Confirm Management";
        Selection: Integer;
    begin
        if DefaultOption > 3 then DefaultOption:=3;
        if DefaultOption <= 0 then DefaultOption:=1;
        PurchaseHeader.Copy(PurchaseHeaderToPost);
        case PurchaseHeader."Document Type" of PurchaseHeader."Document Type"::Order: begin
            UserSetupManagement.GetPurchaseInvoicePostingPolicy(PurchaseHeader.Receive, PurchaseHeader.Invoice);
            case true of not PurchaseHeader.Receive and not PurchaseHeader.Invoice: begin
                Selection:=StrMenu('Invoice', 1);
                if Selection = 0 then exit(false);
                PurchaseHeader.Receive:=Selection in[1, 3];
                PurchaseHeader.Invoice:=Selection in[2, 3];
            end;
            PurchaseHeader.Receive and not PurchaseHeader.Invoice: if not ConfirmManagement.GetResponseOrDefault(GetReceiveConfirmationMessage(), true)then exit(false);
            PurchaseHeader.Receive and PurchaseHeader.Invoice: if not ConfirmManagement.GetResponseOrDefault(GetReceiveInvoiceConfirmationMessage(), true)then exit(false);
            end;
        end;
        end;
        PurchaseHeaderToPost.Copy(PurchaseHeader);
        exit(true);
    end;
    procedure ConfirmPostPurchaseDocumentReceiveandInvoice(var PurchaseHeaderToPost: Record "Purchase Header"; DefaultOption: Integer; WithPrint: Boolean; WithEmail: Boolean)Result: Boolean var
        PurchaseHeader: Record "Purchase Header";
        UserSetupManagement: Codeunit "User Setup Management";
        ConfirmManagement: Codeunit "Confirm Management";
        Selection: Integer;
    begin
        if DefaultOption > 3 then DefaultOption:=3;
        if DefaultOption <= 0 then DefaultOption:=1;
        PurchaseHeader.Copy(PurchaseHeaderToPost);
        case PurchaseHeader."Document Type" of PurchaseHeader."Document Type"::Order: begin
            UserSetupManagement.GetPurchaseInvoicePostingPolicy(PurchaseHeader.Receive, PurchaseHeader.Invoice);
            case true of not PurchaseHeader.Receive and not PurchaseHeader.Invoice: begin
                Selection:=StrMenu('Receive and Invoice', 1);
                if Selection = 0 then exit(false);
                PurchaseHeader.Receive:=Selection in[1, 3];
                PurchaseHeader.Invoice:=Selection in[2, 3];
            end;
            PurchaseHeader.Receive and not PurchaseHeader.Invoice: if not ConfirmManagement.GetResponseOrDefault(GetReceiveConfirmationMessage(), true)then exit(false);
            PurchaseHeader.Receive and PurchaseHeader.Invoice: if not ConfirmManagement.GetResponseOrDefault(GetReceiveInvoiceConfirmationMessage(), true)then exit(false);
            end;
        end;
        end;
        PurchaseHeaderToPost.Copy(PurchaseHeader);
        exit(true);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GST Sales Validation", OnBeforeCheckHeaderLocation, '', false, false)]
    local procedure "GST Sales Validation_OnBeforeCheckHeaderLocation"(SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    //  if CompanyName = 'VEETEE FINE FOOD LIMITED1' then begin
    // SalesLine.TestField("Location Code");
    // IsHandled := true;
    // exit;
    //  end;
    end;
    // //--mj
    // [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeCalcInvDiscToInvoiceProcedure', '', false, false)]
    // local procedure OnBeforeCalcInvDiscToInvoiceProcedure(var PurchaseLine: Record "Purchase Line"; Currency: Record Currency; var IsHandled: Boolean)
    // begin
    //     IsHandled := true;
    //     exit
    // end;
    // //--
    [EventSubscriber(ObjectType::Report, Report::"Customer - Top 10 List", OnAfterIntegerOnAfterGetRecord, '', false, false)]
    local procedure OnAfterIntegerOnAfterGetRecord(var TempCustomerAmount: Record "Customer Amount" temporary)
    begin
    end;
    local procedure GetShipConfirmationMessage(): Text begin
        exit(ShipConfirmQst);
    end;
    local procedure GetShipInvoiceConfirmationMessage(): Text begin
        exit(ShipInvoiceConfirmQst);
    end;
    local procedure GetReceiveConfirmationMessage(): Text begin
        exit(ReceiveConfirmQst);
    end;
    local procedure GetReceiveInvoiceConfirmationMessage(): Text begin
        exit(ReceiveInvoiceConfirmQst);
    end;
    var a: report 104;
    usersetup: Record "User Setup";
    ItemJnlPostD: Codeunit "Item Jnl.-Post Batch";
    ShipInvoiceOptionsQst: Label '&Ship,&Invoice,Ship &and Invoice';
    ReceiveInvoiceOptionsQst: Label '&Receive,&Invoice,Receive &and Invoice';
    ShipInvoiceFromWhseQst: Label '&Ship,Ship &and Invoice';
    ReceiveInvoiceFromWhseQst: Label '&Receive,Receive &and Invoice';
    PostDocConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
    PostWhseAndDocConfirmQst: Label 'Do you want to post the %1 and %2?', Comment = '%1 = Activity Type, %2 = Document Type';
    PostAndPrintConfirmQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
    PostAndEmailConfirmQst: Label 'Do you want to post and email the %1?', Comment = '%1 = Document Type';
    ShipConfirmQst: Label 'Do you want to post the shipment?';
    ShipInvoiceConfirmQst: Label 'Do you want to post the shipment and invoice?';
    ReceiveConfirmQst: Label 'Do you want to post the receipt?';
    ReceiveInvoiceConfirmQst: Label 'Do you want to post the receipt and invoice?';
    PostingInvoiceProhibitedErr: Label 'You cannot post the invoice because %1 is %2 in %3.', Comment = '%1 = Invoice Posting Policy, %2 = Prohibited, %3 = User Setup';
    CompInfor: record "Company Information";
    myInt: Integer;
    PurchaseLine: Record "Purchase Line";
    ItemSpecification: Record "Tracking Specification";
}
