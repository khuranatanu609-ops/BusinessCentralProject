report 50135 "E-Way Bill Prints"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './EInvoice/Rep50051.EWayBlllPrint.rdl';
    Caption = 'E-Way Bill Print';

    dataset
    {
        dataitem(EWB; "EInvoice Header")
        {
            column(EWayBillNo_EWB; EWB."Eway Bill No.")
            {
            }
            column(EwbSubSupplyType; EwbSubSupplyType)
            {
            }
            column(DocumentType_EWB; EWB."Document Type")
            {
            }
            column(PostingDate_EWB; FORMAT(EWB."Posting Date"))
            {
            }
            column(IRNNo_EWB; EWB."IRN No.")
            {
            }
            column(CreationDateTime_EWB; Ewaytext)
            {
            }
            column(TransactionType_EWB;'')
            {
            }
            column(CreatedbyID_EWB;'')
            {
            }
            column(DocumentNo_EWB; EWB."Document No.")
            {
            }
            column(TransMode_EWB; EWB."Trans Mode")
            {
            }
            column(TransporterID_EWB; EWB."Transporter Id")
            {
            }
            column(TransporterName_EWB; EWB."Transporter Name")
            {
            }
            column(AmountToCustomer_EWB;'')
            {
            }
            column(LocationGSTRegNo_EWB; EWB."Location GST Reg No")
            {
            }
            column(ShiptoName_EWB; EWB."Ship Trade Name")
            {
            }
            column(ShiptoAddress_EWB; EWB."Ship Address 1")
            {
            }
            column(ShiptoAddress2_EWB; EWB."Ship Address 2")
            {
            }
            column(ShiptoCity_EWB; EWB."Ship City")
            {
            }
            column(ShipToSourceType_EWB;'')
            {
            }
            column(ShipToSourceNo_EWB;'')
            {
            }
            column(ShipToSourceName_EWB;'')
            {
            }
            column(ShiptoGSTRegNo_EWB; EWB."Buyer GST Registration No.")
            {
            }
            column(ShiptoStateCode_EWB; EWB."Ship State")
            {
            }
            column(ShiptoPostCode_EWB; EWB."Ship Pin Code")
            {
            }
            column(name; CompInfo.Name)
            {
            }
            column(EwayBillVaildUpto; EWB."Eway Bill Valid Upto")
            {
            }
            column(Vaildupto; VaildUpto_Text)
            {
            }
            column(Add; CompInfo.Address)
            {
            }
            column(QRCodeURL_EWB; EWB."QR Code URL")
            {
            }
            column(add2; CompInfo."Address 2")
            {
            }
            column(city; CompInfo.City)
            {
            }
            column(TransDocNo_EWB; EWB."Trans Doc No")
            {
            }
            column(TransDocDate_EWB; FORMAT(EWB."Trans Doc Date"))
            {
            }
            column(Distance_EWB; EWB.Distance)
            {
            }
            column(QRCodeURLImage_EWB; EWB."QR Code URL Image")
            {
            }
            column(postcode; CompInfo."Post Code")
            {
            }
            column(State; CompInfo."State Code")
            {
            } //to be checked  
            column(gstno; EWB."Location GST Reg No")
            {
            }
            column(VehicleType_EWB; vehicletYpe)
            {
            }
            column(OtherCharge_EWB; EWB."Other Charge")
            {
            }
            column(NettAmount_EWB; EWB."Nett Amount")
            {
            }
            column(StateName; StateName)
            {
            }
            column(StateName2; StateName2)
            {
            }
            column(EwayBillQrCodeImage_EWB; EWB."EwayBill QrCode Image")
            {
            }
            column(EwayBillBarCodeImage_EWB; EWB."EwayBill BarCode Image")
            {
            }
            column(VehicleNo_EWB; EWB."Vehicle No")
            {
            }
            column(BuyerGSTRegNo; EWB."Buyer GST Registration No.")
            {
            }
            column(BuyerTradeName; EWB."Buyer Trade Name")
            {
            }
            column(BuyerStateName; BuyerState)
            {
            }
            column(RupeeSymbol;'(?)')
            {
            }
            column(DispatchCity_EWB; EWB."Dispatch City")
            {
            }
            column(DispatchName_EWB; EWB."Dispatch Name")
            {
            }
            column(DispatchAddress1_EWB; EWB."Dispatch Address 1")
            {
            }
            column(DispatchAddress2_EWB; EWB."Dispatch Address 2")
            {
            }
            column(DispatchPinCode_EWB; EWB."Dispatch Pin Code")
            {
            }
            column(DispatchState_EWB; EWB."Dispatch State")
            {
            }
            column(DispatchEmail_EWB; EWB."Dispatch Email")
            {
            }
            column(InvTransactionType_EWB; InvTransactionTypeText)
            {
            }
            column(Visible12; Visible12)
            {
            }
            column(Visible13; Visible13)
            {
            }
            dataitem(EWBLine; "EInvoice Line")
            {
                DataItemLink = "Document Type"=FIELD("Document Type"), "Document No."=FIELD("Document No.");

                column(UnitofMeasureCode_EWBLine; EWBLine."Unit of Measure Code")
                {
                }
                column(Amount_EWBLine; EWBLine.Amount)
                {
                }
                column(Description2_EWBLine; EWBLine."Description 2")
                {
                }
                column(Description_EWBLine; EWBLine.Description)
                {
                }
                column(Quantity_EWBLine; EWBLine.Quantity)
                {
                }
                column(ItemNo_EWBLine; EWBLine."No.")
                {
                }
                column(GSTGroupCode_EWBLine;'')
                {
                }
                column(HSNCode_EWBLine; EWBLine."HSN Code")
                {
                }
                column(TransactionType_EWBLine;'')
                {
                }
                column(DocumentType_EWBLine; EWBLine."Document Type")
                {
                }
                column(DocumentNo_EWBLine; EWBLine."Document No.")
                {
                }
                column(CessRate_EWBLine; EWBLine."Cess Rate")
                {
                }
                column(ChargesAmount_EWBLine; EWBLine."Other Charge Amount")
                {
                }
                column(IGSTAmount_EWBLine; EWBLine."IGST Amount")
                {
                }
                column(CGSTAmount_EWBLine; EWBLine."CGST Amount")
                {
                }
                column(SGSTAmount_EWBLine; EWBLine."SGST Amount")
                {
                }
                column(CessNonAdvolVal_EWBLine; EWBLine."Cess Non Advol Val")
                {
                }
                column(CessAmount_EWBLine; EWBLine."Cess Amount")
                {
                }
                column(OtherCharg; EWBLine."Other Charge Amount")
                {
                }
                column(GST_Per_IGST; GST_Per_IGST)
                {
                }
                column(GST_Per_SGST; GST_Per_SGST)
                {
                }
                column(GST_Per_CGST; GST_Per_CGST)
                {
                }
                column(GST_Text; GST_Text)
                {
                }
                column(DiscountAmount_EWBLine; EWBLine."Discount Amount")
                {
                }
                trigger OnAfterGetRecord()
                begin
                    GST_Per_IGST:=0;
                    GST_Per_CGST:=0;
                    GST_Per_SGST:=0;
                    IF EWBLine."IGST Amount" <> 0 THEN GST_Per_IGST:=EWBLine.GST;
                    IF EWBLine."CGST Amount" <> 0 THEN GST_Per_CGST:=EWBLine.GST / 2;
                    IF EWBLine."SGST Amount" <> 0 THEN GST_Per_SGST:=EWBLine.GST / 2;
                    GST_Text:='';
                    GST_Text:=FORMAT(ROUND(GST_Per_CGST)) + '+' + FORMAT(ROUND(GST_Per_SGST)) + '+' + FORMAT(ROUND(GST_Per_IGST)) + '+' + FORMAT(0) + '+' + FORMAT(0);
                //MESSAGE(GST_Text);
                end;
            }
            trigger OnAfterGetRecord()
            begin
                //EWB.CALCFIELDS("QR Code URL");
                EWB.CALCFIELDS("EwayBill BarCode Image");
                EWB.CALCFIELDS("EwayBill QrCode Image");
                StateName2:='';
                State2.RESET;
                IF State2.GET(EWB."Ship State")THEN StateName2:=State2.Description;
                State1.RESET;
                IF State1.GET(EWB."Dispatch State")THEN StateName:=State1.Description;
                BuyerState:='';
                State1.RESET;
                IF State1.GET(EWB."Buyer State")THEN BuyerState:=State1.Description;
                CLEAR(Visible12);
                IF EWB."IRN No." <> '' THEN Visible12:=TRUE
                ELSE
                    Visible12:=true;
                CLEAR(Visible13);
                IF EWB."IRN No." = '' THEN Visible13:=TRUE
                ELSE
                    Visible13:=FALSE;
                /*Day_:=COPYSTR(EWB.)*/
                //MESSAGE("Eway Bill Date");
                /*IF STRPOS("Eway Bill Date" ,'a') > 0 THEN BEGIN
                  Day_:=COPYSTR("Eway Bill Valid Upto",1,2);
                  Month_:=COPYSTR("Eway Bill Valid Upto",4,3);
                  Year_:=COPYSTR("Eway Bill Valid Upto",8,4);
                  VaildUpto_Text:=Day_+'-'+Month_+'-'+Year_;
                
                  Day_e:=COPYSTR("Eway Bill Date",1,2);
                  Month_e:=COPYSTR("Eway Bill Date",4,3);
                  Year_e:=COPYSTR("Eway Bill Date",8,4);
                  Ewaytext:=Day_e+'-'+Month_e+'-'+Year_e;
                END ELSE  BEGIN
                  Day_:=COPYSTR("Eway Bill Valid Upto",9,2);
                  Month_:=COPYSTR("Eway Bill Valid Upto",6,2);
                  Year_:=COPYSTR("Eway Bill Valid Upto",1,4);
                  VaildUpto_Text:=Day_+'-'+Month_+'-'+Year_;
                
                  Day_e:=COPYSTR("Eway Bill Date",9,2);
                  Month_e:=COPYSTR("Eway Bill Date",6,2);
                  Year_e:=COPYSTR("Eway Bill Date",1,4);
                  Ewaytext:=Day_e+'-'+Month_e+'-'+Year_e;
                END;*/
                Ewaytext:="Eway Bill Date";
                VaildUpto_Text:="Eway Bill Valid Upto";
                CLEAR(InvTransactionTypeText);
                // IF EWB.InvTransactionType = EWB.InvTransactionType::Regular THEN
                //     InvTransactionTypeText := 'Regular'
                // ELSE
                //     IF EWB.InvTransactionType = EWB.InvTransactionType::"Combination of 2 and 3" THEN
                //         InvTransactionTypeText := 'Bill To - Ship To'
                //     ELSE
                //         IF EWB.InvTransactionType = EWB.InvTransactionType::"Combination of 3 and 4" THEN
                InvTransactionTypeText:=Format(EWB.InvTransactionType);
            //trans
            end;
            trigger OnPreDataItem()
            begin
            //EWB.CALCFIELDS("QR C
            end;
        }
    }
    requestpage
    {
        layout
        {
        }
        actions
        {
        }
    }
    labels
    {
    }
    trigger OnInitReport()
    begin
        CompInfo.GET;
        StateName:='';
    end;
    var CompInfo: Record 79;
    State1: Record State;
    StateName: Text[30];
    StateName2: Text[30];
    State2: Record State;
    GST_Per_IGST: Decimal;
    GST_Per_CGST: Decimal;
    GST_Per_SGST: Decimal;
    GST_Text: Text;
    vehicletYpe: Text;
    Visible12: Boolean;
    Visible13: Boolean;
    Day_: Text;
    Month_: Text;
    Year_: Text;
    VaildUpto_Text: Text;
    EInvoiceHeader: Record "EInvoice Header";
    Day_e: Text;
    Month_e: Text;
    Year_e: Text;
    Ewaytext: Text;
    BuyerState: Text;
    InvTransactionTypeText: Text[100];
}
