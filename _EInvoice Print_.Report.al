Report 50070 "EInvoice Print"
{
    //RDLCLayout = './Layouts/50081-EInvoicePrint.rdlc';
    RDLCLayout = './EInvoice/Rep50052.EInvoicePrint.rdl';
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;

    dataset
    {
        dataitem(Table50120; "EInvoice Header")
        {
            column(Compname; CompInfo.Name)
            {
            }
            column(ReportName;'Government of India e-Invoice System')
            {
            }
            column(LocationGSTRegNo_Table50120; Table50120."Location GST Reg No")
            {
            }
            column(EwayBillNo_Table50120; Table50120."Eway Bill No.")
            {
            }
            column(EwayBillDate_Table50120; Table50120."Eway Bill Date")
            {
            }
            column(EwayBillValidUpto_Table50120; Table50120."Eway Bill Valid Upto")
            {
            }
            column(TotalGSTAmount_EInvoiceEntries; Table50120."Total GST Amount")
            {
            }
            column(IGSTAmount_EInvoiceEntries; Table50120."IGST Amount")
            {
            }
            column(CGSTAmount_EInvoiceEntries; Table50120."CGST Amount")
            {
            }
            column(SGSTAmount_EInvoiceEntries; Table50120."SGST Amount")
            {
            }
            column(GSTBaseAmount_EInvoiceEntries; Table50120."GST Base Amount")
            {
            }
            column(OtherCharge_EInvoiceEntries; Table50120."Other Charge")
            {
            }
            column(RoundOffAmount_EInvoiceEntries; Table50120."Round Off Amount")
            {
            }
            column(NetAmount_EInvoiceEntries; Table50120."Nett Amount")
            {
            }
            column(CessAmount_EInvoiceEntries; Table50120."Cess Amount")
            {
            }
            column(QRCodeURLImage_EInvoiceEntries; Table50120."QR Code URL Image")
            {
            }
            column(ACKNo_EInvoiceEntries; Table50120."ACK No.")
            {
            }
            column(ACKDate_EInvoiceEntries; Format(Table50120."ACK Date"))
            {
            }
            column(IRNNo_EInvoiceEntries; Table50120."IRN No.")
            {
            }
            column(Category; Category)
            {
            }
            column(PostingDate_EInvoiceEntries; Format("Posting Date", 0, '<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(DocumentType_EInvoiceEntries; Table50120."Document Type")
            {
            }
            column(DocumentNo_EInvoiceEntries; Table50120."Document No.")
            {
            }
            column(SellerGSTRegistrationNo_EInvoiceEntries; Table50120."Seller GST Registration No.")
            {
            }
            column(SellerTradeName_EInvoiceEntries; CompInfo.Name)
            {
            }
            column(SellerLegelName_EInvoiceEntries; CompInfo.Name)
            {
            }
            // column(SellerTradeName_EInvoiceEntries; Table50120."Seller Trade Name") { }
            // column(SellerLegelName_EInvoiceEntries; Table50120."Seller Legel Name") { }
            column(SellerAddress1_EInvoiceEntries; Table50120."Seller Address 1")
            {
            }
            column(SellerAddress2_EInvoiceEntries; Table50120."Seller Address 2")
            {
            }
            column(SellerCity_EInvoiceEntries; Table50120."Seller City")
            {
            }
            column(SellerPinCode_EInvoiceEntries; Table50120."Seller Pin Code")
            {
            }
            column(SellerState_EInvoiceEntries; State_S.Description)
            {
            }
            column(SellerLocationCode_EInvoiceEntries; Table50120."Seller Location Code")
            {
            }
            column(DispatchLocationCode_EInvoiceEntries; Table50120."Dispatch Location Code")
            {
            }
            column(DispatchName_EInvoiceEntries; CompInfo.Name)
            {
            }
            // column(DispatchName_EInvoiceEntries; Table50120."Dispatch Name") { }
            column(DispatchAddress1_EInvoiceEntries; Table50120."Dispatch Address 1")
            {
            }
            column(DispatchAddress2_EInvoiceEntries; Table50120."Dispatch Address 2")
            {
            }
            column(DispatchCity_EInvoiceEntries; Table50120."Dispatch City")
            {
            }
            column(DispatchPinCode_EInvoiceEntries; Table50120."Dispatch Pin Code")
            {
            }
            column(DispatchState_EInvoiceEntries; State_D.Description)
            {
            }
            column(BuyerCode_EInvoiceEntries; Table50120."Buyer Code")
            {
            }
            column(BuyerGSTRegistrationNo_EInvoiceEntries; Table50120."Buyer GST Registration No.")
            {
            }
            column(BuyerTradeName_EInvoiceEntries; Table50120."Buyer Trade Name")
            {
            }
            column(BuyerLegelName_EInvoiceEntries; Table50120."Buyer Legel Name")
            {
            }
            column(BuyerAddress1_EInvoiceEntries; Table50120."Buyer Address 1")
            {
            }
            column(BuyerAddress2_EInvoiceEntries; Table50120."Buyer Address 2")
            {
            }
            column(BuyerCity_EInvoiceEntries; Table50120."Buyer City")
            {
            }
            column(BuyerPinCode_EInvoiceEntries; Table50120."Buyer Pin Code")
            {
            }
            column(BuyerState_EInvoiceEntries; State_B.Description)
            {
            }
            column(ShipCode_EInvoiceEntries; Table50120."Ship Code")
            {
            }
            column(ShipGSTRegistrationNo_EInvoiceEntries; Table50120."Ship GST Registration No.")
            {
            }
            column(ShipTradeName_EInvoiceEntries; Table50120."Ship Trade Name")
            {
            }
            column(ShipLegelName_EInvoiceEntries; Table50120."Ship Legel Name")
            {
            }
            column(ShipAddress1_EInvoiceEntries; Table50120."Ship Address 1")
            {
            }
            column(ShipAddress2_EInvoiceEntries; Table50120."Ship Address 2")
            {
            }
            column(ShipCity_EInvoiceEntries; Table50120."Ship City")
            {
            }
            column(ShipPinCode_EInvoiceEntries; Table50120."Ship Pin Code")
            {
            }
            column(ShipState_EInvoiceEntries; State_SH.Description)
            {
            }
            dataitem(Table50121; "EInvoice Line")
            {
                DataItemLink = "Entry Type"=field("Entry Type"), "Document Type"=field("Document Type"), "Document No."=field("Document No.");

                column(Description_EInvoiceLineEntries; Table50121.Description)
                {
                }
                column(HSNCode_EInvoiceLineEntries; Table50121."HSN Code")
                {
                }
                column(Quantity_EInvoiceLineEntries; Table50121.Quantity)
                {
                }
                column(UnitPrice_EInvoiceLineEntries; Table50121."Unit Price")
                {
                }
                column(Amount_EInvoiceLineEntries; Table50121.Amount)
                {
                }
                column(GSTAmount_EInvoiceLineEntries; Table50121."GST Amount")
                {
                }
                column(AmounttoCustomer_EInvoiceLineEntries; Table50121."Amount to Customer")
                {
                }
                column(IGSTAmount_EInvoiceLineEntries; Table50121."IGST Amount")
                {
                }
                column(CGSTAmount_EInvoiceLineEntries; Table50121."CGST Amount")
                {
                }
                column(SGSTAmount_EInvoiceLineEntries; Table50121."SGST Amount")
                {
                }
                column(OtherChargeAmount_EInvoiceLineEntries; Table50121."Other Charge Amount")
                {
                }
                column(Unit; Table50121."Unit of Measure Code")
                {
                }
                column(Discount; Table50121."Discount Amount")
                {
                }
                column(GSTPer; ROUND(Table50121.GST, 0.1))
                {
                }
                column(CessRate; Table50121."Cess Rate")
                {
                }
                column(StateCessRate; Table50121."State Cess Rate")
                {
                }
                column(StateCessNonAd; Table50121."State Cess Non Advol Val")
                {
                }
                column(DiscountAmount_Table50121; Table50121."Discount Amount")
                {
                }
            }
            trigger OnPreDataItem();
            begin
                Category:='';
            end;
            trigger OnAfterGetRecord();
            begin
                if Table50120."GST Customer Type" = Table50120."gst customer type"::Registered then Category:='B2B'
                else if Table50120."GST Customer Type" = Table50120."gst customer type"::"Deemed Export" then Category:='DEXP'
                    else if(Table50120."GST Customer Type" = Table50120."gst customer type"::Export) and (Table50120."Total GST Amount" <> 0)then Category:='EXPWP'
                        else if(Table50120."GST Customer Type" = Table50120."gst customer type"::Export) and (Table50120."Total GST Amount" = 0)then Category:='EXPWOP'
                            else if(Table50120."GST Customer Type" = Table50120."gst customer type"::SEZ) or (Table50120."GST Customer Type" = Table50120."gst customer type"::"SEZ Unit") and (Table50120."Total GST Amount" <> 0)then Category:='SEZWP'
                                else if(Table50120."GST Customer Type" = Table50120."gst customer type"::SEZ) or (Table50120."GST Customer Type" = Table50120."gst customer type"::"SEZ Unit") and (Table50120."Total GST Amount" = 0)then Category:='SEZWOP'
                                    else
                                        Category:='B2B';
                State_B.Reset;
                if State_B.Get(Table50120."Buyer State")then;
                State_S.Reset;
                if State_S.Get(Table50120."Seller State")then;
                State_D.Reset;
                if State_D.Get(Table50120."Dispatch State")then;
                State_SH.Reset;
                if State_SH.Get(Table50120."Ship State")then;
            end;
        }
    }
    requestpage
    {
        SaveValues = false;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                }
            }
        }
        actions
        {
        }
    }
    trigger OnInitReport()
    var
        myInt: Integer;
    begin
        CompInfo.get();
    end;
    var Category: Text;
    State_B: Record State;
    State_D: Record State;
    State_S: Record State;
    State_SH: Record State;
    CompInfo: Record "Company Information";
}
