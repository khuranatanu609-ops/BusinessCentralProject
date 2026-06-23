Codeunit 50008 "EInvoice Managment"
{
    [EventSubscriber(ObjectType::Page, Page::"Sales Order", OnBeforeValidateShipToOptions, '', false, false)]
    local procedure Shiptocodemodify(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)", "Alternate Shipping Address", "Custom Address"; var IsHandled: Boolean)
    var
        SaleslineRec: Record "Sales Line";
    begin
        if ShipToOptions = ShipToOptions::"Alternate Shipping Address" then begin
            IsHandled:=true;
            SaleslineRec.Reset();
            SaleslineRec.SetRange("Document No.", SalesHeader."No.");
            if SaleslineRec.FindFirst()then begin
                repeat SaleslineRec."Temp Quantity Shipped":=SaleslineRec."Qty. Shipped (Base)";
                    SaleslineRec."Qty. Shipped (Base)":=0;
                    SaleslineRec.Modify();
                // SaleslineRec."Qty. Shipped (Base)" := SaleslineRec."Temp Quantity Shipped";
                // SaleslineRec.Modify();
                until SaleslineRec.Next() = 0;
            end;
        end;
    end;
    [IntegrationEvent(false, false)]
    local procedure OnAfterValidateShippingOptions(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)", "Alternate Shipping Address", "Custom Address")
    begin
    end;
    [EventSubscriber(ObjectType::Page, Page::"Sales Order", OnAfterValidateShippingOptions, '', false, false)]
    local procedure Shiptocodemodify2(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)", "Alternate Shipping Address", "Custom Address")
    var
        SaleslineRec: Record "Sales Line";
    begin
        SaleslineRec.Reset();
        SaleslineRec.SetRange("Document No.", SalesHeader."No.");
        if SaleslineRec.FindFirst()then begin
            repeat SaleslineRec."Qty. Shipped (Base)":=SaleslineRec."Temp Quantity Shipped";
                SaleslineRec.Modify();
            until SaleslineRec.Next() = 0;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Vendor Mgt.", 'OnAfterSetFilterForExternalDocNo', '', true, true)]
    local procedure OnAfterSetFilterForExternalDocNo(var VendorLedgerEntry: Record "Vendor Ledger Entry"; DocumentDate: Date)
    begin
        VendorLedgerEntry.SetRange("Posting Date", 20250401D, today);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnCheckExternalDocumentNumberOnAfterSetFilters', '', true, true)]
    local procedure OnCheckExternalDocumentNumberOnAfterSetFilters(var VendLedgEntry: Record "Vendor Ledger Entry"; PurchaseHeader: Record "Purchase Header")
    begin
        VendLedgEntry.SetRange("Posting Date", 20250401D, today);
    end;
    // [IntegrationEvent(false, false)]
    // local procedure OnBeforeValidateShipToOptions(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)","Alternate Shipping Address","Custom Address"; var IsHandled: Boolean)
    // begin
    // end;
    [EventSubscriber(ObjectType::Page, Page::"Sales Order", OnBeforeValidateShipToOptions, '', true, true)]
    local procedure SkipShiptoCode(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)", "Alternate Shipping Address", "Custom Address"; var IsHandled: Boolean)
    var
        SaleslineRec: Record "Sales Line";
    begin
        SaleslineRec.Reset();
        SaleslineRec.SetRange("Document No.", SalesHeader."No.");
        if SaleslineRec.FindFirst()then begin
            //repeat
            SaleslineRec."Temp Quantity Shipped":=SaleslineRec."Quantity Shipped";
            SaleslineRec."Quantity Shipped":=0;
            SaleslineRec.Modify();
        //until SaleslineRec.Next() = 0;
        end;
    end;
    // [IntegrationEvent(false, false)]
    // local procedure OnAfterValidateShippingOptions(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)","Alternate Shipping Address","Custom Address")
    // begin
    // end;
    [EventSubscriber(ObjectType::Page, Page::"Sales Order", OnAfterValidateShippingOptions, '', true, true)]
    local procedure SkipShiptoCode2(var SalesHeader: Record "Sales Header"; ShipToOptions: Option "Default (Sell-to Address)", "Alternate Shipping Address", "Custom Address")
    var
        SaleslineRec: Record "Sales Line";
    begin
        SaleslineRec.Reset();
        SaleslineRec.SetRange("Document No.", SalesHeader."No.");
        if SaleslineRec.FindFirst()then begin
            // repeat
            SaleslineRec."Quantity Shipped":=SaleslineRec."Temp Quantity Shipped";
            SaleslineRec.Modify();
        //until SaleslineRec.Next() = 0;
        end;
    end;
    trigger OnRun()
    begin
    end;
    var SessionId: Text;
    // VarEInvoiceDotNet: dotnet FinalEInvoice;
    VarJsonObject: JsonObject;
    GSTRegRec: Record "GST Registration Nos.";
    VarEinvoiceResult: Text;
    WebClient: HttpClient;
    SalesInvoiceHeader: Record "Sales Invoice Header";
    SalesCrMemo: Record "Sales Cr.Memo Header";
    PurchaseCrMemo: Record "Purch. Cr. Memo Hdr.";
    EInvoiceEntry_Rec: Record "EInvoice Header";
    GetEinvoiceEntries: Record "EInvoice Header";
    EInvoiceEntry2: Record "EInvoice Header";
    DocumentType: Text;
    EntryType: Text;
    JsonMgmt: Codeunit "JSON Management";
    AckNo: Text;
    AckDate: Text;
    IRN: Text;
    QrCodeUrl: Text;
    EwayQrCodeUrl: Text;
    EwayBarCodeUrl: Text;
    EwayBillNo: Text;
    EwayBillDate: Text;
    EwayBillUpto: Text;
    CancelDate: Text;
    TempBlob: Codeunit "Temp Blob";
    Base64Convert: Codeunit "Base64 Convert";
    QrOutStrm: OutStream;
    QrInStrm: InStream;
    Content: HttpContent;
    Response: HttpResponseMessage;
    InStr: InStream;
    // procedure GenerateEInvoiceFromBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text)
    // begin
    //     if Confirm('Do you want to generate E-Invoice') then begin
    //         GetEinvoiceEntries.Reset;
    //         GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
    //         GetEinvoiceEntries.SetFilter("Entry Type", RecEntryType);
    //         GetEinvoiceEntries.SetFilter("Document Type", RecDocumentType);
    //         if GetEinvoiceEntries.FindFirst then begin
    //             GSTRegRec.Reset;
    //             GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
    //             VarEinvoiceResult := GenerateEInvoiceForTaxPayerGSPBC(RecDocumentNo, RecDocumentType, RecEntryType);
    //             if StrPos(VarEinvoiceResult, 'errorMessage') > 0 then
    //                 Message(VarEinvoiceResult)
    //             else begin
    //                 if StrPos(VarEinvoiceResult, 'AckNo') > 0 then begin
    //                     JsonMgmt.InitializeObject(VarEinvoiceResult);
    //                     JsonMgmt.GetStringPropertyValueByName('AckNo', AckNo);
    //                     JsonMgmt.GetStringPropertyValueByName('AckDt', AckDate);
    //                     JsonMgmt.GetStringPropertyValueByName('Irn', IRN);
    //                     JsonMgmt.GetStringPropertyValueByName('SignedQrCodeImage', QrCodeUrl);
    //                     JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
    //                     JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
    //                     JsonMgmt.GetStringPropertyValueByName('EwbNo', EwayBillNo);
    //                     JsonMgmt.GetStringPropertyValueByName('EwbDt', EwayBillDate);
    //                     JsonMgmt.GetStringPropertyValueByName('Ewbvalidupto', EwayBillUpto);
    //                     Message('AckNo :' + AckNo + '\AckDt: ' + AckNo + '\Irn: ' + IRN);
    //                     Clear(EInvoiceEntry2);
    //                     if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.") then begin
    //                         EInvoiceEntry2."ACK No." := AckNo;
    //                         EInvoiceEntry2."ACK Date" := AckDate;
    //                         EInvoiceEntry2."IRN No." := IRN;
    //                         EInvoiceEntry2."QR Code URL" := QrCodeUrl;
    //                         Clear(WebClient);
    //                         Clear(InStr);
    //                         WebClient.Get(QrCodeUrl, Response);
    //                         Response.Content.ReadAs(InStr);
    //                         EInvoiceEntry2."QR Code URL Image".CreateOutStream(QrOutStrm);
    //                         CopyStream(QrOutStrm, InStr);
    //                         if EwayBillNo <> '' then begin
    //                             EInvoiceEntry2."EwayBillQrCode Url" := EwayQrCodeUrl;
    //                             Clear(WebClient);
    //                             Clear(InStr);
    //                             WebClient.Get(EwayQrCodeUrl, Response);
    //                             Response.Content.ReadAs(InStr);
    //                             EInvoiceEntry2."EwayBill QrCode Image".CreateOutStream(QrOutStrm);
    //                             CopyStream(QrOutStrm, InStr);
    //                             EInvoiceEntry2."EwayBillBarCode Url" := EwayBarCodeUrl;
    //                             Clear(WebClient);
    //                             Clear(InStr);
    //                             WebClient.Get(EwayBarCodeUrl, Response);
    //                             Response.Content.ReadAs(InStr);
    //                             EInvoiceEntry2."EwayBill BarCode Image".CreateOutStream(QrOutStrm);
    //                             CopyStream(QrOutStrm, InStr);
    //                         end;
    //                         EInvoiceEntry2.Modify;
    //                     end;
    //                 end else begin
    //                     Message(VarEinvoiceResult);
    //                 end;
    //             end;
    //         end;
    //     end;
    // end;
    procedure GenerateEInvoiceFromBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text)
    var
        SIH: Record "Sales Invoice Header";
        SCH: Record "Sales Cr.Memo Header";
        TSH: Record "Transfer Shipment Header";
        InStrEinQr: InStream;
        OutStrEinQr: OutStream;
        EinvAckDate: DateTime;
    begin
        if Confirm('Do you want to generate E-Invoice')then begin
            GetEinvoiceEntries.Reset;
            GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
            GetEinvoiceEntries.SetFilter("Entry Type", RecEntryType);
            GetEinvoiceEntries.SetFilter("Document Type", RecDocumentType);
            if GetEinvoiceEntries.FindFirst then begin
                GSTRegRec.Reset;
                GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
                VarEinvoiceResult:=GenerateEInvoiceForTaxPayerGSPBC(RecDocumentNo, RecDocumentType, RecEntryType);
                if StrPos(VarEinvoiceResult, 'errorMessage') > 0 then Message(VarEinvoiceResult)
                else
                begin
                    if StrPos(VarEinvoiceResult, 'AckNo') > 0 then begin
                        JsonMgmt.InitializeObject(VarEinvoiceResult);
                        JsonMgmt.GetStringPropertyValueByName('AckNo', AckNo);
                        JsonMgmt.GetStringPropertyValueByName('AckDt', AckDate);
                        JsonMgmt.GetStringPropertyValueByName('Irn', IRN);
                        JsonMgmt.GetStringPropertyValueByName('SignedQrCodeImage', QrCodeUrl);
                        JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                        JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                        JsonMgmt.GetStringPropertyValueByName('EwbNo', EwayBillNo);
                        JsonMgmt.GetStringPropertyValueByName('EwbDt', EwayBillDate);
                        JsonMgmt.GetStringPropertyValueByName('Ewbvalidupto', EwayBillUpto);
                        Message('AckNo :' + AckNo + '\AckDt: ' + AckNo + '\Irn: ' + IRN);
                        Clear(EInvoiceEntry2);
                        if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.")then begin
                            EInvoiceEntry2."ACK No.":=AckNo;
                            EInvoiceEntry2."ACK Date":=AckDate;
                            EInvoiceEntry2."IRN No.":=IRN;
                            EInvoiceEntry2."QR Code URL":=QrCodeUrl;
                            Clear(WebClient);
                            Clear(InStrEinQr);
                            WebClient.Get(QrCodeUrl, Response);
                            Response.Content.ReadAs(InStrEinQr);
                            EInvoiceEntry2."QR Code URL Image".CreateOutStream(OutStrEinQr);
                            CopyStream(OutStrEinQr, InStrEinQr);
                            if EwayBillNo <> '' then begin
                                EInvoiceEntry2."EwayBillQrCode Url":=EwayQrCodeUrl;
                                Clear(WebClient);
                                Clear(InStr);
                                WebClient.Get(EwayQrCodeUrl, Response);
                                Response.Content.ReadAs(InStr);
                                EInvoiceEntry2."EwayBill QrCode Image".CreateOutStream(QrOutStrm);
                                CopyStream(QrOutStrm, InStr);
                                EInvoiceEntry2."EwayBillBarCode Url":=EwayBarCodeUrl;
                                Clear(WebClient);
                                Clear(InStr);
                                WebClient.Get(EwayBarCodeUrl, Response);
                                Response.Content.ReadAs(InStr);
                                EInvoiceEntry2."EwayBill BarCode Image".CreateOutStream(QrOutStrm);
                                CopyStream(QrOutStrm, InStr);
                                EInvoiceEntry2."Eway Bill No.":=EwayBillNo;
                                EInvoiceEntry2."Eway Bill Date":=EwayBillDate;
                                EInvoiceEntry2."Eway Bill Valid Upto":=EwayBillUpto;
                            end;
                            EInvoiceEntry2.Modify;
                            Clear(SIH);
                            if SIH.Get(RecDocumentNo)then begin
                                SIH."QR Code":=EInvoiceEntry2."QR Code URL Image";
                                SIH."Acknowledgement No.":=EInvoiceEntry2."ACK No.";
                                Evaluate(EinvAckDate, EInvoiceEntry2."ACK Date");
                                SIH."Acknowledgement Date":=EinvAckDate;
                                SIH."IRN Hash":=EInvoiceEntry2."IRN No.";
                                SIH."E-Way Bill No.":=EInvoiceEntry2."Eway Bill No.";
                                SIH.Modify();
                            end;
                            Clear(TSH);
                            if TSH.Get(RecDocumentNo)then begin
                                TSH."QR Code":=EInvoiceEntry2."QR Code URL Image";
                                TSH."Acknowledgement No.":=EInvoiceEntry2."ACK No.";
                                Evaluate(EinvAckDate, EInvoiceEntry2."ACK Date");
                                TSH."Acknowledgement Date":=EinvAckDate;
                                TSH."IRN Hash":=EInvoiceEntry2."IRN No.";
                                TSH."E-Way Bill No.":=EInvoiceEntry2."Eway Bill No.";
                                TSH.Modify();
                            end;
                            Clear(SCH);
                            if SCH.Get(RecDocumentNo)then begin
                                SCH."QR Code":=EInvoiceEntry2."QR Code URL Image";
                                SCH."Acknowledgement No.":=EInvoiceEntry2."ACK No.";
                                Evaluate(EinvAckDate, EInvoiceEntry2."ACK Date");
                                SCH."Acknowledgement Date":=EinvAckDate;
                                SCH."IRN Hash":=EInvoiceEntry2."IRN No.";
                                //SCH."E-Way Bill No." := EInvoiceEntry2."Eway Bill No.";
                                SCH.Modify();
                            end;
                        end;
                    end
                    else
                    begin
                        Message(VarEinvoiceResult);
                    end;
                end;
            end;
        end;
    end;
    procedure GenerateEInvoiceForB2CFromBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text)
    begin
        if Confirm('Do you want to generate E-Invoice')then begin
            GetEinvoiceEntries.Reset;
            GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
            GetEinvoiceEntries.SetFilter("Entry Type", RecEntryType);
            GetEinvoiceEntries.SetFilter("Document Type", RecDocumentType);
            if GetEinvoiceEntries.FindFirst then begin
                GSTRegRec.Reset;
                GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
                VarEinvoiceResult:=GenerateEInvoiceForTaxPayerForB2CGSPBC(RecDocumentNo, RecDocumentType, RecEntryType);
                if StrPos(VarEinvoiceResult, 'errorMessage') > 0 then Message(VarEinvoiceResult)
                else
                begin
                    if StrPos(VarEinvoiceResult, 'AckNo') > 0 then begin
                        JsonMgmt.InitializeObject(VarEinvoiceResult);
                        JsonMgmt.GetStringPropertyValueByName('AckNo', AckNo);
                        JsonMgmt.GetStringPropertyValueByName('AckDt', AckDate);
                        JsonMgmt.GetStringPropertyValueByName('Irn', IRN);
                        JsonMgmt.GetStringPropertyValueByName('SignedQrCodeImage', QrCodeUrl);
                        Message('AckNo :' + AckNo + '\AckDt: ' + AckNo + '\Irn: ' + IRN);
                        Clear(EInvoiceEntry2);
                        if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.")then begin
                            EInvoiceEntry2."ACK No.":=AckNo;
                            EInvoiceEntry2."ACK Date":=AckDate;
                            EInvoiceEntry2.IsB2CEinvoice:=true;
                            EInvoiceEntry2."QR Code URL":=QrCodeUrl;
                            Clear(WebClient);
                            Clear(InStr);
                            WebClient.Get(QrCodeUrl, Response);
                            Response.Content.ReadAs(InStr);
                            EInvoiceEntry2."QR Code URL Image".CreateOutStream(QrOutStrm);
                            CopyStream(QrOutStrm, InStr);
                            EInvoiceEntry2.Modify;
                        end;
                    end
                    else
                    begin
                        Message(VarEinvoiceResult);
                    end;
                end;
            end;
        end;
    end;
    procedure CancelEInvoiceFromBC(RecDocumentNo: Code[30])
    begin
        if Confirm('Do you want to cancel E-Invoice')then begin
            VarEinvoiceResult:=CancelEInvoiceForGSP(RecDocumentNo);
            if StrPos(VarEinvoiceResult, 'CancelDate') > 0 then begin
                EInvoiceEntry_Rec.Reset;
                // EInvoiceEntry_Rec.SetRange("Entry Type", GetEinvoiceEntries."Entry Type");
                // EInvoiceEntry_Rec.SetRange("Document Type", GetEinvoiceEntries."Document Type");
                EInvoiceEntry_Rec.SetRange("Document No.", RecDocumentNo);
                if EInvoiceEntry_Rec.FindFirst then begin
                    JsonMgmt.InitializeObject(VarEinvoiceResult);
                    JsonMgmt.GetStringPropertyValueByName('AckNo', AckNo);
                    JsonMgmt.GetStringPropertyValueByName('AckDt', AckDate);
                    JsonMgmt.GetStringPropertyValueByName('Irn', IRN);
                    JsonMgmt.GetStringPropertyValueByName('CancelDate', CancelDate);
                    Message('Irn :' + IRN + '\n CancelDate: ' + CancelDate);
                    EInvoiceEntry_Rec."EInvCancelled IRN No.":=IRN;
                    EInvoiceEntry_Rec.EInvCancelled:=true;
                    EInvoiceEntry_Rec."EInvCancelled ACK Date":=CancelDate;
                    EInvoiceEntry_Rec.Modify;
                end;
            end
            else
            begin
                Message(VarEinvoiceResult);
            end;
        end;
    end;
    // procedure GenerateEinvoiceByIRNNoFromBC(RecDocumentNo: Code[30])
    // var
    //     TransferShipmentHeader: Record "Transfer Shipment Header";
    //     EwbDate: Date;
    //     EwbValidDate: Date;
    //     TextDate: Text;
    // begin
    //     if Confirm('Do you want to generate E-way Bill by IRN No') then begin
    //         GetEinvoiceEntries.Reset;
    //         GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
    //         if GetEinvoiceEntries.FindFirst then begin
    //             GSTRegRec.Reset;
    //             GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
    //             VarEinvoiceResult := GenerateEwayBillByIRNNoForTaxPayerFromGSPBC(RecDocumentNo);
    //             Message(VarEinvoiceResult);
    //             if StrPos(VarEinvoiceResult, 'EwbNo') > 0 then begin
    //                 JsonMgmt.InitializeObject(VarEinvoiceResult);
    //                 JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
    //                 JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
    //                 JsonMgmt.GetStringPropertyValueByName('EwbNo', EwayBillNo);
    //                 JsonMgmt.GetStringPropertyValueByName('EwbDt', EwayBillDate);
    //                 JsonMgmt.GetStringPropertyValueByName('EwbValidTill', EwayBillUpto);
    //                 JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
    //                 JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
    //                 Message('E-Way Bill No :' + EwayBillNo + '\E-Way Bill Date : ' + EwayBillDate + '\E-Way Bill Valid upto :: ' + EwayBillUpto);
    //                 Clear(EInvoiceEntry2);
    //                 if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.") then begin
    //                     EInvoiceEntry2."Eway Bill No." := EwayBillNo;
    //                     EInvoiceEntry2."Eway Bill Date" := EwayBillDate;
    //                     EInvoiceEntry2."Eway Bill Valid Upto" := EwayBillUpto;
    //                     Clear(WebClient);
    //                     Clear(InStr);
    //                     WebClient.Get(EwayQrCodeUrl, Response);
    //                     Response.Content.ReadAs(InStr);
    //                     EInvoiceEntry2."EwayBillQrCode Url" := EwayQrCodeUrl;
    //                     EInvoiceEntry2."EwayBill QrCode Image".CreateOutStream(QrOutStrm);
    //                     CopyStream(QrOutStrm, InStr);
    //                     Clear(WebClient);
    //                     Clear(InStr);
    //                     WebClient.Get(EwayBarCodeUrl, Response);
    //                     Response.Content.ReadAs(InStr);
    //                     EInvoiceEntry2."EwayBillBarCode Url" := EwayBarCodeUrl;
    //                     EInvoiceEntry2."EwayBill BarCode Image".CreateOutStream(QrOutStrm);
    //                     CopyStream(QrOutStrm, InStr);
    //                     EInvoiceEntry2."Eway Bill Cancelled" := false;
    //                     EInvoiceEntry2.Modify;
    //                 end;
    //             end else begin
    //                 Message(VarEinvoiceResult);
    //             end;
    //         end;
    //     end;
    // end;
    procedure GenerateEinvoiceByIRNNoFromBC(RecDocumentNo: Code[30])
    var
        TSH: Record "Transfer Shipment Header";
        EwbDate: Date;
        EwbValidDate: Date;
        TextDate: Text;
        SIH: Record "Sales Invoice Header";
    begin
        if Confirm('Do you want to generate E-way Bill by IRN No')then begin
            GetEinvoiceEntries.Reset;
            GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
            if GetEinvoiceEntries.FindFirst then begin
                GSTRegRec.Reset;
                GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
                VarEinvoiceResult:=GenerateEwayBillByIRNNoForTaxPayerFromGSPBC(RecDocumentNo);
                Message(VarEinvoiceResult);
                if StrPos(VarEinvoiceResult, 'EwbNo') > 0 then begin
                    JsonMgmt.InitializeObject(VarEinvoiceResult);
                    JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwbNo', EwayBillNo);
                    JsonMgmt.GetStringPropertyValueByName('EwbDt', EwayBillDate);
                    JsonMgmt.GetStringPropertyValueByName('EwbValidTill', EwayBillUpto);
                    JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                    Message('E-Way Bill No :' + EwayBillNo + '\E-Way Bill Date : ' + EwayBillDate + '\E-Way Bill Valid upto :: ' + EwayBillUpto);
                    Clear(EInvoiceEntry2);
                    if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.")then begin
                        EInvoiceEntry2."Eway Bill No.":=EwayBillNo;
                        EInvoiceEntry2."Eway Bill Date":=EwayBillDate;
                        EInvoiceEntry2."Eway Bill Valid Upto":=EwayBillUpto;
                        Clear(WebClient);
                        Clear(InStr);
                        WebClient.Get(EwayQrCodeUrl, Response);
                        Response.Content.ReadAs(InStr);
                        EInvoiceEntry2."EwayBillQrCode Url":=EwayQrCodeUrl;
                        EInvoiceEntry2."EwayBill QrCode Image".CreateOutStream(QrOutStrm);
                        CopyStream(QrOutStrm, InStr);
                        Clear(WebClient);
                        Clear(InStr);
                        WebClient.Get(EwayBarCodeUrl, Response);
                        Response.Content.ReadAs(InStr);
                        EInvoiceEntry2."EwayBillBarCode Url":=EwayBarCodeUrl;
                        EInvoiceEntry2."EwayBill BarCode Image".CreateOutStream(QrOutStrm);
                        CopyStream(QrOutStrm, InStr);
                        EInvoiceEntry2."Eway Bill Cancelled":=false;
                        EInvoiceEntry2."Eway Bill No.":=EwayBillNo;
                        EInvoiceEntry2."Eway Bill Date":=EwayBillDate;
                        EInvoiceEntry2."Eway Bill Valid Upto":=EwayBillUpto;
                        EInvoiceEntry2.Modify;
                        Clear(SIH);
                        if SIH.Get(RecDocumentNo)then begin
                            SIH."E-Way Bill No.":=EInvoiceEntry2."Eway Bill No.";
                            SIH.Modify();
                        end;
                        Clear(TSH);
                        if TSH.Get(RecDocumentNo)then begin
                            TSH."E-Way Bill No.":=EInvoiceEntry2."Eway Bill No.";
                            TSH.Modify();
                        end;
                    end;
                end
                else
                begin
                    Message(VarEinvoiceResult);
                end;
            end;
        end;
    end;
    procedure CancelEwayBillFromBC(RecDocumentNo: Code[30])
    begin
        if Confirm('Do you want to cancel E-way Bill')then begin
            VarEinvoiceResult:=CancelEwayBillGSP(RecDocumentNo);
            //      MESSAGE(VarEinvoiceResult);
            if StrPos(VarEinvoiceResult, 'cancelDate') > 0 then begin
                EInvoiceEntry_Rec.Reset;
                // EInvoiceEntry_Rec.SetRange("Entry Type", GetEinvoiceEntries."Entry Type");
                // EInvoiceEntry_Rec.SetRange("Document Type", GetEinvoiceEntries."Document Type");
                EInvoiceEntry_Rec.SetRange("Document No.", RecDocumentNo);
                if EInvoiceEntry_Rec.FindFirst then begin
                    JsonMgmt.InitializeObject(VarEinvoiceResult);
                    JsonMgmt.GetStringPropertyValueByName('ewayBillNo', EwayBillNo);
                    JsonMgmt.GetStringPropertyValueByName('cancelDate', CancelDate);
                    Message('E-way Bill No :' + EwayBillNo + '\n Cancel Date : ' + CancelDate);
                    EInvoiceEntry_Rec."Eway Bill Cancelled":=true;
                    EInvoiceEntry_Rec."Eway Bill Cancel Date":=cancelDate;
                    EInvoiceEntry_Rec.Modify;
                end;
            end
            else
            begin
                Message(VarEinvoiceResult);
            end;
        end;
    end;
    procedure CalculateDistanceFromBC(InGSTINNo: Text; FromPincode: Text; ToPincode: Text): Text var
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
    begin
        requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/GetDistanceBetweenPincodeForPostman?FromPincode=' + FromPincode + '&ToPincode=' + ToPincode;
        httpClient.Get(requestUri, httpResponseMessage);
        httpResponseMessage.Content().ReadAs(Data);
        httpStatusCode:=httpResponseMessage.HttpStatusCode();
        exit(Data);
    end;
    procedure GenerateEwaybillFromBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text)
    var
        EwbDateCal: Date;
        TSH: Record "Transfer Shipment Header";
    begin
        if Confirm('Do you want to generate E-way bill')then begin
            GetEinvoiceEntries.Reset;
            GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
            GetEinvoiceEntries.SetFilter("Entry Type", RecEntryType);
            GetEinvoiceEntries.SetFilter("Document Type", RecDocumentType);
            // GetEinvoiceEntries.SetFilter(NavDocNo, RecNavDocNo);
            if GetEinvoiceEntries.FindFirst then begin
                GSTRegRec.Reset;
                GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
                VarEinvoiceResult:=GenerateEwayBillBC(RecDocumentNo, RecDocumentType, RecEntryType);
                MESSAGE(VarEinvoiceResult);
                if StrPos(VarEinvoiceResult, 'EwbNo') > 0 then begin
                    JsonMgmt.InitializeObject(VarEinvoiceResult);
                    JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwbNo', EwayBillNo);
                    JsonMgmt.GetStringPropertyValueByName('EwbDt', EwayBillDate);
                    JsonMgmt.GetStringPropertyValueByName('EwbValidTill', EwayBillUpto);
                    JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                    Message('E-Way Bill No :' + EwayBillNo + '\E-Way Bill Date : ' + EwayBillDate + '\E-Way Bill Valid upto :: ' + EwayBillUpto);
                    Clear(EInvoiceEntry2);
                    if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.")then begin
                        EInvoiceEntry2."Eway Bill No.":=EwayBillNo;
                        EInvoiceEntry2."Eway Bill Date":=EwayBillDate;
                        EInvoiceEntry2."Eway Bill Valid Upto":=EwayBillUpto;
                        Clear(WebClient);
                        Clear(InStr);
                        WebClient.Get(EwayQrCodeUrl, Response);
                        Response.Content.ReadAs(InStr);
                        EInvoiceEntry2."EwayBillQrCode Url":=EwayQrCodeUrl;
                        EInvoiceEntry2."EwayBill QrCode Image".CreateOutStream(QrOutStrm);
                        CopyStream(QrOutStrm, InStr);
                        Clear(WebClient);
                        Clear(InStr);
                        WebClient.Get(EwayBarCodeUrl, Response);
                        Response.Content.ReadAs(InStr);
                        EInvoiceEntry2."EwayBillBarCode Url":=EwayBarCodeUrl;
                        EInvoiceEntry2."EwayBill BarCode Image".CreateOutStream(QrOutStrm);
                        CopyStream(QrOutStrm, InStr);
                        EInvoiceEntry2.Modify;
                    end;
                end;
            end;
        end;
    end;
    procedure EvaluateDate(CalcDate: Text): Date var
        Month: Text;
        MyDate: Date;
    begin
        if not CalcDate.Contains('1900')then begin
            CalcDate:=CalcDate.Substring(1, 11);
            if CalcDate.Substring(4, 3) = 'Jan' then Month:='01'
            else if CalcDate.Substring(4, 3) = 'Feb' then Month:='02'
                else if CalcDate.Substring(4, 3) = 'Mar' then Month:='03'
                    else if CalcDate.Substring(4, 3) = 'Apr' then Month:='04'
                        else if CalcDate.Substring(4, 3) = 'May' then Month:='05'
                            else if CalcDate.Substring(4, 3) = 'Jun' then Month:='06'
                                else if CalcDate.Substring(4, 3) = 'Jul' then Month:='07'
                                    else if CalcDate.Substring(4, 3) = 'Aug' then Month:='08'
                                        else if CalcDate.Substring(4, 3) = 'Sep' then Month:='09'
                                            else if CalcDate.Substring(4, 3) = 'Oct' then Month:='10'
                                                else if CalcDate.Substring(4, 3) = 'Nov' then Month:='11'
                                                    else if CalcDate.Substring(4, 3) = 'Dec' then Month:='12';
            Evaluate(MyDate, CalcDate.Substring(8, 4) + '-' + Month + '-' + CalcDate.Substring(1, 2));
        end
        else
            MyDate:=0D;
        exit(MyDate);
    end;
    procedure GenerateEwaybillForJobWorkFromBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text; RecNavDocNo: Code[20])
    begin
        if Confirm('Do you want to generate E-way Bill')then begin
            GetEinvoiceEntries.Reset;
            GetEinvoiceEntries.SetFilter("Document No.", RecDocumentNo);
            GetEinvoiceEntries.SetFilter("Entry Type", RecEntryType);
            GetEinvoiceEntries.SetFilter("Document Type", RecDocumentType);
            if GetEinvoiceEntries.FindFirst then begin
                GSTRegRec.Reset;
                GSTRegRec.Get(GetEinvoiceEntries."Location GST Reg No");
                VarEinvoiceResult:=GenerateEwayBillBC(RecDocumentNo, RecDocumentType, RecEntryType);
                if GSTRegRec.IsEnableJsonLog then Message(VarEinvoiceResult);
                if StrPos(VarEinvoiceResult, 'EwbNo') > 0 then begin
                    JsonMgmt.InitializeObject(VarEinvoiceResult);
                    JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwbNo', EwayBillNo);
                    JsonMgmt.GetStringPropertyValueByName('EwbDt', EwayBillDate);
                    JsonMgmt.GetStringPropertyValueByName('EwbValidTill', EwayBillUpto);
                    JsonMgmt.GetStringPropertyValueByName('EwayQrCodeUrl', EwayQrCodeUrl);
                    JsonMgmt.GetStringPropertyValueByName('EwayBarCodeUrl', EwayBarCodeUrl);
                    Message('E-Way Bill No :' + EwayBillNo + '\E-Way Bill Date : ' + EwayBillDate + '\E-Way Bill Valid upto :: ' + EwayBillUpto);
                    Clear(EInvoiceEntry2);
                    if EInvoiceEntry2.Get(GetEinvoiceEntries."Entry Type", GetEinvoiceEntries."Document Type", GetEinvoiceEntries."Document No.")then begin
                        EInvoiceEntry2."Eway Bill No.":=EwayBillNo;
                        EInvoiceEntry2."Eway Bill Date":=EwayBillDate;
                        EInvoiceEntry2."Eway Bill Valid Upto":=EwayBillUpto;
                        Clear(WebClient);
                        Clear(InStr);
                        WebClient.Get(EwayQrCodeUrl, Response);
                        Response.Content.ReadAs(InStr);
                        EInvoiceEntry2."EwayBillQrCode Url":=EwayQrCodeUrl;
                        EInvoiceEntry2."EwayBill QrCode Image".CreateOutStream(QrOutStrm);
                        CopyStream(QrOutStrm, InStr);
                        Clear(WebClient);
                        Clear(InStr);
                        WebClient.Get(EwayBarCodeUrl, Response);
                        Response.Content.ReadAs(InStr);
                        EInvoiceEntry2."EwayBillBarCode Url":=EwayBarCodeUrl;
                        EInvoiceEntry2."EwayBill BarCode Image".CreateOutStream(QrOutStrm);
                        CopyStream(QrOutStrm, InStr);
                        EInvoiceEntry2.Modify;
                    end;
                end
                else
                    Message(VarEinvoiceResult);
            end;
        end;
    end;
    local procedure ConvertDate(InDate: Date)OutDate: Text var
        VarMnth: Integer;
        VarYr: Integer;
        VarDt: Integer;
        MnthName: Text;
    begin
        if InDate > 0D then begin
            VarDt:=Date2dmy(InDate, 1);
            VarMnth:=Date2dmy(InDate, 2);
            VarYr:=Date2dmy(InDate, 3);
            if VarMnth = 1 then MnthName:='Jan'
            else if VarMnth = 2 then MnthName:='Feb'
                else if VarMnth = 3 then MnthName:='Mar'
                    else if VarMnth = 4 then MnthName:='Apr'
                        else if VarMnth = 5 then MnthName:='May'
                            else if VarMnth = 6 then MnthName:='Jun'
                                else if VarMnth = 7 then MnthName:='Jul'
                                    else if VarMnth = 8 then MnthName:='Aug'
                                        else if VarMnth = 9 then MnthName:='Sep'
                                            else if VarMnth = 10 then MnthName:='Oct'
                                                else if VarMnth = 11 then MnthName:='Nov'
                                                    else if VarMnth = 12 then MnthName:='Dec'
                                                        else
                                                            ;
            OutDate:=Format(VarDt) + '-' + Format(MnthName) + '-' + Format(VarYr);
        end
        else
        begin
            OutDate:='01-01-2000';
        end;
        exit(OutDate);
    end;
    local procedure GenerateEInvoiceForTaxPayerGSPBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text): Text var
        JsonRequest: Text;
        JRequest: Text;
        TypeHelper: Codeunit "Type Helper";
        Jobject: JsonObject;
        GSTRegNo: Record "GST Registration Nos.";
        JsonString: TextBuilder;
        EinvoiceHeader: Record "EInvoice Header";
        EinvoiceLine: Record "EInvoice Line";
        j: Integer;
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
        State: Record State;
        HttpWebRequestMessage: HttpRequestMessage;
        HttpWebContent: HttpContent;
        HttpWebHeadersContent: HttpHeaders;
    begin
        EinvoiceHeader.Reset;
        EinvoiceHeader.SetFilter("Document No.", RecDocumentNo);
        EinvoiceHeader.SetFilter("Entry Type", RecEntryType);
        EinvoiceHeader.SetFilter("Document Type", RecDocumentType);
        if EinvoiceHeader.FindFirst then begin
            if GSTRegNo.Get(EinvoiceHeader."Location GST Reg No")then;
            SessionId:=CreateGuid();
            JsonString.Append('{');
            JsonString.Append('"einvheader":');
            JsonString.Append('{');
            JsonString.Append('"sessionid":"' + SessionId.Replace('{', '').Replace('}', '').Replace('-', '') + '",');
            JsonString.Append('"gsp":"2",');
            JsonString.Append('"gstinno":"' + GSTRegNo.Code + '",');
            JsonString.Append('"userid":"' + GSTRegNo."PP E-Inv User Name" + '",');
            JsonString.Append('"userpwd":"' + GSTRegRec."PP E-Inv User Password" + '",');
            JsonString.Append('"clientid":"' + GSTRegNo."PP E-Inv Client ID" + '",');
            JsonString.Append('"clientsceret":"' + GSTRegNo."PP E-Inv Client Secret" + '"');
            JsonString.Append('},');
            JsonString.Append('"transaction_details":');
            JsonString.Append('{');
            if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Registered then JsonString.Append('"category_of_transaction":"B2B",')
            else if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Export then begin
                    if EinvoiceHeader."Total GST Amount" > 0 then JsonString.Append('"category_of_transaction":"EXPWP",')
                    else
                        JsonString.Append('"category_of_transaction":"EXPWOP",');
                end
                else if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::"Deemed Export" then JsonString.Append('"category_of_transaction":"DEXP",')
                    else if(EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::"SEZ Unit") Or (EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::SEZ)then begin
                            if EinvoiceHeader."Total GST Amount" > 0 then JsonString.Append('"category_of_transaction":"SEZWP",')
                            else
                                JsonString.Append('"category_of_transaction":"SEZWOP",');
                        end
                        else if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Unregistered then JsonString.Append('"category_of_transaction":"B2C",');
            if EinvoiceHeader."Reverse Charge" = true then JsonString.Append('"charge_type":"Y",')
            else
                JsonString.Append('"charge_type":"N",');
            JsonString.Append('"transaction_type":"REG",'); // need to check on portal
            if EinvoiceHeader."IGST On Intra" = true then JsonString.Append('"igst_on_intra":"Y",')
            else
                JsonString.Append('"igst_on_intra":"N",');
            if EinvoiceHeader."e-Commerce Operator" = true then begin
                JsonString.Append('"ecommerce_transaction":"Y",');
                JsonString.Append('"ecommerce_gstin":"' + EInvoiceHeader."Buyer GST Registration No." + '"');
            end
            else
            begin
                JsonString.Append('"ecommerce_transaction":"N",');
                JsonString.Append('"ecommerce_gstin":""');
            end;
            JsonString.Append('},');
            JsonString.Append('"document_details":');
            JsonString.Append('{');
            if EInvoiceHeader."Document Type" = EinvoiceHeader."Document Type"::Invoice then JsonString.Append('"document_type":"INV",')
            else if EInvoiceHeader."Document Type" = EinvoiceHeader."Document Type"::"Credit Note" then JsonString.Append('"document_type":"CRN",')
                else if EInvoiceHeader."Document Type" = EinvoiceHeader."Document Type"::"Debit Note" then JsonString.Append('"document_type":"DBN",')
                    else
                        JsonString.Append('"document_type":"INV",');
            JsonString.Append('"document_number":"' + EinvoiceHeader."Document No." + '",');
            JsonString.Append('"document_date":"' + ConvertDate(EinvoiceHeader."Posting Date") + '"');
            JsonString.Append('},');
            JsonString.Append('"seller_details":');
            JsonString.Append('{');
            JsonString.Append('"gstin":"' + EinvoiceHeader."Seller GST Registration No." + '",');
            JsonString.Append('"legel_name":"' + EinvoiceHeader."Seller Legel Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"trade_name":"' + EinvoiceHeader."Seller Trade Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address1":"' + EinvoiceHeader."Seller Address 1".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address2":"' + EinvoiceHeader."Seller Address 2".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"location":"' + EinvoiceHeader."Seller City".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"pincode":"' + EinvoiceHeader."Seller Pin Code" + '",');
            if State.Get(EinvoiceHeader."Seller State")then;
            JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '",');
            JsonString.Append('"phone_number":"",');
            JsonString.Append('"email":""');
            JsonString.Append('},');
            JsonString.Append('"buyer_details":');
            JsonString.Append('{');
            JsonString.Append('"gstin":"' + EinvoiceHeader."Buyer GST Registration No." + '",');
            JsonString.Append('"legel_name":"' + EinvoiceHeader."Buyer Legel Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"trade_name":"' + EinvoiceHeader."Buyer Trade Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address1":"' + EinvoiceHeader."Buyer Address 1".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address2":"' + EinvoiceHeader."Buyer Address 2".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"location":"' + EinvoiceHeader."Buyer City".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"pincode":"' + EinvoiceHeader."Buyer Pin Code" + '",');
            Clear(State);
            if State.Get(EinvoiceHeader."Buyer State")then;
            JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '",');
            JsonString.Append('"phone_number":"",');
            JsonString.Append('"email":""');
            JsonString.Append('},');
            if(EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Bill From-Dispatch From") OR (EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Combination of 2 and 3")then begin
                JsonString.Append('"dispatch_details":');
                JsonString.Append('{');
                JsonString.Append('"trade_name":"' + EinvoiceHeader."Dispatch Name".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address1":"' + EinvoiceHeader."Dispatch Address 1".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address2":"' + EinvoiceHeader."Dispatch Address 2".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"location":"' + EinvoiceHeader."Dispatch City".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"pincode":"' + EinvoiceHeader."Dispatch Pin Code" + '",');
                Clear(State);
                if State.Get(EinvoiceHeader."Dispatch State")then;
                JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '"');
                JsonString.Append('},');
            end;
            if(EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Bill To-Ship To") OR (EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Combination of 2 and 3")then begin
                JsonString.Append('"ship_details":');
                JsonString.Append('{');
                JsonString.Append('"gstin":"' + EinvoiceHeader."Ship GST Registration No." + '",');
                JsonString.Append('"legel_name":"' + EinvoiceHeader."Ship Legel Name".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"trade_name":"' + EinvoiceHeader."Ship Trade Name".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address1":"' + EinvoiceHeader."Ship Address 1".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address2":"' + EinvoiceHeader."Ship Address 2".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"location":"' + EinvoiceHeader."Ship City".Replace('\', '\\') + '",');
                JsonString.Append('"pincode":"' + EinvoiceHeader."Ship Pin Code" + '",');
                Clear(State);
                if State.Get(EinvoiceHeader."Ship State")then;
                JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '",');
                JsonString.Append('"phone_number":"",');
                JsonString.Append('"email":""');
                JsonString.Append('},');
            end;
            if(EinvoiceHeader."Buyer State" <> 'IN') and (EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Export)then begin
                JsonString.Append('"export_details":');
                JsonString.Append('{');
                JsonString.Append('"ship_bill_number":"' + EinvoiceHeader."Bill of Entry No." + '",');
                JsonString.Append('"ship_bill_date":"' + ConvertDate(EinvoiceHeader."Bill of Entry Date") + '",');
                JsonString.Append('"foreign_currency":"' + EinvoiceHeader."Currency Code" + '",');
                JsonString.Append('"port_code":"' + EinvoiceHeader."Shipment Port Code" + '",');
                if EinvoiceHeader."Supplier Refund Option" = true then JsonString.Append('"supplier_refund_option":"Y",')
                else
                    JsonString.Append('"supplier_refund_option":"N",');
                JsonString.Append('"country_code":"' + EinvoiceHeader."Buyer Country" + '"');
                JsonString.Append('},');
            end;
            j:=0;
            JsonString.Append('"item_list":');
            JsonString.Append('[');
            EinvoiceLine.Reset();
            EinvoiceLine.SetRange("Document No.", EinvoiceHeader."Document No.");
            EinvoiceLine.SetRange("Entry Type", EinvoiceHeader."Entry Type");
            EinvoiceLine.SetRange("Document Type", EinvoiceHeader."Document Type");
            if EinvoiceLine.FindFirst()then repeat if j = 0 then JsonString.Append('{')
                    else
                        JsonString.Append(',{');
                    if EinvoiceLine."IsService" = true then JsonString.Append('"IsService":"Y",')
                    else
                        JsonString.Append('"IsService":"N",');
                    JsonString.Append('"product_name":"' + EinvoiceLine."Description".Replace('\', '\\').Replace('"', '\"') + '",');
                    JsonString.Append('"product_description":"' + EinvoiceLine."Description 2".Replace('\', '\\').Replace('"', '\"') + '",');
                    JsonString.Append('"hsn_code":"' + EinvoiceLine."HSN Code" + '",');
                    JsonString.Append('"bar_code":"' + EinvoiceLine."Bar Code" + '",');
                    JsonString.Append('"quantity":' + Format(EinvoiceLine."Quantity").Replace(',', '') + ',');
                    JsonString.Append('"free_quantity":' + Format(EinvoiceLine."Free Quantity").Replace(',', '') + ',');
                    JsonString.Append('"unit":"' + EinvoiceLine."Unit of Measure Code" + '",');
                    JsonString.Append('"unit_price":' + Format(EinvoiceLine."Unit Price").Replace(',', '') + ',');
                    JsonString.Append('"total_amount":' + Format(EinvoiceLine."Amount").Replace(',', '') + ',');
                    JsonString.Append('"discount":' + Format(EinvoiceLine."Discount Amount").Replace(',', '') + ',');
                    JsonString.Append('"gst_rate":' + Format(EinvoiceLine.GST).Replace(',', '') + ',');
                    JsonString.Append('"cgst_amt":' + Format(EinvoiceLine."CGST Amount").Replace(',', '') + ',');
                    JsonString.Append('"sgst_amt":' + Format(EinvoiceLine."SGST Amount").Replace(',', '') + ',');
                    JsonString.Append('"igst_amt":' + Format(EinvoiceLine."IGST Amount").Replace(',', '') + ',');
                    JsonString.Append('"cess_rate":' + Format(EinvoiceLine."Cess Rate").Replace(',', '') + ',');
                    JsonString.Append('"cess_amt":' + Format(EinvoiceLine."Cess Amount").Replace(',', '') + ',');
                    JsonString.Append('"cess_nonadvol_value":' + Format(EinvoiceLine."Cess Non Advol Val").Replace(',', '') + ',');
                    JsonString.Append('"state_cess_rate":' + Format(EinvoiceLine."State Cess Rate").Replace(',', '') + ',');
                    JsonString.Append('"state_cess_amt":' + Format(EinvoiceLine."State Cess Amount").Replace(',', '') + ',');
                    JsonString.Append('"state_cess_nonadvol_value":' + Format(EinvoiceLine."State Cess Non Advol Val").Replace(',', '') + ',');
                    JsonString.Append('"other_charge":' + Format(EinvoiceLine."Other Charge Amount").Replace(',', '') + ',');
                    JsonString.Append('"total_item_value":' + Format(EinvoiceLine."Amount to Customer").Replace(',', '') + ',');
                    JsonString.Append('"order_line_ref":"' + EinvoiceLine."Order Line Reference" + '",');
                    JsonString.Append('"orgin_country":"' + EinvoiceLine."Orgin Country" + '",');
                    JsonString.Append('"production_sl_no":""');
                    //                        "batch_details": [{
                    //    "batch_name": "",
                    //    "expiry_date": "",
                    //    "warrenty_date": ""
                    //}]
                    JsonString.Append('}');
                    j:=j + 1;
                until EinvoiceLine.Next() = 0;
            JsonString.Append('],');
            JsonString.Append('"ValDtls":');
            JsonString.Append('{');
            JsonString.Append('"total_assessable_value":' + Format(EinvoiceHeader."GST Base Amount").Replace(',', '') + ',');
            JsonString.Append('"total_cgst_value":' + Format(EinvoiceHeader."CGST Amount").Replace(',', '') + ',');
            JsonString.Append('"total_sgst_value":' + Format(EinvoiceHeader."SGST Amount").Replace(',', '') + ',');
            JsonString.Append('"total_igst_value":' + Format(EinvoiceHeader."IGST Amount").Replace(',', '') + ',');
            JsonString.Append('"total_cess_value":' + Format(EinvoiceHeader."Cess Amount").Replace(',', '') + ',');
            JsonString.Append('"total_cess_nonadvol_value":' + Format(EinvoiceHeader."Cess Non Advol Value").Replace(',', '') + ',');
            JsonString.Append('"total_cess_value_of_state":' + Format(EinvoiceHeader."State Cess Value").Replace(',', '') + ',');
            JsonString.Append('"total_discount_value":' + Format(EinvoiceHeader."Total Discount Amount").Replace(',', '') + ',');
            JsonString.Append('"other_charge":' + Format(EinvoiceHeader."Other Charge").Replace(',', '') + ',');
            JsonString.Append('"total_invoice_value":' + Format(EinvoiceHeader."Nett Amount").Replace(',', '') + ',');
            JsonString.Append('"roundoff_amt":' + Format(EinvoiceHeader."Round Off Amount").Replace(',', '') + ',');
            JsonString.Append('"total_invoice_value_fcnr":' + Format(EinvoiceHeader."Total Value In FCNR").Replace(',', ''));
            JsonString.Append('}');
            if EinvoiceHeader."Is Eway Bill Generate" = true then begin
                JsonString.Append(',"ewb_details":');
                JsonString.Append('{');
                JsonString.Append('"transporter_id":"' + EinvoiceHeader."Transporter Id" + '",');
                if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Road then JsonString.Append('"trans_mode":"0",')
                else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Rail then JsonString.Append('"trans_mode":"1",')
                    else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Air then JsonString.Append('"trans_mode":"2",')
                        else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Ship then JsonString.Append('"trans_mode":"3",');
                JsonString.Append('"distance":' + Format(EinvoiceHeader."Distance") + ',');
                JsonString.Append('"transporter_name":"' + EinvoiceHeader."Transporter Name".Replace('\', '\\') + '",');
                JsonString.Append('"transporter_doc_no":"' + EinvoiceHeader."Trans Doc No" + '",');
                JsonString.Append('"transporter_doc_date":"' + ConvertDate(EinvoiceHeader."Trans Doc Date") + '",');
                JsonString.Append('"vehicle_no":"' + EinvoiceHeader."Vehicle No" + '",');
                if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::Regular then JsonString.Append('"vehicle_type":"0"')
                else if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::Regular then JsonString.Append('"vehicle_type":"1"');
                JsonString.Append('}');
            end;
            JsonString.Append('}');
            if GSTRegRec.IsEnableJsonLog then Message(JsonString.ToText());
            requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/AEEINVGenFromJsonBC';
            HttpWebRequestMessage.SetRequestUri(requestUri);
            HttpWebRequestMessage.Method:='POST';
            HttpWebContent.GetHeaders(HttpWebHeadersContent);
            JsonRequest:='SampleJson=' + JsonString.ToText().Replace('&', '%26amp;');
            // Jobject.Add('SampleJson', TypeHelper.UrlEncode(JsonRequest));
            // Jobject.WriteTo(JRequest);
            HttpWebContent.WriteFrom(JsonRequest);
            HttpWebContent.ReadAs(JsonRequest);
            HttpWebHeadersContent.Clear();
            HttpWebHeadersContent.Add('charset', 'UTF-8');
            HttpWebHeadersContent.Remove('Content-Type');
            HttpWebHeadersContent.Add('Content-Type', 'application/x-www-form-urlencoded');
            HttpWebRequestMessage.Content(HttpWebContent);
            httpClient.Send(HttpWebRequestMessage, httpResponseMessage);
            httpResponseMessage.Content().ReadAs(Data);
            httpStatusCode:=httpResponseMessage.HttpStatusCode();
        end;
        exit(Data);
    end;
    local procedure GenerateEInvoiceForTaxPayerForB2CGSPBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text): Text var
        JsonRequest: Text;
        HttpWebRequestMessage: HttpRequestMessage;
        HttpWebContent: HttpContent;
        HttpWebHeadersContent: HttpHeaders;
        GSTRegNo: Record "GST Registration Nos.";
        JsonString: TextBuilder;
        EinvoiceHeader: Record "EInvoice Header";
        EinvoiceLine: Record "EInvoice Line";
        j: Integer;
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
        State: Record State;
    begin
        EinvoiceHeader.Reset;
        EinvoiceHeader.SetFilter("Document No.", RecDocumentNo);
        EinvoiceHeader.SetFilter("Entry Type", RecEntryType);
        EinvoiceHeader.SetFilter("Document Type", RecDocumentType);
        if EinvoiceHeader.FindFirst then begin
            if GSTRegNo.Get(EinvoiceHeader."Location GST Reg No")then;
            SessionId:=CreateGuid();
            JsonString.Append('{');
            JsonString.Append('"einvheader":');
            JsonString.Append('{');
            JsonString.Append('"sessionid":"' + SessionId.Replace('{', '').Replace('}', '').Replace('-', '') + '",');
            JsonString.Append('"gsp":"2",');
            JsonString.Append('"gstinno":"' + GSTRegNo.Code + '",');
            JsonString.Append('"userid":"' + GSTRegNo."PP E-Inv User Name" + '",');
            JsonString.Append('"userpwd":"' + GSTRegRec."PP E-Inv User Password" + '",');
            JsonString.Append('"clientid":"' + GSTRegNo."PP E-Inv Client ID" + '",');
            JsonString.Append('"clientsceret":"' + GSTRegNo."PP E-Inv Client Secret" + '"');
            JsonString.Append('},');
            JsonString.Append('"transaction_details":');
            JsonString.Append('{');
            if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Registered then JsonString.Append('"category_of_transaction":"B2B",')
            else if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Export then begin
                    if EinvoiceHeader."Total GST Amount" > 0 then JsonString.Append('"category_of_transaction":"EXPWP",')
                    else
                        JsonString.Append('"category_of_transaction":"EXPWOP",');
                end
                else if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::"Deemed Export" then JsonString.Append('"category_of_transaction":"DEXP",')
                    else if(EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::"SEZ Unit") Or (EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::SEZ)then begin
                            if EinvoiceHeader."Total GST Amount" > 0 then JsonString.Append('"category_of_transaction":"SEZWP",')
                            else
                                JsonString.Append('"category_of_transaction":"SEZWOP",');
                        end
                        else if EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Unregistered then JsonString.Append('"category_of_transaction":"B2C",');
            if EinvoiceHeader."Reverse Charge" = true then JsonString.Append('"charge_type":"Y",')
            else
                JsonString.Append('"charge_type":"N",');
            JsonString.Append('"transaction_type":"REG",'); // need to check on portal
            if EinvoiceHeader."IGST On Intra" = true then JsonString.Append('"igst_on_intra":"Y",')
            else
                JsonString.Append('"igst_on_intra":"N",');
            if EinvoiceHeader."e-Commerce Operator" = true then begin
                JsonString.Append('"ecommerce_transaction":"Y",');
                JsonString.Append('"ecommerce_gstin":"' + EInvoiceHeader."Buyer GST Registration No." + '"');
            end
            else
            begin
                JsonString.Append('"ecommerce_transaction":"N",');
                JsonString.Append('"ecommerce_gstin":""');
            end;
            JsonString.Append('},');
            JsonString.Append('"document_details":');
            JsonString.Append('{');
            if EInvoiceHeader."Document Type" = EinvoiceHeader."Document Type"::Invoice then JsonString.Append('"document_type":"INV",')
            else if EInvoiceHeader."Document Type" = EinvoiceHeader."Document Type"::"Credit Note" then JsonString.Append('"document_type":"CRN",')
                else if EInvoiceHeader."Document Type" = EinvoiceHeader."Document Type"::"Debit Note" then JsonString.Append('"document_type":"DBN",')
                    else
                        JsonString.Append('"document_type":"INV",');
            JsonString.Append('"document_number":"' + EinvoiceHeader."Document No." + '",');
            JsonString.Append('"document_date":"' + ConvertDate(EinvoiceHeader."Posting Date") + '"');
            JsonString.Append('},');
            JsonString.Append('"seller_details":');
            JsonString.Append('{');
            JsonString.Append('"gstin":"' + EinvoiceHeader."Seller GST Registration No." + '",');
            JsonString.Append('"legel_name":"' + EinvoiceHeader."Seller Legel Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"trade_name":"' + EinvoiceHeader."Seller Trade Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address1":"' + EinvoiceHeader."Seller Address 1".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address2":"' + EinvoiceHeader."Seller Address 2".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"location":"' + EinvoiceHeader."Seller City".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"pincode":"' + EinvoiceHeader."Seller Pin Code" + '",');
            if State.Get(EinvoiceHeader."Seller State")then;
            JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '",');
            JsonString.Append('"phone_number":"",');
            JsonString.Append('"email":""');
            JsonString.Append('},');
            JsonString.Append('"buyer_details":');
            JsonString.Append('{');
            JsonString.Append('"gstin":"' + EinvoiceHeader."Buyer GST Registration No." + '",');
            JsonString.Append('"legel_name":"' + EinvoiceHeader."Buyer Legel Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"trade_name":"' + EinvoiceHeader."Buyer Trade Name".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address1":"' + EinvoiceHeader."Buyer Address 1".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"address2":"' + EinvoiceHeader."Buyer Address 2".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"location":"' + EinvoiceHeader."Buyer City".Trim().Replace('\', '\\') + '",');
            JsonString.Append('"pincode":"' + EinvoiceHeader."Buyer Pin Code" + '",');
            Clear(State);
            if State.Get(EinvoiceHeader."Buyer State")then;
            JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '",');
            JsonString.Append('"phone_number":"",');
            JsonString.Append('"email":""');
            JsonString.Append('},');
            if(EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Bill From-Dispatch From") OR (EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Combination of 2 and 3")then begin
                JsonString.Append('"dispatch_details":');
                JsonString.Append('{');
                JsonString.Append('"trade_name":"' + EinvoiceHeader."Dispatch Name".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address1":"' + EinvoiceHeader."Dispatch Address 1".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address2":"' + EinvoiceHeader."Dispatch Address 2".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"location":"' + EinvoiceHeader."Dispatch City".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"pincode":"' + EinvoiceHeader."Dispatch Pin Code" + '",');
                Clear(State);
                if State.Get(EinvoiceHeader."Dispatch State")then;
                JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '"');
                JsonString.Append('},');
            end;
            if(EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Bill To-Ship To") OR (EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Combination of 2 and 3")then begin
                JsonString.Append('"ship_details":');
                JsonString.Append('{');
                JsonString.Append('"gstin":"' + EinvoiceHeader."Ship GST Registration No." + '",');
                JsonString.Append('"legel_name":"' + EinvoiceHeader."Ship Legel Name".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"trade_name":"' + EinvoiceHeader."Ship Trade Name".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address1":"' + EinvoiceHeader."Ship Address 1".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"address2":"' + EinvoiceHeader."Ship Address 2".Trim().Replace('\', '\\') + '",');
                JsonString.Append('"location":"' + EinvoiceHeader."Ship City".Replace('\', '\\') + '",');
                JsonString.Append('"pincode":"' + EinvoiceHeader."Ship Pin Code" + '",');
                Clear(State);
                if State.Get(EinvoiceHeader."Ship State")then;
                JsonString.Append('"state_code":"' + State."State Code (GST Reg. No.)" + '",');
                JsonString.Append('"phone_number":"",');
                JsonString.Append('"email":""');
                JsonString.Append('},');
            end;
            if(EinvoiceHeader."Buyer State" <> 'IN') and (EinvoiceHeader."GST Customer Type" = EinvoiceHeader."GST Customer Type"::Export)then begin
                JsonString.Append('"export_details":');
                JsonString.Append('{');
                JsonString.Append('"ship_bill_number":"' + EinvoiceHeader."Bill of Entry No." + '",');
                JsonString.Append('"ship_bill_date":"' + ConvertDate(EinvoiceHeader."Bill of Entry Date") + '",');
                JsonString.Append('"foreign_currency":"' + EinvoiceHeader."Currency Code" + '",');
                JsonString.Append('"port_code":"' + EinvoiceHeader."Shipment Port Code" + '",');
                if EinvoiceHeader."Supplier Refund Option" = true then JsonString.Append('"supplier_refund_option":"Y",')
                else
                    JsonString.Append('"supplier_refund_option":"N",');
                JsonString.Append('"country_code":"' + EinvoiceHeader."Buyer Country" + '"');
                JsonString.Append('},');
            end;
            j:=0;
            JsonString.Append('"item_list":');
            JsonString.Append('[');
            EinvoiceLine.Reset();
            EinvoiceLine.SetRange("Document No.", EinvoiceHeader."Document No.");
            EinvoiceLine.SetRange("Entry Type", EinvoiceHeader."Entry Type");
            EinvoiceLine.SetRange("Document Type", EinvoiceHeader."Document Type");
            if EinvoiceLine.FindFirst()then repeat if j = 0 then JsonString.Append('{')
                    else
                        JsonString.Append(',{');
                    if EinvoiceLine."IsService" = true then JsonString.Append('"IsService":"Y",')
                    else
                        JsonString.Append('"IsService":"N",');
                    JsonString.Append('"product_name":"' + EinvoiceLine."Description".Replace('\', '\\').Replace('"', '\"') + '",');
                    JsonString.Append('"product_description":"' + EinvoiceLine."Description 2".Replace('\', '\\').Replace('"', '\"') + '",');
                    JsonString.Append('"hsn_code":"' + EinvoiceLine."HSN Code" + '",');
                    JsonString.Append('"bar_code":"' + EinvoiceLine."Bar Code" + '",');
                    JsonString.Append('"quantity":' + Format(EinvoiceLine."Quantity").Replace(',', '') + ',');
                    JsonString.Append('"free_quantity":' + Format(EinvoiceLine."Free Quantity").Replace(',', '') + ',');
                    JsonString.Append('"unit":"' + EinvoiceLine."Unit of Measure Code" + '",');
                    JsonString.Append('"unit_price":' + Format(EinvoiceLine."Unit Price").Replace(',', '') + ',');
                    JsonString.Append('"total_amount":' + Format(EinvoiceLine."Amount").Replace(',', '') + ',');
                    JsonString.Append('"discount":' + Format(EinvoiceLine."Discount Amount").Replace(',', '') + ',');
                    JsonString.Append('"gst_rate":' + Format(EinvoiceLine.GST).Replace(',', '') + ',');
                    JsonString.Append('"cgst_amt":' + Format(EinvoiceLine."CGST Amount").Replace(',', '') + ',');
                    JsonString.Append('"sgst_amt":' + Format(EinvoiceLine."SGST Amount").Replace(',', '') + ',');
                    JsonString.Append('"igst_amt":' + Format(EinvoiceLine."IGST Amount").Replace(',', '') + ',');
                    JsonString.Append('"cess_rate":' + Format(EinvoiceLine."Cess Rate").Replace(',', '') + ',');
                    JsonString.Append('"cess_amt":' + Format(EinvoiceLine."Cess Amount").Replace(',', '') + ',');
                    JsonString.Append('"cess_nonadvol_value":' + Format(EinvoiceLine."Cess Non Advol Val").Replace(',', '') + ',');
                    JsonString.Append('"state_cess_rate":' + Format(EinvoiceLine."State Cess Rate").Replace(',', '') + ',');
                    JsonString.Append('"state_cess_amt":' + Format(EinvoiceLine."State Cess Amount").Replace(',', '') + ',');
                    JsonString.Append('"state_cess_nonadvol_value":' + Format(EinvoiceLine."State Cess Non Advol Val").Replace(',', '') + ',');
                    JsonString.Append('"other_charge":' + Format(EinvoiceLine."Other Charge Amount").Replace(',', '') + ',');
                    JsonString.Append('"total_item_value":' + Format(EinvoiceLine."Amount to Customer").Replace(',', '') + ',');
                    JsonString.Append('"order_line_ref":"' + EinvoiceLine."Order Line Reference" + '",');
                    JsonString.Append('"orgin_country":"' + EinvoiceLine."Orgin Country" + '",');
                    JsonString.Append('"production_sl_no":""');
                    //                        "batch_details": [{
                    //    "batch_name": "",
                    //    "expiry_date": "",
                    //    "warrenty_date": ""
                    //}]
                    JsonString.Append('}');
                    j:=j + 1;
                until EinvoiceLine.Next() = 0;
            JsonString.Append('],');
            JsonString.Append('"ValDtls":');
            JsonString.Append('{');
            JsonString.Append('"total_assessable_value":' + Format(EinvoiceHeader."GST Base Amount").Replace(',', '') + ',');
            JsonString.Append('"total_cgst_value":' + Format(EinvoiceHeader."CGST Amount").Replace(',', '') + ',');
            JsonString.Append('"total_sgst_value":' + Format(EinvoiceHeader."SGST Amount").Replace(',', '') + ',');
            JsonString.Append('"total_igst_value":' + Format(EinvoiceHeader."IGST Amount").Replace(',', '') + ',');
            JsonString.Append('"total_cess_value":' + Format(EinvoiceHeader."Cess Amount").Replace(',', '') + ',');
            JsonString.Append('"total_cess_nonadvol_value":' + Format(EinvoiceHeader."Cess Non Advol Value").Replace(',', '') + ',');
            JsonString.Append('"total_cess_value_of_state":' + Format(EinvoiceHeader."State Cess Value").Replace(',', '') + ',');
            JsonString.Append('"total_discount_value":' + Format(EinvoiceHeader."Total Discount Amount").Replace(',', '') + ',');
            JsonString.Append('"other_charge":' + Format(EinvoiceHeader."Other Charge").Replace(',', '') + ',');
            JsonString.Append('"total_invoice_value":' + Format(EinvoiceHeader."Nett Amount").Replace(',', '') + ',');
            JsonString.Append('"roundoff_amt":' + Format(EinvoiceHeader."Round Off Amount").Replace(',', '') + ',');
            JsonString.Append('"total_invoice_value_fcnr":' + Format(EinvoiceHeader."Total Value In FCNR").Replace(',', ''));
            JsonString.Append('}');
            if EinvoiceHeader."Is Eway Bill Generate" = true then begin
                JsonString.Append(',"ewb_details":');
                JsonString.Append('{');
                JsonString.Append('"transporter_id":"' + EinvoiceHeader."Transporter Id" + '",');
                if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Road then JsonString.Append('"trans_mode":"0",')
                else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Rail then JsonString.Append('"trans_mode":"1",')
                    else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Air then JsonString.Append('"trans_mode":"2",')
                        else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Ship then JsonString.Append('"trans_mode":"3",');
                JsonString.Append('"distance":' + Format(EinvoiceHeader."Distance") + ',');
                JsonString.Append('"transporter_name":"' + EinvoiceHeader."Transporter Name".Replace('\', '\\') + '",');
                JsonString.Append('"transporter_doc_no":"' + EinvoiceHeader."Trans Doc No" + '",');
                JsonString.Append('"transporter_doc_date":"' + ConvertDate(EinvoiceHeader."Trans Doc Date") + '",');
                JsonString.Append('"vehicle_no":"' + EinvoiceHeader."Vehicle No" + '",');
                if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::Regular then JsonString.Append('"vehicle_type":"0"')
                else if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::Regular then JsonString.Append('"vehicle_type":"1"');
                JsonString.Append('}');
            end;
            JsonString.Append('}');
            if GSTRegRec.IsEnableJsonLog then Message(JsonString.ToText());
            requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/GetB2CQrCodeBC';
            HttpWebRequestMessage.SetRequestUri(requestUri);
            HttpWebRequestMessage.Method:='POST';
            HttpWebContent.GetHeaders(HttpWebHeadersContent);
            JsonRequest:='SampleJson=' + JsonString.ToText().Replace('&', '%26amp;');
            // Jobject.Add('SampleJson', TypeHelper.UrlEncode(JsonRequest));
            // Jobject.WriteTo(JRequest);
            HttpWebContent.WriteFrom(JsonRequest);
            HttpWebContent.ReadAs(JsonRequest);
            HttpWebHeadersContent.Clear();
            HttpWebHeadersContent.Add('charset', 'UTF-8');
            HttpWebHeadersContent.Remove('Content-Type');
            HttpWebHeadersContent.Add('Content-Type', 'application/x-www-form-urlencoded');
            HttpWebRequestMessage.Content(HttpWebContent);
            httpClient.Send(HttpWebRequestMessage, httpResponseMessage);
            httpResponseMessage.Content().ReadAs(Data);
            httpStatusCode:=httpResponseMessage.HttpStatusCode();
        end;
        exit(Data);
    end;
    local procedure CancelEInvoiceForGSP(RecDocumentNo: Code[30]): Text var
        EinvoiceHeader: Record "EInvoice Header";
        JsonString: TextBuilder;
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
    begin
        EinvoiceHeader.Reset;
        EinvoiceHeader.SetFilter("Document No.", RecDocumentNo);
        if EinvoiceHeader.FindFirst then begin
            GSTRegRec.Reset;
            GSTRegRec.Get(EinvoiceHeader."Location GST Reg No");
            EinvoiceHeader.TestField("IRN No.");
            SessionId:=CreateGuid();
            JsonString.Append('{');
            JsonString.Append('"einvheader":');
            JsonString.Append('{');
            JsonString.Append('"sessionid":"' + SessionId.Replace('{', '').Replace('}', '') + '", ');
            JsonString.Append('"gsp":"2",');
            JsonString.Append('"gstinno":"' + GSTRegRec.Code + '",');
            JsonString.Append('"userid":"' + GSTRegRec."PP E-Inv User Name" + '",');
            JsonString.Append('"userpwd":"' + GSTRegRec."PP E-Inv User Password" + '",');
            JsonString.Append('"clientid":"' + GSTRegRec."PP E-Inv Client ID" + '",');
            JsonString.Append('"clientsceret":"' + GSTRegRec."PP E-Inv Client Secret" + '"');
            JsonString.Append('},');
            JsonString.Append('"document_details":');
            JsonString.Append('{');
            JsonString.Append('"document_number":"' + RecDocumentNo + '",');
            JsonString.Append('"Irn":"' + EinvoiceHeader."IRN No." + '",');
            JsonString.Append('"CancelReason":"1",');
            JsonString.Append('"CancelRemark":"Wrong Entry"');
            JsonString.Append('}');
            if GSTRegRec.IsEnableJsonLog then Message(JsonString.ToText());
            requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/AEEINVCancelFromJsonBC?SampleJson=' + JsonString.ToText().Replace('&', '%26amp;');
            httpClient.Get(requestUri, httpResponseMessage);
            httpResponseMessage.Content().ReadAs(Data);
            httpStatusCode:=httpResponseMessage.HttpStatusCode();
            // Message(Data);
            exit(Data);
        end;
    end;
    local procedure GenerateEwayBillByIRNNoForTaxPayerFromGSPBC(RecDocumentNo: Code[30]): Text var
        JsonRequest: Text;
        HttpWebRequestMessage: HttpRequestMessage;
        HttpWebContent: HttpContent;
        HttpWebHeadersContent: HttpHeaders;
        EinvoiceHeader: Record "EInvoice Header";
        JsonString: TextBuilder;
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
    begin
        EinvoiceHeader.Reset;
        EinvoiceHeader.SetFilter("Document No.", RecDocumentNo);
        if EinvoiceHeader.FindFirst then begin
            GSTRegRec.Reset;
            GSTRegRec.Get(EinvoiceHeader."Location GST Reg No");
            EinvoiceHeader.TestField("IRN No.");
            if EinvoiceHeader."Is Eway Bill Generate" = true then begin
                SessionId:=CreateGuid();
                JsonString.Append('{');
                JsonString.Append('"einvheader":');
                JsonString.Append('{');
                JsonString.Append('"sessionid":"' + SessionId.Replace('{', '').Replace('}', '').Replace('-', '') + '",');
                JsonString.Append('"gstinno":"' + GSTRegRec.Code + '",');
                JsonString.Append('"gsp":"2",');
                JsonString.Append('"userid":"' + GSTRegRec."PP E-Inv User Name" + '",');
                JsonString.Append('"userpwd":"' + GSTRegRec."PP E-Inv User Password" + '",');
                JsonString.Append('"clientid":"' + GSTRegRec."PP E-Inv Client ID" + '",');
                JsonString.Append('"clientsceret":"' + GSTRegRec."PP E-Inv Client Secret" + '"');
                JsonString.Append('}');
                JsonString.Append(',"ewb_details":');
                JsonString.Append('{');
                JsonString.Append('"Irn":"' + EinvoiceHeader."IRN No." + '",');
                JsonString.Append('"transporter_id":"' + EinvoiceHeader."Transporter Id" + '",');
                JsonString.Append('"transporter_name":"' + EinvoiceHeader."Transporter Name" + '",');
                if EinvoiceHeader."IsPartA" = true then begin
                    JsonString.Append('"trans_mode":"null",');
                    JsonString.Append('"distance":' + Format(EinvoiceHeader."Distance") + ',');
                    JsonString.Append('"transporter_doc_no":"null",');
                    JsonString.Append('"transporter_doc_date":"null",');
                    JsonString.Append('"vehicle_no":"null",');
                    JsonString.Append('"vehicle_type":"null"');
                end
                else
                begin
                    if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Road then JsonString.Append('"trans_mode":"0",')
                    else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Rail then JsonString.Append('"trans_mode":"1",')
                        else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Air then JsonString.Append('"trans_mode":"2",')
                            else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Ship then JsonString.Append('"trans_mode":"3",');
                    JsonString.Append('"distance":' + Format(EinvoiceHeader."Distance") + ',');
                    JsonString.Append('"transporter_doc_no":"' + EinvoiceHeader."Trans Doc No" + '",');
                    JsonString.Append('"transporter_doc_date":"' + ConvertDate(EinvoiceHeader."Trans Doc Date") + '",');
                    JsonString.Append('"vehicle_no":"' + EinvoiceHeader."Vehicle No" + '",');
                    if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::Regular then JsonString.Append('"vehicle_type":"0"')
                    else if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::"Over Dimensional Cargo" then JsonString.Append('"vehicle_type":"1"');
                end;
                JsonString.Append('}');
                JsonString.Append('}');
                if GSTRegRec.IsEnableJsonLog then Message(JsonString.ToText());
                requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/AEEINVEwayBillByIRNFromJsonBC';
                HttpWebRequestMessage.SetRequestUri(requestUri);
                HttpWebRequestMessage.Method:='POST';
                HttpWebContent.GetHeaders(HttpWebHeadersContent);
                JsonRequest:='SampleJson=' + JsonString.ToText().Replace('&', '%26amp;');
                // Jobject.Add('SampleJson', TypeHelper.UrlEncode(JsonRequest));
                // Jobject.WriteTo(JRequest);
                HttpWebContent.WriteFrom(JsonRequest);
                HttpWebContent.ReadAs(JsonRequest);
                HttpWebHeadersContent.Clear();
                HttpWebHeadersContent.Add('charset', 'UTF-8');
                HttpWebHeadersContent.Remove('Content-Type');
                HttpWebHeadersContent.Add('Content-Type', 'application/x-www-form-urlencoded');
                HttpWebRequestMessage.Content(HttpWebContent);
                httpClient.Send(HttpWebRequestMessage, httpResponseMessage);
                httpResponseMessage.Content().ReadAs(Data);
                httpStatusCode:=httpResponseMessage.HttpStatusCode();
                // Message(Data);
                exit(Data);
            end;
        end;
    end;
    local procedure CancelEwayBillGSP(RecDocumentNo: Code[30]): Text var
        EinvoiceHeader: Record "EInvoice Header";
        JsonString: TextBuilder;
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
    begin
        EinvoiceHeader.Reset;
        EinvoiceHeader.SetFilter("Document No.", RecDocumentNo);
        if EinvoiceHeader.FindFirst then begin
            GSTRegRec.Reset;
            GSTRegRec.Get(EinvoiceHeader."Location GST Reg No");
            if EinvoiceHeader."Eway Bill No." <> '' then begin
                SessionId:=CreateGuid();
                JsonString.Append('{');
                JsonString.Append('"einvheader":');
                JsonString.Append('{');
                JsonString.Append('"sessionid":"' + SessionId.Replace('{', '').Replace('}', '').Replace('-', '') + '",');
                JsonString.Append('"gsp":"2",');
                JsonString.Append('"gstinno":"' + GSTRegRec.Code + '",');
                JsonString.Append('"userid":"' + GSTRegRec."PP E-Inv User Name" + '",');
                JsonString.Append('"userpwd":"' + GSTRegRec."PP E-Inv User Password" + '",');
                JsonString.Append('"clientid":"' + GSTRegRec."PP E-Inv Client ID" + '",');
                JsonString.Append('"clientsceret":"' + GSTRegRec."PP E-Inv Client Secret" + '"');
                JsonString.Append('},');
                JsonString.Append('"document_details":');
                JsonString.Append('{');
                JsonString.Append('"document_number":"' + RecDocumentNo + '",');
                JsonString.Append('"EwayBillNo":"' + EinvoiceHeader."Eway Bill No." + '",');
                JsonString.Append('"CancelReason":"2",');
                JsonString.Append('"CancelRemark":"Cancelled the order"'); //'2', 'Cancelled the order'
                JsonString.Append('}');
                if GSTRegRec.IsEnableJsonLog then Message(JsonString.ToText());
                requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/AEEwayBillCancelFromJsonBC?SampleJson=' + JsonString.ToText().Replace('&', '%26amp;');
                httpClient.Get(requestUri, httpResponseMessage);
                httpResponseMessage.Content().ReadAs(Data);
                httpStatusCode:=httpResponseMessage.HttpStatusCode();
                // Message(Data);
                exit(Data);
            end;
        end;
    end;
    local procedure GenerateEwayBillBC(RecDocumentNo: Code[20]; RecDocumentType: Text; RecEntryType: Text): Text var
        JsonRequest: Text;
        HttpWebRequestMessage: HttpRequestMessage;
        HttpWebContent: HttpContent;
        HttpWebHeadersContent: HttpHeaders;
        GSTRegNo: Record "GST Registration Nos.";
        JsonString: TextBuilder;
        EinvoiceHeader: Record "EInvoice Header";
        EinvoiceLine: Record "EInvoice Line";
        j: Integer;
        httpClient: HttpClient;
        httpResponseMessage: HttpResponseMessage;
        requestUri: Text;
        Data: Text;
        httpStatusCode: Integer;
        JsonToken1: JsonToken;
        JsonToken2: JsonToken;
        JToken: JsonToken;
        State: Record State;
    begin
        EinvoiceHeader.Reset;
        EinvoiceHeader.SetFilter("Document No.", RecDocumentNo);
        EinvoiceHeader.SetFilter("Entry Type", RecEntryType);
        EinvoiceHeader.SetFilter("Document Type", RecDocumentType);
        // EinvoiceHeader.SetFilter(NavDocNo, RecNavDocNo);
        if EinvoiceHeader.FindFirst then begin
            if GSTRegNo.Get(EinvoiceHeader."Location GST Reg No")then;
            SessionId:=CreateGuid();
            JsonString.Append('{');
            JsonString.Append('"ewbheader":');
            JsonString.Append('{');
            JsonString.Append('"sessionid":"' + SessionId.Replace('{', '').Replace('}', '').Replace('-', '') + '",');
            JsonString.Append('"gsp":"2",');
            JsonString.Append('"gstinno":"' + GSTRegNo.Code + '",');
            JsonString.Append('"userid":"' + GSTRegNo."PP E-Inv User Name" + '",');
            JsonString.Append('"userpwd":"' + GSTRegNo."PP E-Inv User Password" + '",');
            JsonString.Append('"clientid":"' + GSTRegNo."PP E-Inv Client ID" + '",');
            JsonString.Append('"clientsceret":"' + GSTRegNo."PP E-Inv Client Secret" + '",');
            JsonString.Append('"ewb":');
            JsonString.Append('{');
            if EInvoiceHeader."EwbSupplyType" = EInvoiceHeader."EwbSupplyType"::Inward then JsonString.Append('"supplyType":"I",')
            else
                JsonString.Append('"supplyType":"O",');
            if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::Supply then JsonString.Append('"subSupplyType":"1",')
            else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::Import then JsonString.Append('"subSupplyType":"2",')
                else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::Export then JsonString.Append('"subSupplyType":"3",')
                    else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"Job Work" then JsonString.Append('"subSupplyType":"4",')
                        else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"For Own Use" then JsonString.Append('"subSupplyType":"5",')
                            else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"Job work Returns" then JsonString.Append('"subSupplyType":"6",')
                                else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"Sales Return" then JsonString.Append('"subSupplyType":"7",')
                                    else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::Others then JsonString.Append('"subSupplyType":"8",')
                                        else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"SKD/CKD/Lots" then JsonString.Append('"subSupplyType":"9",')
                                            else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"Line Sales" then JsonString.Append('"subSupplyType":"10",')
                                                else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"Recipient  Not Known" then JsonString.Append('"subSupplyType":"11",')
                                                    else if EInvoiceHeader."EwbSubSupplyType" = EinvoiceHeader.EwbSubSupplyType::"Exhibition or Fairs" then JsonString.Append('"subSupplyType":"12",')
                                                        else
                                                            JsonString.Append('"subSupplyType":"0",');
            if EinvoiceHeader.EwbSubSupplyDesc <> '' then JsonString.Append('"subSupplyDesc":"' + EinvoiceHeader.EwbSubSupplyDesc + '", ')
            else
                JsonString.Append('"subSupplyDesc":"", ');
            if EinvoiceHeader.EwbDocumentType = EinvoiceHeader.EwbDocumentType::"Tax Invoice" then JsonString.Append('"docType":"INV",')
            else if EinvoiceHeader.EwbDocumentType = EinvoiceHeader.EwbDocumentType::"Bill of Supply" then JsonString.Append('"docType":"BIL",')
                else if EinvoiceHeader.EwbDocumentType = EinvoiceHeader.EwbDocumentType::"Bill of Entry" then JsonString.Append('"docType":"BOE",')
                    else if EinvoiceHeader.EwbDocumentType = EinvoiceHeader.EwbDocumentType::"Delivery Challan" then JsonString.Append('"docType":"CHL",')
                        else if EinvoiceHeader.EwbDocumentType = EinvoiceHeader.EwbDocumentType::"Credit Note" then JsonString.Append('"docType":"CNT",')
                            else if EinvoiceHeader.EwbDocumentType = EinvoiceHeader.EwbDocumentType::Others then JsonString.Append('"docType":"OTH",');
            JsonString.Append('"docNo":"' + EinvoiceHeader."Document No." + '",');
            JsonString.Append('"docDate":"' + ConvertDate(EinvoiceHeader."Posting Date") + '",');
            JsonString.Append('"fromGstin":"' + EinvoiceHeader."Seller GST Registration No." + '",');
            JsonString.Append('"fromTrdName":"' + EinvoiceHeader."Seller Trade Name".Trim().Replace('\', '\\\') + '",');
            if(EinvoiceHeader.InvTransactionType = EinvoiceHeader.InvTransactionType::"Bill From-Dispatch From") or (EinvoiceHeader."InvTransactionType" = EinvoiceHeader."InvTransactionType"::"Combination of 2 and 3")then begin
                JsonString.Append('"fromAddr1":"' + EinvoiceHeader."Dispatch Address 1".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"fromAddr2":"' + EinvoiceHeader."Dispatch Address 2".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"fromPlace":"' + EinvoiceHeader."Dispatch City".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"fromPincode":"' + EinvoiceHeader."Dispatch Pin Code" + '",');
            end
            else
            begin
                JsonString.Append('"fromAddr1":"' + EinvoiceHeader."Seller Address 1".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"fromAddr2":"' + EinvoiceHeader."Seller Address 2".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"fromPlace":"' + EinvoiceHeader."Seller City".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"fromPincode":"' + EinvoiceHeader."Seller Pin Code" + '",');
            end;
            Clear(State);
            if State.Get(EinvoiceHeader."Seller State")then;
            JsonString.Append('"fromStateCode":"' + State."State Code (GST Reg. No.)" + '",');
            Clear(State);
            if State.Get(EinvoiceHeader."Dispatch State")then;
            JsonString.Append('"actFromStateCode":"' + State."State Code (GST Reg. No.)" + '",');
            JsonString.Append('"toGstin":"' + EinvoiceHeader."Buyer GST Registration No." + '",');
            JsonString.Append('"toTrdName":"' + EinvoiceHeader."Buyer Trade Name" + '",');
            if(EinvoiceHeader."InvTransactionType" = EinvoiceHeader."InvTransactionType"::"Combination of 2 and 3") or (EinvoiceHeader."InvTransactionType" = EinvoiceHeader."InvTransactionType"::"Bill To-Ship To")then begin
                JsonString.Append('"toAddr1":"' + EinvoiceHeader."Ship Address 1".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"toAddr2":"' + EinvoiceHeader."Ship Address 2".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"toPlace":"' + EinvoiceHeader."Ship City".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"toPincode":"' + EinvoiceHeader."Ship Pin Code" + '",');
            end
            else
            begin
                JsonString.Append('"toAddr1":"' + EinvoiceHeader."Buyer Address 1".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"toAddr2":"' + EinvoiceHeader."Buyer Address 2".Trim().Replace('\', '\\\') + '",');
                JsonString.Append('"toPlace":"' + EinvoiceHeader."Buyer City" + '",');
                JsonString.Append('"toPincode":"' + EinvoiceHeader."Buyer Pin Code" + '",');
            end;
            Clear(State);
            if State.Get(EinvoiceHeader."Buyer State")then;
            JsonString.Append('"toStateCode":"' + State."State Code (GST Reg. No.)" + '",');
            Clear(State);
            if State.Get(EinvoiceHeader."Ship State")then;
            JsonString.Append('"actToStateCode":"' + State."State Code (GST Reg. No.)" + '",');
            if EinvoiceHeader."InvTransactionType" = EinvoiceHeader.InvTransactionType::Regular then JsonString.Append('"transactionType":"1",')
            else if(EinvoiceHeader."InvTransactionType" = EinvoiceHeader.InvTransactionType::"Bill From-Dispatch From")then begin
                    JsonString.Append('"dispatchFromGSTIN":"' + EinvoiceHeader."Seller GST Registration No." + '",');
                    JsonString.Append('"dispatchFromTradeName":"' + EinvoiceHeader."Dispatch Name".Trim().Replace('\', '\\\') + '",');
                    JsonString.Append('"transactionType":"3",');
                end
                else if EinvoiceHeader."InvTransactionType" = EinvoiceHeader.InvTransactionType::"Bill To-Ship To" then begin
                        JsonString.Append('"shipToGSTIN":"' + EinvoiceHeader."Ship GST Registration No." + '",');
                        JsonString.Append('"shipToTradeName":"' + EinvoiceHeader."Ship Trade Name".Trim().Replace('\', '\\\') + '",');
                        JsonString.Append('"transactionType":"2",');
                    end
                    else if EinvoiceHeader."InvTransactionType" = EinvoiceHeader.InvTransactionType::"Combination of 2 and 3" then begin
                            JsonString.Append('"dispatchFromGSTIN":"' + EinvoiceHeader."Seller GST Registration No." + '",');
                            JsonString.Append('"dispatchFromTradeName":"' + EinvoiceHeader."Dispatch Name".Trim().Replace('\', '\\\') + '",');
                            JsonString.Append('"shipToGSTIN":"' + EinvoiceHeader."Ship GST Registration No." + '",');
                            JsonString.Append('"shipToTradeName":"' + EinvoiceHeader."Ship Trade Name".Trim().Replace('\', '\\\') + '",');
                            JsonString.Append('"transactionType":"4",');
                        end;
            JsonString.Append('"otherValue":"' + Format(EinvoiceHeader."Other Charge").Replace(',', '') + '",');
            JsonString.Append('"totalValue":"' + Format(EinvoiceHeader."GST Base Amount").Replace(',', '') + '",');
            JsonString.Append('"cgstValue":"' + Format(EinvoiceHeader."CGST Amount").Replace(',', '') + '",');
            JsonString.Append('"sgstValue":"' + Format(EinvoiceHeader."SGST Amount").Replace(',', '') + '",');
            JsonString.Append('"igstValue":"' + Format(EinvoiceHeader."IGST Amount").Replace(',', '') + '",');
            JsonString.Append('"cessValue":"' + Format(EinvoiceHeader."Cess Amount").Replace(',', '') + '",');
            JsonString.Append('"cessNonAdvolValue":"' + Format(EinvoiceHeader."Cess Non Advol Value").Replace(',', '') + '",');
            JsonString.Append('"totInvValue":"' + Format(EinvoiceHeader."Nett Amount").Replace(',', '') + '",');
            JsonString.Append('"transporterId":"' + EinvoiceHeader."Transporter Id" + '",');
            JsonString.Append('"transporterName":"' + EinvoiceHeader."Transporter Name".Trim().Replace('\', '\\\') + '",');
            if EinvoiceHeader."IsPartA" = true then begin
                JsonString.Append('"transMode":"null",');
                JsonString.Append('"transDistance":' + Format(EinvoiceHeader."Distance") + ',');
                JsonString.Append('"transDocNo":"null",');
                JsonString.Append('"transDocDate":"null",');
                JsonString.Append('"vehicleNo":"null",');
                JsonString.Append('"vehicleType":"null",');
            end
            else
            begin
                JsonString.Append('"transDocNo":"' + EinvoiceHeader."Trans Doc No" + '",');
                if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Road then JsonString.Append('"transMode":"1",')
                else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Rail then JsonString.Append('"transMode":"2",')
                    else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Air then JsonString.Append('"transMode":"3",')
                        else if EinvoiceHeader."Trans Mode" = EinvoiceHeader."Trans Mode"::Ship then JsonString.Append('"transMode":"4",');
                JsonString.Append('"transDistance":"' + Format(EinvoiceHeader."Distance") + '",');
                JsonString.Append('"transDocDate":"' + ConvertDate(EinvoiceHeader."Trans Doc Date") + '",');
                JsonString.Append('"vehicleNo":"' + EinvoiceHeader."Vehicle No" + '",');
                if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::Regular then JsonString.Append('"vehicleType":"R",')
                else if EinvoiceHeader."Vehicle Type" = EinvoiceHeader."Vehicle Type"::"Over Dimensional Cargo" then JsonString.Append('"vehicleType":"O",');
            end;
            JsonString.Append('"item_list":');
            JsonString.Append('[');
            J:=0;
            EinvoiceLine.Reset();
            EinvoiceLine.SetRange("Document No.", EinvoiceHeader."Document No.");
            EinvoiceLine.SetRange("Document Type", EinvoiceHeader."Document Type");
            EinvoiceLine.SetRange("Entry Type", EinvoiceHeader."Entry Type");
            // EinvoiceLine.SetRange(EinvoiceLine/.NavDocNo, EinvoiceHeader.NavDocNo);
            if EinvoiceLine.FindFirst()then repeat if j = 0 then JsonString.Append('{')
                    else
                        JsonString.Append(',{');
                    JsonString.Append('"productName":"' + EinvoiceLine.Description.Trim().Replace('\', '\\\').Replace('"', '\"') + '",');
                    JsonString.Append('"productDesc":"' + EinvoiceLine."Description 2".Trim().Replace('\', '\\\').Replace('"', '\"') + '",');
                    JsonString.Append('"hsnCode":"' + EinvoiceLine."HSN Code" + '",');
                    JsonString.Append('"quantity":' + Format(EinvoiceLine."Quantity").Replace(',', '') + ',');
                    JsonString.Append('"qtyUnit":"' + EinvoiceLine."Unit of Measure Code" + '",');
                    if EinvoiceLine."CGST Amount" > 0 then begin
                        JsonString.Append('"cgstRate":' + Format(EinvoiceLine.GST / 2) + ',');
                        JsonString.Append('"sgstRate":' + Format(EinvoiceLine.GST / 2) + ',');
                    end
                    else
                        JsonString.Append('"igstRate":' + Format(EinvoiceLine.GST) + ',');
                    JsonString.Append('"cessRate":' + Format(EinvoiceLine."State Cess Rate") + ',');
                    JsonString.Append('"cessNonAdvolValue":' + Format(EinvoiceLine."State Cess Non Advol Val") + ',');
                    JsonString.Append('"taxableAmount":' + Format(EinvoiceLine."Amount").Replace(',', ''));
                    JsonString.Append('}');
                    J:=J + 1;
                until EinvoiceLine.Next() = 0;
            JsonString.Append(']');
            JsonString.Append('}');
            JsonString.Append('}');
            JsonString.Append('}');
            if GSTRegNo.IsEnableJsonLog then Message(JsonString.ToText());
            requestUri:='http://relaxgst.com/einvoicegsp/EInvoice.asmx/AEEWayGenFromJsonBC';
            HttpWebRequestMessage.SetRequestUri(requestUri);
            HttpWebRequestMessage.Method:='POST';
            HttpWebContent.GetHeaders(HttpWebHeadersContent);
            JsonRequest:='SampleJson=' + JsonString.ToText().Replace('&', '%26amp;');
            // Jobject.Add('SampleJson', TypeHelper.UrlEncode(JsonRequest));
            // Jobject.WriteTo(JRequest);
            HttpWebContent.WriteFrom(JsonRequest);
            HttpWebContent.ReadAs(JsonRequest);
            HttpWebHeadersContent.Clear();
            HttpWebHeadersContent.Add('charset', 'UTF-8');
            HttpWebHeadersContent.Remove('Content-Type');
            HttpWebHeadersContent.Add('Content-Type', 'application/x-www-form-urlencoded');
            HttpWebRequestMessage.Content(HttpWebContent);
            httpClient.Send(HttpWebRequestMessage, httpResponseMessage);
            httpResponseMessage.Content().ReadAs(Data);
            httpStatusCode:=httpResponseMessage.HttpStatusCode();
            exit(Data);
        end;
    end;
}
