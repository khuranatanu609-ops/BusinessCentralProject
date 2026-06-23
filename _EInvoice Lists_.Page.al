Page 50039 "EInvoice Lists"
{
    CardPageID = "EInvoice Subform";
    DelayedInsert = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "EInvoice Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Entry Type field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Is Eway Bill Generate"; Rec."Is Eway Bill Generate")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Is Eway Bill Generate field.';
                }
                field("ACK No."; Rec."ACK No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the ACK No. field.';
                }
                field("ACK Date"; Rec."ACK Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the ACK Date field.';
                }
                field("IRN No."; Rec."IRN No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the IRN No. field.';
                }
                field(EInvCancelled; Rec.EInvCancelled)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EInvCancelled field.';
                }
                field("EInvCancelled ACK No."; Rec."EInvCancelled ACK No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EInvCancelled ACK No. field.';
                }
                field("EInvCancelled ACK Date"; Rec."EInvCancelled ACK Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EInvCancelled ACK Date field.';
                }
                field("EInvCancelled IRN No."; Rec."EInvCancelled IRN No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EInvCancelled IRN No. field.';
                }
                field("QR Code URL"; Rec."QR Code URL")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the QR Code URL field.';
                }
                field("QR Code URL Image"; Rec."QR Code URL Image")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the QR Code URL Image field.';
                }
                field("Eway Bill No."; Rec."Eway Bill No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Eway Bill No. field.';
                }
                field("Eway Bill Date"; Rec."Eway Bill Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Eway Bill Date field.';
                }
                field("Eway Bill Valid Upto"; Rec."Eway Bill Valid Upto")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Eway Bill Valid Upto field.';
                }
                field("Eway Bill Cancelled"; Rec."Eway Bill Cancelled")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Eway Bill Cancelled field.';
                }
                field("Eway Bill Cancel Date"; Rec."Eway Bill Cancel Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Eway Bill Cancel Date field.';
                }
                field("Eway Is Part B"; Rec."Eway Is Part B")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Eway Is Part B field.';
                }
                field("Is Transporter Update"; Rec."Is Transporter Update")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Is Transporter Update field.';
                }
                field("Transporter Id"; Rec."Transporter Id")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Transporter Id field.';
                }
                field("Transporter Name"; Rec."Transporter Name")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Transporter Name field.';
                }
                field("Vehicle No"; Rec."Vehicle No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Vehicle No field.';
                }
                field(Distance; Rec.Distance)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Distance field.';
                }
                field("Vehicle Type"; Rec."Vehicle Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Vehicle Type field.';
                }
                field("Trans Doc No"; Rec."Trans Doc No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Trans Doc No field.';
                }
                field("Trans Doc Date"; Rec."Trans Doc Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Trans Doc Date field.';
                }
                field("Trans Mode"; Rec."Trans Mode")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Trans Mode field.';
                }
                field("EInv Cancel Reason Code"; Rec."EInv Cancel Reason Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EInv Cancel Reason Code field.';
                }
                field("EInv Cancel Remark"; Rec."EInv Cancel Remark")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EInv Cancel Remark field.';
                }
                field("Total GST Amount"; Rec."Total GST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Total GST Amount field.';
                }
                field("IGST Amount"; Rec."IGST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the IGST Amount field.';
                }
                field("CGST Amount"; Rec."CGST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the CGST Amount field.';
                }
                field("SGST Amount"; Rec."SGST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the SGST Amount field.';
                }
                field("GST Base Amount"; Rec."GST Base Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the GST Base Amount field.';
                }
                field("Cess Amount"; Rec."Cess Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Cess Amount field.';
                }
                field("Other Charge"; Rec."Other Charge")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Other Charge field.';
                }
                field("Round Off Amount"; Rec."Round Off Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Round Off Amount field.';
                }
                field("Nett Amount"; Rec."Nett Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Nett Amount field.';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            group(ActionGroup1000000053)
            {
                Caption = 'Update';

                action(Action1000000051)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Update';
                    Ellipsis = true;
                    Image = UpdateXML;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Update action.';

                    trigger OnAction()
                    var
                        SIH: Record "Sales Invoice Header";
                        SCH: Record "Sales Cr.Memo Header";
                        PCH: Record "Purch. Cr. Memo Hdr.";
                        TSH: Record "Transfer Shipment Header";
                        EE: Record "EInvoice Header";
                    begin
                        SIH.Reset;
                        if SIH.FindFirst then repeat if not EE.Get(EE."entry type"::"Sales Invoice", EE."document type"::Invoice, SIH."No.")then InsertEntry(SIH."No.");
                            until SIH.Next = 0;
                        SCH.Reset;
                        if SCH.FindFirst then repeat if not EE.Get(EE."entry type"::"Sales Cr Memo", EE."document type"::"Credit Note", SCH."No.")then InsertEntry(SCH."No.");
                            until SCH.Next = 0;
                        PCH.Reset;
                        if PCH.FindFirst then repeat if not EE.Get(EE."entry type"::"Purchse Cr Memo", EE."document type"::"Debit Note", PCH."No.")then InsertEntry(PCH."No.");
                            until PCH.Next = 0;
                        TSH.Reset;
                        if TSH.FindFirst then repeat if not EE.Get(EE."entry type"::"Sales Shipment", EE."document type"::Invoice, TSH."No.")then InsertEntry(TSH."No.");
                            until TSH.Next = 0;
                    end;
                }
            }
            group("E-Invoice")
            {
                Caption = 'E-Invoice';

                action("Generate E-Invoice")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Generate E-Invoice';
                    Ellipsis = true;
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Generate E-Invoice action.';

                    trigger OnAction()
                    begin
                        if Rec."ACK No." <> '' then begin
                            if Rec.EInvCancelled = false then Error('E-Invoice Generated');
                        end;
                        if Confirm('Do you want to Generate E-Invoice ??')then begin
                            if Rec."Is Eway Bill Generate" then begin
                                Rec.TestField(Rec."Vehicle No");
                                //TESTFIELD("Vehicle Type");
                                Rec.TestField(Rec."Transporter Id");
                                Rec.TestField(Rec."Transporter Name");
                                Rec.TestField(Rec.Distance);
                            // TESTFIELD("Trans Mode");
                            end;
                        // EInvoiceManagment.GenerateEInvoice(Rec."Document No.", Format(Rec."Document Type"), Format(Rec."Entry Type"));KK Comment
                        end;
                    end;
                }
                action("Cancel E-Invoice")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel E-Invoice';
                    Ellipsis = true;
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = visualuser;
                    ToolTip = 'Executes the Cancel E-Invoice action.';

                    trigger OnAction()
                    begin
                        if Confirm('Do you want to Cancel E-Invoice ??')then begin
                        //  EInvoiceManagment.CancelEInvoice(Rec."Document No."); KK Comment
                        end;
                    end;
                }
            }
            group("E-Bill")
            {
                Caption = 'E-Bill';

                action("Generate E-Bill By IRN No.")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Generate E-Bill By IRN No.';
                    Ellipsis = true;
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Generate E-Bill By IRN No. action.';

                    trigger OnAction()
                    begin
                        if Confirm('Do you want to Generate E-Bill by IRN No ??')then begin
                            Rec.TestField(Rec."Is Eway Bill Generate");
                        //EInvoiceManagment.GenerateEinvoiceByIRNNo(Rec."Document No."); KK Comment
                        end;
                    end;
                }
                action("Cancel E-Bill By IRN No.")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel E-Bill By IRN No.';
                    Ellipsis = true;
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = visualuser;
                    ToolTip = 'Executes the Cancel E-Bill By IRN No. action.';

                    trigger OnAction()
                    begin
                        if Confirm('Do you want to Cancel E-Bill ??')then begin
                        //EInvoiceManagment.CancelEwayBill(Rec."Document No.");KK Comment
                        end;
                    end;
                }
            }
            group(Reports)
            {
                Caption = 'Reports';

                action(Print)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Print action.';

                    trigger OnAction()
                    var
                        EInvoiceEntries: Record "EInvoice Header";
                        EInvoicePrint1: Report "EInvoice Print";
                    begin
                        EInvoiceEntries.Reset;
                        Clear(EInvoicePrint1);
                        EInvoiceEntries.SetRange("Entry Type", Rec."Entry Type");
                        EInvoiceEntries.SetRange("Document Type", Rec."Document Type");
                        EInvoiceEntries.SetRange("Document No.", Rec."Document No.");
                        if EInvoiceEntries.FindFirst then begin
                            EInvoicePrint1.SetTableview(EInvoiceEntries);
                            EInvoicePrint1.Run;
                        end;
                    end;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        usEr_rEc.Reset;
        if usEr_rEc.Get(UserId)then begin
            if(usEr_rEc."User ID" = 'GK') or (usEr_rEc."User ID" = 'NARENDER')then visualuser:=true
            else
                visualuser:=false;
        end
        else
            visualuser:=false;
    end;
    trigger OnOpenPage()
    begin
        // if Rec.NavDocNo <> '' then begin
        //     Rec.SetRange(Rec.NavDocNo, Rec.NavDocNo);
        //     if not Rec.FindFirst then
        //         InsertEntry(Rec.NavDocNo);
        // end;
        if Rec."Document No." <> '' then begin
            Rec.SetRange(Rec."Document No.", Rec."Document No.");
            if not Rec.FindFirst then InsertEntry(Rec."Document No.");
        end;
        // usEr_rEc.Reset;
        // if usEr_rEc.Get(UserId) then begin
        //     if (usEr_rEc."User ID" = 'GK') or (usEr_rEc."User ID" = 'NARENDER') then
        //         visualuser := true
        //     else
        //         visualuser := false;
        // end else
        visualuser:=true;
    end;
    var LoadingChargGStAmt: Decimal;
    LoadingChargAmt: Decimal;
    GStGroup: Record "GST Group";
    UnitofMeasure: Record "Unit of Measure";
    Item_rec: Record Item;
    IsOnlyChargeGL: Boolean;
    GetAmount_pre: Decimal;
    cust_flag: Boolean;
    Customer_Rec: Record Customer;
    SalesShipmentHeader: Record "Sales Shipment Header";
    SalesShipmentLine: Record "Sales Shipment Line";
    Loc_To: Record Location;
    HSNSAC: Record "HSN/SAC";
    GSTGroupCodeRec: Record "GST Group";
    eep: Record "Entry/Exit Point";
    UOM: Record "Unit of Measure";
    Dis_: Integer;
    SIH: Record "Sales Invoice Header";
    DgsteEntry: Record "Detailed GST Ledger Entry";
    SIL: Record "Sales Invoice Line";
    GLSetup: Record "General Ledger Setup";
    GSTComponentCode: Integer;
    EInvoiceManagment: Codeunit "EInvoice Managment";
    GSTRegistrationNos: Record "GST Registration Nos.";
    Loc_Reg: Record Location;
    TcsAmount: Decimal;
    TcsGLAccountAmt: Decimal;
    visualuser: Boolean;
    usEr_rEc: Record "User Setup";
    Item: Record Item;
    // procedure InsertEntry(DocNo: Code[20])
    // var
    //     Vendor: Record Vendor;
    //     PortLoc: Record Location;
    //     POHeader: Record "Purchase Header";
    //     ItemCategory: Record "Item Category";
    //     TCSEntry: Record "TCS Entry";
    //     GSTGroup: Record "GST Group";
    //     EInvoiceEntries: Record "EInvoice Header";
    //     EInvoiceLineEntries: Record "EInvoice Line";
    //     SalesInvoiceHeader: Record "Sales Invoice Header";
    //     SalesInvoiceLine: Record "Sales Invoice Line";
    //     DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
    //     IGST_: Decimal;
    //     CGST_: Decimal;
    //     SGST_: Decimal;
    //     Cess_: Decimal;
    //     TotalGSTAmnt: Decimal;
    //     TotalBaseGst: Decimal;
    //     RoundOff_: Decimal;
    //     OtherCharg_: Decimal;
    //     LineNo: Integer;
    //     SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    //     SalesCrMemoLine: Record "Sales Cr.Memo Line";
    //     TransferShipmentHeader: Record "Transfer Shipment Header";
    //     TransferShipmentLine: Record "Transfer Shipment Line";
    //     PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
    //     PurchCrMemoLine: Record "Purch. Cr. Memo Line";
    //     SalesShipmentHeader: Record "Sales Shipment Header";
    //     SalesShipmentLine: Record "Sales Shipment Line";
    //     Loc: Record Location;
    //     Line_Disc: Decimal;
    //     Loc_To: Record Location;
    //     LoadingChargGStAmt: Decimal;
    //     LoadingChargAmt: Decimal;
    //     V_LRec: Record Vendor;
    //     UnitofMeasure: Record "Unit of Measure";
    //     SIL: Record "Sales Invoice Line";
    //     SCL: Record "Sales Cr.Memo Line";
    //     CompanyInformation: Record "Company Information";
    //     CheckItemLine: Boolean;
    //     SalesCrMemoLine2: Record "Sales Cr.Memo Line";
    //     IsOnlyChargeGL: Boolean;
    //     Customer_Rec: Record Customer;
    //     cust_flag: Boolean;
    //     GetAmount_pre: Decimal;
    //     Item_rec: Record Item;
    // begin
    //     IGST_ := 0;
    //     CGST_ := 0;
    //     SGST_ := 0;
    //     Cess_ := 0;
    //     RoundOff_ := 0;
    //     OtherCharg_ := 0;
    //     TotalBaseGst := 0;
    //     Line_Disc := 0;
    //     GSTRegistrationNos.Reset;
    //     Loc_Reg.Reset;
    //     CompanyInformation.Get;
    //     if SalesInvoiceHeader.Get(DocNo) then begin
    //         if Loc_Reg.Get(SalesInvoiceHeader."Location Code") then;
    //         if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.") then;
    //         // SalesInvoiceHeader.CalcFields(Amount, "Amount to Customer");
    //         EInvoiceEntries.Init;
    //         EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Invoice");
    //         if SalesInvoiceHeader."Invoice Type" = SalesInvoiceHeader."invoice type"::"Debit Note" then
    //             EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"Debit Note")
    //         else
    //             EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::Invoice);
    //         EInvoiceEntries.Validate("Document No.", DocNo);
    //         EInvoiceEntries.Validate("Posting Date", SalesInvoiceHeader."Posting Date");
    //         EInvoiceEntries.Validate("Location Code", SalesInvoiceHeader."Location Code");
    //         EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
    //         EInvoiceEntries.Validate("Seller Location Code", SalesInvoiceHeader."Location Code");
    //         EInvoiceEntries.Validate("Dispatch Location Code", SalesInvoiceHeader."Location Code");
    //         EInvoiceEntries.Validate("Buyer Code", SalesInvoiceHeader."Sell-to Customer No.");
    //         if SalesInvoiceHeader."Ship-to Code" = '' then begin
    //             EInvoiceEntries.Validate("Ship Legel Name", SalesInvoiceHeader."Ship-to Name");
    //             EInvoiceEntries.Validate("Ship Trade Name", SalesInvoiceHeader."Ship-to Name");
    //             if SalesInvoiceHeader."Sell-to Customer Name" <> SalesInvoiceHeader."Ship-to Name" then
    //                 EInvoiceEntries.Validate("Ship Address 1", SalesInvoiceHeader."Ship-to Name" + ' ' + SalesInvoiceHeader."Ship-to Address")
    //             else
    //                 EInvoiceEntries.Validate("Ship Address 1", SalesInvoiceHeader."Ship-to Address");
    //             EInvoiceEntries.Validate("Ship Address 2", SalesInvoiceHeader."Ship-to Address 2");
    //             EInvoiceEntries.Validate("Ship City", SalesInvoiceHeader."Ship-to City");
    //             EInvoiceEntries.Validate("Ship Pin Code", SalesInvoiceHeader."Ship-to Post Code");
    //             if SalesInvoiceHeader."GST Ship-to State Code" <> '' then
    //                 EInvoiceEntries.Validate("Ship State", SalesInvoiceHeader."GST Ship-to State Code")
    //             else
    //                 EInvoiceEntries.Validate("Ship State", SalesInvoiceHeader."GST Bill-to State Code");
    //             EInvoiceEntries.Validate("Ship GST Registration No.", SalesInvoiceHeader."Ship-to GST Reg. No.");
    //         end else
    //             EInvoiceEntries.Validate("Ship Code", SalesInvoiceHeader."Ship-to Code");
    //         EInvoiceEntries.Validate("GST Customer Type", SalesInvoiceHeader."GST Customer Type");
    //         EInvoiceEntries.Validate("Currency Code", SalesInvoiceHeader."Currency Code");
    //         EInvoiceEntries.Validate("Reverse Charge", false);
    //         EInvoiceEntries.Validate(EwbDocumentType, EInvoiceEntries.EwbDocumentType::"Tax Invoice");
    //         EInvoiceEntries.Validate(EwbSupplyType, EInvoiceEntries.EwbSupplyType::Outward);
    //         EInvoiceEntries.Validate(EwbSubSupplyType, EInvoiceEntries.EwbSubSupplyType::Supply);
    //         DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //         DetailedGSTLedgerEntry.SetRange("Posting Date", SalesInvoiceHeader."Posting Date");
    //         DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //         DetailedGSTLedgerEntry.SetRange("Document No.", SalesInvoiceHeader."No.");
    //         if DetailedGSTLedgerEntry.FindFirst then
    //             repeat
    //                 TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                     IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                     CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                     SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                     Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //             until DetailedGSTLedgerEntry.Next = 0;
    //         EInvoiceEntries.Validate("IGST Amount", IGST_);
    //         EInvoiceEntries.Validate("CGST Amount", CGST_);
    //         EInvoiceEntries.Validate("SGST Amount", SGST_);
    //         TcsAmount := 0;
    //         SalesInvoiceLine.Reset;
    //         SalesInvoiceLine.SetRange("Document No.", DocNo);
    //         SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesInvoiceLine.FindFirst then
    //             repeat
    //                 Line_Disc += SalesInvoiceLine."Line Discount Amount";
    //                 OtherCharg_ += 0;
    //             until SalesInvoiceLine.Next = 0;
    //         SalesInvoiceLine.Reset;
    //         SalesInvoiceLine.SetRange("Document No.", DocNo);
    //         SalesInvoiceLine.SetFilter("No.", '%1', GSTRegistrationNos."PP Round Off Account No");
    //         SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesInvoiceLine.FindFirst then
    //             repeat
    //                 RoundOff_ += SalesInvoiceLine."Line Amount";
    //             until SalesInvoiceLine.Next = 0;
    //         TcsAmount := 0;
    //         TcsEntry.Reset();
    //         TCSEntry.SetRange("Document No.", SalesInvoiceHeader."No.");
    //         TCSEntry.CalcSums("TCS Amount");
    //         TcsAmount := TCSEntry."TCS Amount";
    //         SalesInvoiceLine.Reset;
    //         SalesInvoiceLine.SetRange("Document No.", DocNo);
    //         //SalesInvoiceLine.SETFILTER("No.",'%1',GSTRegistrationNos."TCS Account No");
    //         SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesInvoiceLine.FindFirst then
    //             repeat
    //                 if (StrPos(GSTRegistrationNos."PP TCS Account No", SalesInvoiceLine."No.") > 0) and (SalesInvoiceLine.Type = SalesInvoiceLine.Type::"G/L Account") then begin
    //                     TcsGLAccountAmt += SalesInvoiceLine."Line Amount";
    //                 end;
    //             until SalesInvoiceLine.Next = 0;
    //         SalesInvoiceHeader.CalcFields(Amount);
    //         EInvoiceEntries.Validate("GST Base Amount", SalesInvoiceHeader.Amount + (RoundOff_ * -1) - TcsGLAccountAmt);
    //         EInvoiceEntries.Validate("Total Discount Amount", Line_Disc);
    //         EInvoiceEntries.Validate("Other Charge", OtherCharg_ + TcsAmount + TcsGLAccountAmt);
    //         EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
    //         EInvoiceEntries.Validate("Total GST Amount", TotalBaseGst);
    //         EInvoiceEntries.Validate("Nett Amount", EInvoiceEntries."GST Base Amount" + EInvoiceEntries."Total GST Amount" + EInvoiceEntries."Other Charge" + EInvoiceEntries."Round Off Amount");
    //         EInvoiceEntries.Validate(Distance, 0);
    //         EInvoiceEntries.Validate("Trans Doc Date", SalesInvoiceHeader."LR/RR Date");
    //         EInvoiceEntries.Validate("Trans Doc No", SalesInvoiceHeader."LR/RR No.");
    //         EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
    //         // EInvoiceEntries.Validate(Transporter, SalesInvoiceHeader."PP Transport No.");
    //         // if SalesInvoiceHeader."PP Transport No." = '' then
    //         //     EInvoiceEntries.Validate("Transporter Name", 'SELF');
    //         EInvoiceEntries.Validate("Vehicle No", SalesInvoiceHeader."Vehicle No.");
    //         EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."vehicle type"::Regular);
    //         EInvoiceEntries.Validate("Bill of Entry No.", SalesInvoiceHeader."Bill Of Export No.");
    //         EInvoiceEntries.Validate("Bill of Entry Date", SalesInvoiceHeader."Bill Of Export Date");
    //         EInvoiceEntries.Validate("Shipment Port Code", SalesInvoiceHeader."Shipment Method Code");
    //         EInvoiceEntries.Insert;
    //         LineNo := 10000;
    //         IsOnlyChargeGL := false;
    //         SalesInvoiceLine.Reset;
    //         SalesInvoiceLine.SetCurrentkey("Line No.");
    //         SalesInvoiceLine.SetRange("Document No.", DocNo);
    //         SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
    //         SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::Item);
    //         if SalesInvoiceLine.FindFirst then
    //             IsOnlyChargeGL := true;
    //         SalesInvoiceLine.Reset;
    //         SalesInvoiceLine.SetCurrentkey("Line No.");
    //         SalesInvoiceLine.SetRange("Document No.", DocNo);
    //         SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
    //         SalesInvoiceLine.SetFilter("No.", '<>%1&<>%2', GSTRegistrationNos."PP Round Off Account No", GSTRegistrationNos."PP TCS Account No");
    //         if SalesInvoiceLine.FindFirst then
    //             repeat
    //                 IGST_ := 0;
    //                 CGST_ := 0;
    //                 SGST_ := 0;
    //                 Cess_ := 0;
    //                 OtherCharg_ := 0;
    //                 TotalBaseGst := 0;
    //                 Line_Disc := 0;
    //                 EInvoiceLineEntries.Init;
    //                 EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Sales Invoice");
    //                 if SalesInvoiceHeader."Invoice Type" = SalesInvoiceHeader."invoice type"::"Debit Note" then
    //                     EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Debit Note")
    //                 else
    //                     EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::Invoice);
    //                 EInvoiceLineEntries.Validate("Document No.", DocNo);
    //                 EInvoiceLineEntries.Validate("Posting Date", SalesInvoiceLine."Posting Date");
    //                 EInvoiceLineEntries.Validate("Document Line No.", LineNo);
    //                 EInvoiceLineEntries.Validate(Type, SalesInvoiceLine.Type);
    //                 EInvoiceLineEntries.Validate("No.", SalesInvoiceLine."No.");
    //                 EInvoiceLineEntries.Validate(Description, SalesInvoiceLine.Description);
    //                 UnitofMeasure.Reset;
    //                 if UnitofMeasure.Get(SalesInvoiceLine."Unit of Measure Code") then
    //                     if UnitofMeasure."EInv QUC" <> '' then
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", UnitofMeasure."EInv QUC")
    //                     else
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
    //                 EInvoiceLineEntries.Validate("GST Group Code", SalesInvoiceLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate("HSN Code", SalesInvoiceLine."HSN/SAC Code");
    //                 Clear(GStGroup);
    //                 GSTGroup.Get(SalesInvoiceLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate(GST, GSTGroup." PP GST Rate");
    //                 EInvoiceLineEntries.Validate(Quantity, SalesInvoiceLine.Quantity);
    //                 EInvoiceLineEntries.Validate("Unit Price", SalesInvoiceLine."Unit Price");
    //                 EInvoiceLineEntries.Validate(Amount, SalesInvoiceLine.Amount);
    //                 EInvoiceLineEntries.Validate("Discount Amount", SalesInvoiceLine."Line Discount Amount");
    //                 DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //                 DetailedGSTLedgerEntry.SetRange("Posting Date", SalesInvoiceHeader."Posting Date");
    //                 DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //                 DetailedGSTLedgerEntry.SetRange("Document No.", SalesInvoiceHeader."No.");
    //                 DetailedGSTLedgerEntry.SetRange("Document Line No.", SalesInvoiceLine."Line No.");
    //                 if DetailedGSTLedgerEntry.FindFirst then
    //                     repeat
    //                         TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                             IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                             CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                             SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                             Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //                     until DetailedGSTLedgerEntry.Next = 0;
    //                 LoadingChargAmt := 0;
    //                 LoadingChargGStAmt := 0;
    //                 TotalBaseGst := (TotalBaseGst + LoadingChargGStAmt);
    //                 EInvoiceLineEntries.Validate("GST Amount", TotalBaseGst);
    //                 if IGST_ <> 0 then
    //                     EInvoiceLineEntries.Validate("IGST Amount", TotalBaseGst);
    //                 if CGST_ <> 0 then begin
    //                     EInvoiceLineEntries.Validate("CGST Amount", TotalBaseGst / 2);
    //                     EInvoiceLineEntries.Validate("SGST Amount", TotalBaseGst / 2);
    //                 end;
    //                 EInvoiceLineEntries.Validate("Amount to Customer", EInvoiceLineEntries.Amount + EInvoiceLineEntries."GST Amount");
    //                 EInvoiceLineEntries.Validate("Other Charge Amount", 0);
    //                 LineNo += 10000;
    //                 EInvoiceLineEntries.Insert;
    //             until SalesInvoiceLine.Next = 0;
    //     end;
    //     //Sales Credit Memo
    //     if SalesCrMemoHeader.Get(DocNo) then begin
    //         if Loc_Reg.Get(SalesCrMemoHeader."Location Code") then;
    //         if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.") then;
    //         SalesCrMemoHeader.CalcFields(Amount);
    //         EInvoiceEntries.Init;
    //         EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Cr Memo");
    //         EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"Credit Note");
    //         EInvoiceEntries.Validate("Document No.", DocNo);
    //         EInvoiceEntries.Validate("Posting Date", SalesCrMemoHeader."Posting Date");
    //         EInvoiceEntries.Validate("Location Code", SalesCrMemoHeader."Location Code");
    //         EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
    //         EInvoiceEntries.Validate("Seller Location Code", SalesCrMemoHeader."Location Code");
    //         EInvoiceEntries.Validate("Dispatch Location Code", SalesCrMemoHeader."Location Code");
    //         EInvoiceEntries.Validate("Buyer Code", SalesCrMemoHeader."Sell-to Customer No.");
    //         // if SalesCrMemoHeader."Ship-to Code" = '' then begin
    //         //     if SalesCrMemoHeader."Ship-to Name" <> '' then begin
    //         //         EInvoiceEntries.Validate("Ship Legel Name", SalesCrMemoHeader."Ship-to Name");
    //         //         EInvoiceEntries.Validate("Ship Trade Name", SalesCrMemoHeader."Ship-to Name");
    //         //         if SalesCrMemoHeader."Sell-to Customer Name" <> SalesCrMemoHeader."Ship-to Name" then
    //         //             EInvoiceEntries.Validate("Ship Address 1", SalesCrMemoHeader."Ship-to Name" + ' ' + SalesCrMemoHeader."Ship-to Address")
    //         //         else
    //         //             EInvoiceEntries.Validate("Ship Address 1", SalesCrMemoHeader."Ship-to Address");
    //         //         EInvoiceEntries.Validate("Ship Address 2", SalesCrMemoHeader."Ship-to Address 2");
    //         //         EInvoiceEntries.Validate("Ship City", SalesCrMemoHeader."Ship-to City");
    //         //         EInvoiceEntries.Validate("Ship Pin Code", SalesCrMemoHeader."Ship-to Post Code");
    //         //         if SalesCrMemoHeader."GST Ship-to State Code" <> '' then
    //         //             EInvoiceEntries.Validate("Ship State", SalesCrMemoHeader."GST Ship-to State Code")
    //         //         else
    //         //             EInvoiceEntries.Validate("Ship State", SalesCrMemoHeader."GST Bill-to State Code");
    //         //         EInvoiceEntries.Validate("Ship GST Registration No.", SalesCrMemoHeader."Ship-to GST Reg. No.");
    //         //     end else
    //         //         EInvoiceEntries.Validate("Ship Code", SalesCrMemoHeader."Ship-to Code");
    //         // end else
    //         EInvoiceEntries.Validate("Ship Code", SalesCrMemoHeader."Ship-to Code");
    //         /* EInvoiceEntries.VALIDATE("Ship Legel Name",EInvoiceEntries."Dispatch Name");
    //          EInvoiceEntries.VALIDATE("Ship Trade Name",EInvoiceEntries."Dispatch Name");
    //            EInvoiceEntries.VALIDATE("Ship Address 1",EInvoiceEntries."Dispatch Address 1");
    //          EInvoiceEntries.VALIDATE("Ship Address 2",EInvoiceEntries."Dispatch Address 2");
    //          EInvoiceEntries.VALIDATE("Ship City",EInvoiceEntries."Dispatch City");
    //          EInvoiceEntries.VALIDATE("Ship Pin Code",EInvoiceEntries."Dispatch Pin Code");
    //          EInvoiceEntries.VALIDATE("Ship State",EInvoiceEntries."Dispatch State");*/
    //         EInvoiceEntries.Validate("Transporter Id", '');
    //         EInvoiceEntries.Validate(Distance, 0);
    //         EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."Vehicle Type");
    //         EInvoiceEntries.Validate("Vehicle No", SalesInvoiceHeader."Vehicle No.");
    //         EInvoiceEntries.Validate("Trans Doc Date", 0D);
    //         EInvoiceEntries.Validate("Trans Doc No", '');
    //         EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
    //         EInvoiceEntries.Validate("GST Customer Type", SalesCrMemoHeader."GST Customer Type");
    //         EInvoiceEntries.Validate("Reverse Charge", false);
    //         EInvoiceEntries.Validate("Bill of Entry No.", SalesCrMemoHeader."Bill Of Export No.");
    //         EInvoiceEntries.Validate("Bill of Entry Date", SalesCrMemoHeader."Bill Of Export Date");
    //         EInvoiceEntries.Validate("Shipment Port Code", SalesCrMemoHeader."Shipment Method Code");
    //         DetailedGSTLedgerEntry.Reset();
    //         DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //         DetailedGSTLedgerEntry.SetRange("Posting Date", SalesCrMemoHeader."Posting Date");
    //         DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //         DetailedGSTLedgerEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
    //         if DetailedGSTLedgerEntry.FindFirst then
    //             repeat
    //                 TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                     IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                     CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                     SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                     Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //             until DetailedGSTLedgerEntry.Next = 0;
    //         EInvoiceEntries.Validate("IGST Amount", Abs(IGST_));
    //         EInvoiceEntries.Validate("CGST Amount", Abs(CGST_));
    //         EInvoiceEntries.Validate("SGST Amount", Abs(SGST_));
    //         TcsAmount := 0;
    //         SalesCrMemoLine.Reset;
    //         SalesCrMemoLine.SetRange("Document No.", DocNo);
    //         SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesCrMemoLine.FindFirst then
    //             repeat
    //                 Line_Disc += SalesCrMemoLine."Line Discount Amount";
    //             // OtherCharg_ += SalesCrMemoLine."Charges To Customer";
    //             //TcsAmount += SalesCrMemoLine."TDS/TCS Amount";
    //             until SalesCrMemoLine.Next = 0;
    //         TcsAmount := 0;
    //         TCSEntry.Reset();
    //         TCSEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
    //         TCSEntry.CalcSums("TCS Amount");
    //         TcsAmount := TCSEntry."TCS Amount";
    //         SalesCrMemoLine.Reset;
    //         SalesCrMemoLine.SetRange("Document No.", DocNo);
    //         SalesCrMemoLine.SetFilter("No.", '%1', GSTRegistrationNos."PP Round Off Account No");
    //         SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesCrMemoLine.FindFirst then
    //             repeat
    //                 RoundOff_ += SalesCrMemoLine."Line Amount";
    //             until SalesCrMemoLine.Next = 0;
    //         TcsGLAccountAmt := 0;
    //         SalesCrMemoLine.SetRange("Document No.", DocNo);
    //         //SalesCrMemoLine.SETFILTER("No.",'%1',GSTRegistrationNos."TCS Account No");
    //         SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesCrMemoLine.FindFirst then
    //             repeat
    //                 if StrPos(GSTRegistrationNos."PP TCS Account No", SalesCrMemoLine."No.") > 0 then begin
    //                     TcsGLAccountAmt += SalesCrMemoLine."Line Amount";
    //                 end;
    //             until SalesCrMemoLine.Next = 0;
    //         EInvoiceEntries.Validate("GST Base Amount", SalesCrMemoHeader.Amount + (RoundOff_ * -1) - TcsGLAccountAmt);
    //         EInvoiceEntries.Validate("Total Discount Amount", Line_Disc);
    //         EInvoiceEntries.Validate("Other Charge", OtherCharg_ + TcsAmount + TcsGLAccountAmt);
    //         EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
    //         EInvoiceEntries.Validate("Total GST Amount", Abs(TotalBaseGst));
    //         EInvoiceEntries.Validate("Nett Amount", EInvoiceEntries."GST Base Amount" + EInvoiceEntries."Total GST Amount" + EInvoiceEntries."Round Off Amount" + EInvoiceEntries."Other Charge");
    //         EInvoiceEntries.Insert;
    //         LineNo := 10000;
    //         CheckItemLine := true;
    //         SalesCrMemoLine2.Reset;
    //         SalesCrMemoLine2.SetCurrentkey("Line No.");
    //         SalesCrMemoLine2.SetRange("Document No.", DocNo);
    //         SalesCrMemoLine2.SetFilter(Quantity, '<>%1', 0);
    //         if SalesCrMemoLine2.FindFirst then
    //             repeat
    //                 if SalesCrMemoLine2.Type = SalesCrMemoLine2.Type::Item then
    //                     CheckItemLine := false;
    //             until SalesCrMemoLine2.Next = 0;
    //         SalesCrMemoLine.Reset;
    //         SalesCrMemoLine.SetCurrentkey("Line No.");
    //         SalesCrMemoLine.SetRange("Document No.", DocNo);
    //         SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         SalesCrMemoLine.SetFilter("No.", '<>%1&<>%2', GSTRegistrationNos."PP Round Off Account No", GSTRegistrationNos."PP TCS Account No");
    //         if SalesCrMemoLine.FindFirst then
    //             repeat
    //                 IGST_ := 0;
    //                 CGST_ := 0;
    //                 SGST_ := 0;
    //                 Cess_ := 0;
    //                 OtherCharg_ := 0;
    //                 TotalBaseGst := 0;
    //                 Line_Disc := 0;
    //                 EInvoiceLineEntries.Init;
    //                 EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Sales Cr Memo");
    //                 EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Credit Note");
    //                 EInvoiceLineEntries.Validate("Document No.", DocNo);
    //                 EInvoiceLineEntries.Validate("Posting Date", SalesCrMemoLine."Posting Date");
    //                 EInvoiceLineEntries.Validate("Document Line No.", LineNo);
    //                 EInvoiceLineEntries.Validate(Type, SalesCrMemoLine.Type);
    //                 EInvoiceLineEntries.Validate("No.", SalesCrMemoLine."No.");
    //                 EInvoiceLineEntries.Validate(Description, SalesCrMemoLine.Description);
    //                 EInvoiceLineEntries.Validate("GST Group Code", SalesCrMemoLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate("HSN Code", SalesCrMemoLine."HSN/SAC Code");
    //                 EInvoiceLineEntries.Validate("Unit Price", SalesCrMemoLine."Unit Price");
    //                 UnitofMeasure.Reset;
    //                 if UnitofMeasure.Get(SalesCrMemoLine."Unit of Measure Code") then
    //                     if UnitofMeasure."EInv QUC" <> '' then
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", UnitofMeasure."EInv QUC")
    //                     else
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", SalesCrMemoLine."Unit of Measure Code");
    //                 Clear(GSTGroup);
    //                 GSTGroup.Get(SalesCrMemoLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate(GST, GSTGroup." PP GST Rate");
    //                 EInvoiceLineEntries.Validate(Quantity, SalesCrMemoLine.Quantity);
    //                 EInvoiceLineEntries.Validate(Amount, SalesCrMemoLine.Amount);
    //                 EInvoiceLineEntries.Validate("Discount Amount", SalesCrMemoLine."Line Discount Amount");
    //                 DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //                 DetailedGSTLedgerEntry.SetRange("Posting Date", SalesCrMemoHeader."Posting Date");
    //                 DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //                 DetailedGSTLedgerEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
    //                 DetailedGSTLedgerEntry.SetRange("Document Line No.", SalesCrMemoLine."Line No.");
    //                 if DetailedGSTLedgerEntry.FindFirst then
    //                     repeat
    //                         TotalBaseGst := TotalBaseGst + DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                             IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                             CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                             SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                             Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //                     until DetailedGSTLedgerEntry.Next = 0;
    //                 LoadingChargAmt := 0;
    //                 LoadingChargGStAmt := 0;
    //                 TotalBaseGst := (TotalBaseGst + LoadingChargGStAmt);
    //                 EInvoiceLineEntries.Validate("GST Amount", abs(TotalBaseGst));
    //                 if IGST_ <> 0 then
    //                     EInvoiceLineEntries.Validate("IGST Amount", abs(TotalBaseGst));
    //                 if CGST_ <> 0 then begin
    //                     EInvoiceLineEntries.Validate("CGST Amount", abs(TotalBaseGst / 2));
    //                     EInvoiceLineEntries.Validate("SGST Amount", abs(TotalBaseGst / 2));
    //                 end;
    //                 EInvoiceLineEntries.Validate("Amount to Customer", EInvoiceLineEntries.Amount + EInvoiceLineEntries."GST Amount");
    //                 EInvoiceLineEntries.Validate("Other Charge Amount", 0);
    //                 LineNo += 10000;
    //                 EInvoiceLineEntries.Insert;
    //             until SalesCrMemoLine.Next = 0;
    //     end;
    //     //Transfer Shipment
    //     if TransferShipmentHeader.Get(DocNo) then begin
    //         //TransferShipmentHeader.CALCFIELDS(Amount,"Amount to Customer");
    //         Loc_Reg.Reset;
    //         Loc_To.Reset;
    //         if Loc_Reg.Get(TransferShipmentHeader."Transfer-from Code") then;
    //         if Loc_To.Get(TransferShipmentHeader."Transfer-to Code") then;
    //         //if Loc_To."GST Registration No." <> Loc_Reg."GST Registration No." then begin
    //         if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.") then;
    //         EInvoiceEntries.Init;
    //         EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Shipment");
    //         EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::Invoice);
    //         EInvoiceEntries.Validate("Document No.", DocNo);
    //         EInvoiceEntries.Validate("Posting Date", TransferShipmentHeader."Posting Date");
    //         EInvoiceEntries.Validate("Location Code", TransferShipmentHeader."Transfer-from Code");
    //         EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
    //         EInvoiceEntries.Validate("Seller Location Code", TransferShipmentHeader."Transfer-from Code");
    //         EInvoiceEntries.Validate("Dispatch Location Code", TransferShipmentHeader."Transfer-from Code");
    //         EInvoiceEntries.Validate("Buyer Code", TransferShipmentHeader."Transfer-to Code");
    //         EInvoiceEntries.Validate("Ship Code", TransferShipmentHeader."Transfer-to Code");
    //         EInvoiceEntries.Validate(EwbDocumentType, EInvoiceEntries.EwbDocumentType::"Delivery Challan");
    //         EInvoiceEntries.Validate(EwbSupplyType, EInvoiceEntries.EwbSupplyType::Outward);
    //         EInvoiceEntries.Validate(EwbSubSupplyType, EInvoiceEntries.EwbSubSupplyType::Others);
    //         EInvoiceEntries.Validate(EInvoiceEntries.EwbSubSupplyDesc, 'Stock Transfer');
    //         Loc.Reset;
    //         if Loc.Get(TransferShipmentHeader."Transfer-from Code") then begin
    //             if Loc."GST Registration No." <> '' then
    //                 EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered);
    //         end;
    //         EInvoiceEntries.Validate("Reverse Charge", false);
    //         DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //         DetailedGSTLedgerEntry.SetRange("Posting Date", TransferShipmentHeader."Posting Date");
    //         DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //         DetailedGSTLedgerEntry.SetRange("Document No.", TransferShipmentHeader."No.");
    //         if DetailedGSTLedgerEntry.FindFirst then
    //             repeat
    //                 TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                     IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                     CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                     SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                     Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //             until DetailedGSTLedgerEntry.Next = 0;
    //         TransferShipmentLine.Reset;
    //         TransferShipmentLine.SetRange("Document No.", DocNo);
    //         if TransferShipmentLine.FindFirst then
    //             repeat
    //                 OtherCharg_ += TransferShipmentLine.Amount;
    //             until TransferShipmentLine.Next = 0;
    //         EInvoiceEntries.Validate("Total Discount Amount", 0);
    //         EInvoiceEntries.Validate("IGST Amount", Abs(IGST_));
    //         EInvoiceEntries.Validate("CGST Amount", Abs(CGST_));
    //         EInvoiceEntries.Validate("SGST Amount", Abs(SGST_));
    //         EInvoiceEntries.Validate("Nett Amount", Abs(OtherCharg_ + IGST_ + CGST_ + SGST_));
    //         EInvoiceEntries.Validate("GST Base Amount", Abs(OtherCharg_));
    //         EInvoiceEntries.Validate("Other Charge", 0);
    //         EInvoiceEntries.Validate("Round Off Amount", 0);
    //         EInvoiceEntries.Validate("Total GST Amount", Abs(TotalBaseGst));
    //         EInvoiceEntries.Validate(Distance, 0);
    //         EInvoiceEntries.Validate("Trans Doc Date", TransferShipmentHeader."Posting Date");
    //         EInvoiceEntries.Validate("Trans Doc No", '');
    //         EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
    //         // EInvoiceEntries.Validate(Transporter, TransferShipmentHeader."PP Transporter Code");
    //         // if TransferShipmentHeader."PP Transporter Code" = '' then
    //         //     EInvoiceEntries.Validate("Transporter Name", 'SELF');
    //         EInvoiceEntries.Validate("Vehicle No", TransferShipmentHeader."Vehicle No.");
    //         EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."vehicle type"::Regular);
    //         EInvoiceEntries.Insert;
    //         LineNo := 10000;
    //         TransferShipmentLine.Reset;
    //         TransferShipmentLine.SetCurrentkey("Line No.");
    //         TransferShipmentLine.SetRange("Document No.", DocNo);
    //         TransferShipmentLine.SetFilter(Quantity, '<>%1', 0);
    //         if TransferShipmentLine.FindFirst then
    //             repeat
    //                 IGST_ := 0;
    //                 CGST_ := 0;
    //                 SGST_ := 0;
    //                 Cess_ := 0;
    //                 OtherCharg_ := 0;
    //                 TotalBaseGst := 0;
    //                 EInvoiceLineEntries.Init;
    //                 EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Sales Shipment");
    //                 EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::Invoice);
    //                 EInvoiceLineEntries.Validate("Document No.", DocNo);
    //                 EInvoiceLineEntries.Validate("Posting Date", TransferShipmentHeader."Posting Date");
    //                 EInvoiceLineEntries.Validate("Document Line No.", LineNo);
    //                 EInvoiceLineEntries.Validate(Type, EInvoiceLineEntries.Type::Item);
    //                 EInvoiceLineEntries.Validate("No.", TransferShipmentLine."Item No.");
    //                 if TransferShipmentLine."Item Category Code" <> '' then begin
    //                     Clear(ItemCategory);
    //                     ItemCategory.Get(TransferShipmentLine."Item Category Code");
    //                     if (TransferShipmentLine."Item Category Code" <> '') And (ItemCategory."Has Children" = true) then
    //                         EInvoiceLineEntries.Validate(Description, TransferShipmentLine.Description + ' & ' + TransferShipmentLine."Item Category Code")
    //                     else
    //                         EInvoiceLineEntries.Validate(Description, TransferShipmentLine.Description);
    //                 end else
    //                     EInvoiceLineEntries.Validate(Description, TransferShipmentLine.Description);
    //                 EInvoiceLineEntries.Validate("GST Group Code", TransferShipmentLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate("HSN Code", TransferShipmentLine."HSN/SAC Code");
    //                 EInvoiceLineEntries.Validate("Unit Price", TransferShipmentLine."Unit Price");
    //                 UnitofMeasure.Reset;
    //                 if UnitofMeasure.Get(TransferShipmentLine."Unit of Measure Code") then
    //                     if UnitofMeasure."EInv QUC" <> '' then
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", UnitofMeasure."EInv QUC")
    //                     else
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", TransferShipmentLine."Unit of Measure Code");
    //                 Clear(GSTGroup);
    //                 GSTGroup.Get(TransferShipmentLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate(GST, GSTGroup." PP GST Rate");
    //                 EInvoiceLineEntries.Validate(Quantity, TransferShipmentLine.Quantity);
    //                 EInvoiceLineEntries.Validate(Amount, TransferShipmentLine.Amount);
    //                 DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //                 DetailedGSTLedgerEntry.SetRange("Posting Date", TransferShipmentHeader."Posting Date");
    //                 DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //                 DetailedGSTLedgerEntry.SetRange("Document No.", TransferShipmentHeader."No.");
    //                 DetailedGSTLedgerEntry.SetRange("Document Line No.", TransferShipmentLine."Line No.");
    //                 if DetailedGSTLedgerEntry.FindFirst then
    //                     repeat
    //                         TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                             IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                             CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                             SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                             Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //                     until DetailedGSTLedgerEntry.Next = 0;
    //                 EInvoiceLineEntries.Validate("Discount Amount", 0);
    //                 EInvoiceLineEntries.Validate("GST Amount", Abs(TotalBaseGst));
    //                 EInvoiceLineEntries.Validate("IGST Amount", Abs(IGST_));
    //                 EInvoiceLineEntries.Validate("CGST Amount", Abs(CGST_));
    //                 EInvoiceLineEntries.Validate("SGST Amount", Abs(SGST_));
    //                 EInvoiceLineEntries.Validate("Amount to Customer", TransferShipmentLine.Amount + SGST_ + IGST_ + CGST_);
    //                 EInvoiceLineEntries.Validate("Other Charge Amount", 0);
    //                 LineNo += 10000;
    //                 EInvoiceLineEntries.Insert;
    //             until TransferShipmentLine.Next = 0;
    //         // end;
    //     end;
    //     //Purchase Return
    //     if PurchCrMemoHdr.Get(DocNo) then begin
    //         Loc_Reg.Reset;
    //         if Loc_Reg.Get(PurchCrMemoHdr."Location Code") then
    //             if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.") then;
    //         PurchCrMemoHdr.CalcFields(Amount);
    //         EInvoiceEntries.Init;
    //         EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Purchse Cr Memo");
    //         EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"Debit Note");
    //         EInvoiceEntries.Validate("Document No.", DocNo);
    //         EInvoiceEntries.Validate("Posting Date", PurchCrMemoHdr."Posting Date");
    //         EInvoiceEntries.Validate("Location Code", PurchCrMemoHdr."Location Code");
    //         EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
    //         EInvoiceEntries.Validate("Seller Location Code", PurchCrMemoHdr."Location Code");
    //         EInvoiceEntries.Validate("Dispatch Location Code", PurchCrMemoHdr."Location Code");
    //         EInvoiceEntries.Validate("Buyer Code", PurchCrMemoHdr."Buy-from Vendor No.");
    //         EInvoiceEntries.Validate("Ship Code", PurchCrMemoHdr."Ship-to Code");
    //         EInvoiceEntries.Validate("GST Customer Type", PurchCrMemoHdr."GST Vendor Type");
    //         PurchCrMemoLine.Reset;
    //         PurchCrMemoLine.SetRange("Document No.", DocNo);
    //         PurchCrMemoLine.SetRange("GST Reverse Charge", true);
    //         if PurchCrMemoLine.FindFirst then
    //             EInvoiceEntries.Validate("Reverse Charge", true)
    //         else
    //             EInvoiceEntries.Validate("Reverse Charge", false);
    //         DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //         DetailedGSTLedgerEntry.SetRange("Posting Date", PurchCrMemoHdr."Posting Date");
    //         DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Purchase);
    //         DetailedGSTLedgerEntry.SetRange("Document No.", PurchCrMemoHdr."No.");
    //         if DetailedGSTLedgerEntry.FindFirst then
    //             repeat
    //                 TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                     IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                     CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                     SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                     Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //             until DetailedGSTLedgerEntry.Next = 0;
    //         EInvoiceEntries.Validate("IGST Amount", IGST_);
    //         EInvoiceEntries.Validate("CGST Amount", CGST_);
    //         EInvoiceEntries.Validate("SGST Amount", SGST_);
    //         EInvoiceEntries.Validate("GST Base Amount", PurchCrMemoHdr.Amount);
    //         PurchCrMemoLine.Reset;
    //         PurchCrMemoLine.SetRange("Document No.", DocNo);
    //         PurchCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         if PurchCrMemoLine.FindFirst then
    //             repeat
    //                 Line_Disc += PurchCrMemoLine."Line Discount Amount";
    //             //OtherCharg_ += PurchCrMemoLine."Charges To Vendor";
    //             until PurchCrMemoLine.Next = 0;
    //         PurchCrMemoLine.Reset;
    //         PurchCrMemoLine.SetRange("Document No.", DocNo);
    //         PurchCrMemoLine.SetFilter("No.", '%1', GSTRegistrationNos."PP Round Off Account No");
    //         PurchCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         if PurchCrMemoLine.FindFirst then
    //             repeat
    //                 RoundOff_ += PurchCrMemoLine."Line Amount";
    //             until PurchCrMemoLine.Next = 0;
    //         EInvoiceEntries.Validate("GST Base Amount", PurchCrMemoHdr.Amount + (RoundOff_ * -1));
    //         EInvoiceEntries.Validate("Total Discount Amount", Line_Disc);
    //         EInvoiceEntries.Validate("Other Charge", OtherCharg_);
    //         EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
    //         EInvoiceEntries.Validate("Total GST Amount", TotalBaseGst);
    //         EInvoiceEntries.Validate(Distance, 0);
    //         EInvoiceEntries.Validate("Trans Doc Date", 0D);
    //         EInvoiceEntries.Validate("Trans Doc No", '');
    //         EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
    //         EInvoiceEntries.Validate("Transporter Id", PurchCrMemoHdr."Shipment Method Code");
    //         EInvoiceEntries.Validate("Transporter Name", '');
    //         EInvoiceEntries.Validate("Vehicle No", '');
    //         EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."vehicle type"::Regular);
    //         EInvoiceEntries.Validate("Nett Amount", EInvoiceEntries."GST Base Amount" + EInvoiceEntries."Total GST Amount" + EInvoiceEntries."Round Off Amount" + EInvoiceEntries."Other Charge");
    //         EInvoiceEntries.Insert;
    //         LineNo := 10000;
    //         PurchCrMemoLine.Reset;
    //         PurchCrMemoLine.SetCurrentkey("Line No.");
    //         PurchCrMemoLine.SetRange("Document No.", DocNo);
    //         PurchCrMemoLine.SetFilter(Quantity, '<>%1', 0);
    //         PurchCrMemoLine.SetFilter("No.", '<>%1', GSTRegistrationNos."PP Round Off Account No");
    //         if PurchCrMemoLine.FindFirst then
    //             repeat
    //                 IGST_ := 0;
    //                 CGST_ := 0;
    //                 SGST_ := 0;
    //                 Cess_ := 0;
    //                 OtherCharg_ := 0;
    //                 TotalBaseGst := 0;
    //                 EInvoiceLineEntries.Init;
    //                 EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Purchse Cr Memo");
    //                 EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Debit Note");
    //                 EInvoiceLineEntries.Validate("Document No.", DocNo);
    //                 EInvoiceLineEntries.Validate("Posting Date", PurchCrMemoLine."Posting Date");
    //                 EInvoiceLineEntries.Validate("Document Line No.", LineNo);
    //                 EInvoiceLineEntries.Validate(Type, PurchCrMemoLine.Type);
    //                 EInvoiceLineEntries.Validate("No.", PurchCrMemoLine."No.");
    //                 if PurchCrMemoLine."Item Category Code" <> '' then begin
    //                     Clear(ItemCategory);
    //                     ItemCategory.Get(PurchCrMemoLine."Item Category Code");
    //                     if (PurchCrMemoLine."Item Category Code" <> '') and (ItemCategory."Has Children" = true) then
    //                         EInvoiceLineEntries.Validate(Description, PurchCrMemoLine.Description + ' & ' + PurchCrMemoLine."Item Category Code")
    //                     else
    //                         EInvoiceLineEntries.Validate(Description, PurchCrMemoLine.Description);
    //                 end else
    //                     EInvoiceLineEntries.Validate(Description, PurchCrMemoLine.Description);
    //                 UnitofMeasure.Reset;
    //                 if UnitofMeasure.Get(PurchCrMemoLine."Unit of Measure Code") then
    //                     if UnitofMeasure."EInv QUC" <> '' then
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", UnitofMeasure."EInv QUC")
    //                     else
    //                         EInvoiceLineEntries.Validate("Unit of Measure Code", PurchCrMemoLine."Unit of Measure Code");
    //                 EInvoiceLineEntries.Validate("Unit Price", PurchCrMemoLine."Direct Unit Cost");
    //                 EInvoiceLineEntries.Validate(Quantity, PurchCrMemoLine.Quantity);
    //                 Clear(GSTGroup);
    //                 GSTGroup.Get(PurchCrMemoLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate("GST Group Code", PurchCrMemoLine."GST Group Code");
    //                 EInvoiceLineEntries.Validate("HSN Code", PurchCrMemoLine."HSN/SAC Code");
    //                 EInvoiceLineEntries.Validate(GST, GSTGroup." PP GST Rate");
    //                 EInvoiceLineEntries.Validate(Amount, PurchCrMemoLine.Amount);
    //                 EInvoiceLineEntries.Validate("Discount Amount", PurchCrMemoLine."Line Discount Amount");
    //                 DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //                 DetailedGSTLedgerEntry.SetRange("Posting Date", PurchCrMemoHdr."Posting Date");
    //                 DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Purchase);
    //                 DetailedGSTLedgerEntry.SetRange("Document No.", PurchCrMemoHdr."No.");
    //                 DetailedGSTLedgerEntry.SetRange("Document Line No.", PurchCrMemoLine."Line No.");
    //                 if DetailedGSTLedgerEntry.FindFirst then
    //                     repeat
    //                         TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                             IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                             CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                             SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                             Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //                     until DetailedGSTLedgerEntry.Next = 0;
    //                 EInvoiceLineEntries.Validate("GST Amount", TotalBaseGst);
    //                 EInvoiceLineEntries.Validate("IGST Amount", IGST_);
    //                 EInvoiceLineEntries.Validate("CGST Amount", CGST_);
    //                 EInvoiceLineEntries.Validate("SGST Amount", SGST_);
    //                 EInvoiceLineEntries.Validate("Other Charge Amount", 0);
    //                 EInvoiceLineEntries.Validate("Amount to Customer", EInvoiceLineEntries.Amount + EInvoiceLineEntries."GST Amount");
    //                 LineNo += 10000;
    //                 EInvoiceLineEntries.Insert;
    //             until PurchCrMemoLine.Next = 0;
    //     end;
    //     if SalesShipmentHeader.get(DocNo) then begin
    //         Clear(Customer_Rec);
    //         if Customer_Rec.get(SalesShipmentHeader."Sell-to Customer No.") then
    //             cust_flag := true;
    //         if Loc_Reg.Get(SalesShipmentHeader."Location Code") then;
    //         if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.") then;
    //         EInvoiceEntries.Init;
    //         EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Shipment");
    //         EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"sales shipment");
    //         EInvoiceEntries.Validate("Document No.", DocNo);
    //         EInvoiceEntries.Validate("Posting Date", SalesShipmentHeader."Posting Date");
    //         EInvoiceEntries.Validate("Location Code", SalesShipmentHeader."Location Code");
    //         EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
    //         EInvoiceEntries.Validate("Seller Location Code", SalesShipmentHeader."Location Code");
    //         EInvoiceEntries.Validate("Dispatch Location Code", SalesShipmentHeader."Location Code");
    //         EInvoiceEntries.Validate("Ship Legel Name", Customer_Rec.Name);
    //         EInvoiceEntries.Validate("Ship Trade Name", Customer_Rec.Name);
    //         EInvoiceEntries.Validate("Ship Address 1", Customer_Rec.Address);
    //         EInvoiceEntries.Validate("Ship Address 2", Customer_Rec."Address 2");
    //         EInvoiceEntries.Validate("Ship City", Customer_Rec.City);
    //         EInvoiceEntries.Validate("Ship Pin Code", Customer_Rec."Post Code");
    //         EInvoiceEntries.Validate("Ship State", Customer_Rec."State Code");
    //         EInvoiceEntries.Validate("Ship GST Registration No.", Customer_Rec."GST Registration No.");
    //         EInvoiceEntries.Validate("GST Customer Type", Customer_Rec."GST Customer Type");
    //         EInvoiceEntries.Validate("Currency Code", Customer_Rec."Currency Code");
    //         // EInvoiceEntries.Validate("Buyer Code", SalesShipmentHeader."Sell-to Customer No.");
    //         // Message('Cust:%1,"Buyer Code":%2', Customer_Rec."No.", EInvoiceEntries."Buyer Code");
    //         EInvoiceEntries.Validate("Buyer Trade Name", SalesShipmentHeader."Sell-to Customer Name");
    //         EInvoiceEntries.Validate("Buyer Address 1", SalesShipmentHeader."Sell-to Address");
    //         EInvoiceEntries.Validate("Buyer Address 2", SalesShipmentHeader."Sell-to Address 2");
    //         EInvoiceEntries.Validate("Buyer City", SalesShipmentHeader."Sell-to City");
    //         // EInvoiceEntries.Validate("Buyer Code", SalesShipmentHeader."Sell-to Post Code");
    //         EInvoiceEntries.Validate("Buyer State", SalesShipmentHeader.State);
    //         EInvoiceEntries.Validate("Buyer GST Registration No.", Customer_Rec."GST Registration No.");
    //         EInvoiceEntries.Validate("Reverse Charge", false);
    //         EInvoiceEntries.Validate(EwbDocumentType, EInvoiceEntries.EwbDocumentType::"Tax Invoice");
    //         EInvoiceEntries.Validate(EwbSupplyType, EInvoiceEntries.EwbSupplyType::Outward);
    //         EInvoiceEntries.Validate(EwbSubSupplyType, EInvoiceEntries.EwbSubSupplyType::Others);//LK
    //         EInvoiceEntries.Validate(EInvoiceEntries.EwbSubSupplyDesc, 'Export Delivery Challan');
    //         // EInvoiceEntries.Validate(r);
    //         DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //         DetailedGSTLedgerEntry.SetRange("Posting Date", SalesShipmentHeader."Posting Date");
    //         DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //         DetailedGSTLedgerEntry.SetRange("Document No.", SalesShipmentHeader."No.");
    //         if DetailedGSTLedgerEntry.FindFirst then
    //             repeat
    //                 TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                     IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                     CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                     SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                 if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                     Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //             until DetailedGSTLedgerEntry.Next = 0;
    //         EInvoiceEntries.Validate("IGST Amount", IGST_);
    //         EInvoiceEntries.Validate("CGST Amount", CGST_);
    //         EInvoiceEntries.Validate("SGST Amount", SGST_);
    //         TcsAmount := 0;
    //         SalesShipmentLine.Reset;
    //         SalesShipmentLine.SetRange("Document No.", DocNo);
    //         SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesShipmentLine.FindFirst then
    //             repeat
    //                 Line_Disc += 0;
    //                 OtherCharg_ += 0;
    //             until SalesShipmentLine.Next = 0;
    //         SalesShipmentLine.Reset;
    //         SalesShipmentLine.SetRange("Document No.", DocNo);
    //         SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesShipmentLine.FindFirst then
    //             repeat
    //                 RoundOff_ += 0;
    //             until SalesShipmentLine.Next = 0;
    //         TcsAmount := 0;
    //         TcsEntry.Reset();
    //         TCSEntry.SetRange("Document No.", SalesShipmentHeader."No.");
    //         TCSEntry.CalcSums("TCS Amount");
    //         TcsAmount := TCSEntry."TCS Amount";
    //         //kartik
    //         GetAmount_pre := 0;
    //         SalesShipmentLine.Reset;
    //         SalesShipmentLine.SetRange("Document No.", DocNo);
    //         if SalesShipmentLine.FindFirst() then
    //             repeat
    //                 GetAmount_pre += SalesShipmentLine."Unit Cost" * SalesShipmentLine.Quantity;
    //             until SalesShipmentLine.Next() = 0;
    //         //kartik
    //         EInvoiceEntries.Validate("GST Base Amount", GetAmount_pre + (RoundOff_ * -1) - TcsGLAccountAmt);
    //         EInvoiceEntries.Validate("Total Discount Amount", Line_Disc);
    //         EInvoiceEntries.Validate("Other Charge", OtherCharg_ + TcsAmount + TcsGLAccountAmt);
    //         EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
    //         EInvoiceEntries.Validate("Total GST Amount", TotalBaseGst);
    //         EInvoiceEntries.Validate("Nett Amount", EInvoiceEntries."GST Base Amount" + EInvoiceEntries."Total GST Amount" + EInvoiceEntries."Other Charge" + EInvoiceEntries."Round Off Amount");
    //         EInvoiceEntries.Validate(Distance, 0);
    //         EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
    //         EInvoiceEntries.Validate("Vehicle No", SalesShipmentHeader."Vehicle No.");
    //         EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."vehicle type"::Regular);
    //         EInvoiceEntries.Insert;
    //         LineNo := 10000;
    //         IsOnlyChargeGL := false;
    //         SalesShipmentLine.Reset;
    //         SalesShipmentLine.SetCurrentkey("Line No.");
    //         SalesShipmentLine.SetRange("Document No.", DocNo);
    //         SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
    //         if SalesShipmentLine.FindFirst then
    //             IsOnlyChargeGL := true;
    //         SalesShipmentLine.Reset;
    //         SalesShipmentLine.SetCurrentkey("Line No.");
    //         SalesShipmentLine.SetRange("Document No.", DocNo);
    //         SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
    //         SalesShipmentLine.SetFilter("No.", '<>%1&<>%2', GSTRegistrationNos."PP Round Off Account No", GSTRegistrationNos."PP TCS Account No");
    //         if SalesShipmentLine.FindFirst then
    //             repeat
    //                 IGST_ := 0;
    //                 CGST_ := 0;
    //                 SGST_ := 0;
    //                 Cess_ := 0;
    //                 OtherCharg_ := 0;
    //                 TotalBaseGst := 0;
    //                 Line_Disc := 0;
    //                 EInvoiceLineEntries.Init;
    //                 EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Sales Shipment");
    //                 EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Sales Shipment");
    //                 EInvoiceLineEntries.Validate("Document No.", DocNo);
    //                 EInvoiceLineEntries.Validate("Posting Date", SalesShipmentLine."Posting Date");
    //                 EInvoiceLineEntries.Validate("Document Line No.", LineNo);
    //                 EInvoiceLineEntries.Validate(Type, SalesShipmentLine.Type);
    //                 EInvoiceLineEntries.Validate("No.", SalesShipmentLine."No.");
    //                 EInvoiceLineEntries.Validate(Description, SalesShipmentLine.Description);
    //                 //kartik
    //                 Clear(Item_rec);
    //                 if Item_rec.get(SalesShipmentLine."No.") then;
    //                 //kartik
    //                 UnitofMeasure.Reset;
    //                 if UnitofMeasure.Get(Item_rec."Purch. Unit of Measure") then
    //                     EInvoiceLineEntries.Validate("Unit of Measure Code", Item_rec."Purch. Unit of Measure");
    //                 EInvoiceLineEntries.Validate("GST Group Code", SalesShipmentLine."GST Group Code");
    //                 // if Item_rec."HSN/SAC Code"
    //                 EInvoiceLineEntries.Validate("HSN Code", SalesShipmentLine."HSN/SAC Code");
    //                 Clear(GStGroup);
    //                 GSTGroup.Get(SalesShipmentLine."GST Group Code");//lk
    //                 EInvoiceLineEntries.Validate(GST, GSTGroup." PP GST Rate");
    //                 EInvoiceLineEntries.Validate(Quantity, SalesShipmentLine.Quantity);
    //                 EInvoiceLineEntries.Validate("Unit Price", SalesShipmentLine."Unit Cost");
    //                 EInvoiceLineEntries.Validate(Amount, SalesShipmentLine."Unit Cost" * SalesShipmentLine.Quantity);
    //                 EInvoiceLineEntries.Validate("Discount Amount", 0);
    //                 DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
    //                 DetailedGSTLedgerEntry.SetRange("Posting Date", SalesShipmentHeader."Posting Date");
    //                 DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
    //                 DetailedGSTLedgerEntry.SetRange("Document No.", SalesShipmentHeader."No.");
    //                 DetailedGSTLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
    //                 if DetailedGSTLedgerEntry.FindFirst then
    //                     repeat
    //                         TotalBaseGst := TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then
    //                             IGST_ := IGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then
    //                             CGST_ := CGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if (DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST') then
    //                             SGST_ := SGST_ - DetailedGSTLedgerEntry."GST Amount";
    //                         if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then
    //                             Cess_ := Cess_ - DetailedGSTLedgerEntry."GST Amount";
    //                     until DetailedGSTLedgerEntry.Next = 0;
    //                 LoadingChargAmt := 0;
    //                 LoadingChargGStAmt := 0;
    //                 TotalBaseGst := (TotalBaseGst + LoadingChargGStAmt);
    //                 EInvoiceLineEntries.Validate("GST Amount", TotalBaseGst);
    //                 if IGST_ <> 0 then
    //                     EInvoiceLineEntries.Validate("IGST Amount", TotalBaseGst);
    //                 if CGST_ <> 0 then begin
    //                     EInvoiceLineEntries.Validate("CGST Amount", TotalBaseGst / 2);
    //                     EInvoiceLineEntries.Validate("SGST Amount", TotalBaseGst / 2);
    //                 end;
    //                 EInvoiceLineEntries.Validate("Amount to Customer", EInvoiceLineEntries.Amount + EInvoiceLineEntries."GST Amount");
    //                 EInvoiceLineEntries.Validate("Other Charge Amount", 0);
    //                 LineNo += 10000;
    //                 EInvoiceLineEntries.Insert;
    //             until SalesShipmentLine.Next = 0;
    //     end;
    // end;
    procedure InsertEntry(DocNo: Code[20])
    var
        EInvoiceEntries: Record "EInvoice Header";
        EInvoiceLineEntries: Record "EInvoice Line";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        DetailedGSTLedgerEntry: Record "Detailed GST Ledger Entry";
        IGST_: Decimal;
        CGST_: Decimal;
        SGST_: Decimal;
        Cess_: Decimal;
        TotalGSTAmnt: Decimal;
        TotalBaseGst: Decimal;
        RoundOff_: Decimal;
        OtherCharg_: Decimal;
        LineNo: Integer;
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        Loc: Record Location;
        Line_Disc: Decimal;
        Vendor_LrE: Record Vendor;
        CurrFactor: Decimal;
        ExportLineDisc: Decimal;
        LineGSTBaseAmount: Decimal;
        GSTGroupCodeRec: Record "GST Group";
        TcsEntry: Record "TCS Entry";
    begin
        IGST_:=0;
        CGST_:=0;
        SGST_:=0;
        Cess_:=0;
        RoundOff_:=0;
        OtherCharg_:=0;
        TotalBaseGst:=0;
        Line_Disc:=0;
        CurrFactor:=1;
        GSTRegistrationNos.Reset;
        Loc_Reg.Reset;
        //Sales Invoice
        if SalesInvoiceHeader.Get(DocNo)then begin
            if SalesInvoiceHeader."Currency Code" <> '' then CurrFactor:=SalesInvoiceHeader."Currency Factor";
            if Loc_Reg.Get(SalesInvoiceHeader."Location Code")then;
            if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.")then;
            EInvoiceEntries.Init;
            EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Invoice");
            if SalesInvoiceHeader."Invoice Type" = SalesInvoiceHeader."invoice type"::"Debit Note" then EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"Debit Note")
            else
                EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::Invoice);
            EInvoiceEntries.Validate("Document No.", DocNo);
            EInvoiceEntries.Validate("Posting Date", SalesInvoiceHeader."Posting Date");
            EInvoiceEntries.Validate("Location Code", SalesInvoiceHeader."Location Code");
            EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
            EInvoiceEntries.Validate("Seller Location Code", SalesInvoiceHeader."Location Code");
            EInvoiceEntries.Validate("Dispatch Location Code", SalesInvoiceHeader."Location Code");
            EInvoiceEntries.Validate("Buyer Code", SalesInvoiceHeader."Bill-to Customer No.");
            EInvoiceEntries.Validate("Ship Code", SalesInvoiceHeader."Ship-to Code");
            EInvoiceEntries.Validate("Bill of Entry No.", SalesInvoiceHeader."Bill Of Export No.");
            EInvoiceEntries.Validate("Bill of Entry Date", SalesInvoiceHeader."Bill Of Export Date");
            EInvoiceEntries.Validate("Shipment Port Code", '');
            EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."Vehicle Type");
            EInvoiceEntries.Validate("Vehicle No", SalesInvoiceHeader."Vehicle No.");
            EInvoiceEntries.Validate("Trans Doc Date", SalesInvoiceHeader."LR/RR Date");
            EInvoiceEntries.Validate("Trans Doc No", SalesInvoiceHeader."LR/RR No.");
            EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
            if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::Registered then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered)
            else if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::Export then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Export)
                else if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::"Deemed Export" then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::"Deemed Export")
                    else if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::"SEZ Development" then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::SEZ)
                        else if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::"SEZ Unit" then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::"SEZ Unit")
                            else if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::Unregistered then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Unregistered)
                                else if SalesInvoiceHeader."GST Customer Type" = SalesInvoiceHeader."gst customer type"::Exempted then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered)
                                    else
                                        EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered);
            // EInvoiceEntries.Validate("Currency Code", SalesInvoiceHeader."Currency Code");//lK
            EInvoiceEntries.Validate("Reverse Charge", false);
            DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
            DetailedGSTLedgerEntry.SetRange("Posting Date", SalesInvoiceHeader."Posting Date");
            DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
            DetailedGSTLedgerEntry.SetRange("Document No.", SalesInvoiceHeader."No.");
            if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                until DetailedGSTLedgerEntry.Next = 0;
            EInvoiceEntries.Validate("IGST Amount", IGST_);
            EInvoiceEntries.Validate("CGST Amount", CGST_);
            EInvoiceEntries.Validate("SGST Amount", SGST_);
            TcsAmount:=0;
            LineGSTBaseAmount:=0;
            ExportLineDisc:=0;
            SalesInvoiceLine.Reset;
            SalesInvoiceLine.SetRange("Document No.", DocNo);
            SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
            if SalesInvoiceLine.FindFirst then repeat LineGSTBaseAmount+=SalesInvoiceLine."VAT Base Amount";
                until SalesInvoiceLine.Next = 0;
            TcsEntry.Reset();
            TcsEntry.SetRange("Document No.", SalesInvoiceHeader."No.");
            TcsEntry.CalcSums("TCS Amount");
            TcsAmount:=TcsEntry."TCS Amount";
            SalesInvoiceLine.Reset;
            SalesInvoiceLine.SetRange("Document No.", DocNo);
            SalesInvoiceLine.SetFilter("No.", '%1', GSTRegistrationNos."PP Round Off Account No");
            SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
            if SalesInvoiceLine.FindFirst then repeat RoundOff_+=SalesInvoiceLine."Line Amount";
                until SalesInvoiceLine.Next = 0;
            EInvoiceEntries.Validate("GST Base Amount", (LineGSTBaseAmount + (RoundOff_ * -1) - ExportLineDisc) / CurrFactor);
            EInvoiceEntries.Validate("Total Discount Amount", Line_Disc / CurrFactor);
            EInvoiceEntries.Validate("Other Charge", (OtherCharg_ + TcsAmount) / CurrFactor);
            EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
            EInvoiceEntries.Validate("Total GST Amount", TotalBaseGst / CurrFactor);
            EInvoiceEntries.Validate("Nett Amount", (LineGSTBaseAmount + TotalBaseGst + TcsAmount) / CurrFactor);
            IF SalesInvoiceHeader."Invoice Type" = SalesInvoiceHeader."Invoice Type"::Export THEN EInvoiceEntries.Validate("Total Value In FCNR", SalesInvoiceHeader.Amount);
            SalesInvoiceLine.Reset;
            SalesInvoiceLine.SetCurrentkey("Line No.");
            SalesInvoiceLine.SetRange("Document No.", DocNo);
            SalesInvoiceLine.SetRange("HSN/SAC Code", '');
            SalesInvoiceLine.SetFilter("No.", '<>%1&<>%2', '', GSTRegistrationNos."PP Round Off Account No");
            if SalesInvoiceLine.FindFirst then Error('please check your hsn on line no ' + Format(SalesInvoiceLine."Line No.") + ' you cann''t generate einvoice/ewaybill without hsn.');
            EInvoiceEntries.Insert;
            LineNo:=10000;
            SalesInvoiceLine.Reset;
            SalesInvoiceLine.SetCurrentkey("Line No.");
            SalesInvoiceLine.SetRange("Document No.", DocNo);
            SalesInvoiceLine.SetFilter(Quantity, '<>%1', 0);
            SalesInvoiceLine.SetFilter("No.", '<>%1', GSTRegistrationNos."PP Round Off Account No");
            if SalesInvoiceLine.FindFirst then repeat IGST_:=0;
                    CGST_:=0;
                    SGST_:=0;
                    Cess_:=0;
                    OtherCharg_:=0;
                    TotalBaseGst:=0;
                    Line_Disc:=0;
                    EInvoiceLineEntries.INIT;
                    EInvoiceLineEntries.VALIDATE("Entry Type", EInvoiceLineEntries."Entry Type"::"Sales Invoice");
                    IF SalesInvoiceHeader."Invoice Type" = SalesInvoiceHeader."Invoice Type"::"Debit Note" THEN EInvoiceLineEntries.VALIDATE("Document Type", EInvoiceLineEntries."Document Type"::"Debit Note")
                    ELSE
                        EInvoiceLineEntries.VALIDATE("Document Type", EInvoiceLineEntries."Document Type"::Invoice);
                    EInvoiceLineEntries.VALIDATE("Document No.", DocNo);
                    EInvoiceLineEntries.VALIDATE("Posting Date", SalesInvoiceLine."Posting Date");
                    EInvoiceLineEntries.VALIDATE("Document Line No.", LineNo);
                    EInvoiceLineEntries.VALIDATE(Type, SalesInvoiceLine.Type);
                    EInvoiceLineEntries.VALIDATE("No.", SalesInvoiceLine."No.");
                    EInvoiceLineEntries.VALIDATE(Description, SalesInvoiceLine.Description);
                    IF SalesInvoiceLine."Unit of Measure Code" <> '' THEN BEGIN
                        UOM.RESET;
                        UOM.GET(SalesInvoiceLine."Unit of Measure Code");
                        IF UOM."EInv QUC" <> '' THEN EInvoiceLineEntries.VALIDATE("Unit of Measure Code", UOM."EInv QUC")
                        ELSE
                            EInvoiceLineEntries.VALIDATE("Unit of Measure Code", SalesInvoiceLine."Unit of Measure Code");
                    END
                    ELSE
                        EInvoiceLineEntries.VALIDATE("Unit of Measure Code", 'Nos');
                    EInvoiceLineEntries.VALIDATE("GST Group Code", SalesInvoiceLine."GST Group Code");
                    EInvoiceLineEntries.VALIDATE("HSN Code", SalesInvoiceLine."HSN/SAC Code");
                    EInvoiceLineEntries.VALIDATE("Unit Price", SalesInvoiceLine."Unit Price" / CurrFactor);
                    Clear(GSTGroupCodeRec);
                    GSTGroupCodeRec.Get(SalesInvoiceLine."GST Group Code");
                    EInvoiceLineEntries.VALIDATE(GST, GSTGroupCodeRec." PP GST Rate");
                    EInvoiceLineEntries.VALIDATE(Quantity, SalesInvoiceLine.Quantity);
                    IF SalesInvoiceLine."Line Discount %" = 100 THEN EInvoiceLineEntries.VALIDATE(Amount, SalesInvoiceLine."Line Discount Amount" / CurrFactor)
                    ELSE
                        EInvoiceLineEntries.VALIDATE(Amount, (SalesInvoiceLine."VAT Base Amount" + SalesInvoiceLine."Line Discount Amount" + SalesInvoiceLine."Inv. Discount Amount") / CurrFactor);
                    EInvoiceLineEntries.VALIDATE("Discount Amount", (SalesInvoiceLine."Line Discount Amount" + SalesInvoiceLine."Inv. Discount Amount") / CurrFactor);
                    DetailedGSTLedgerEntry.SETRANGE("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
                    DetailedGSTLedgerEntry.SETRANGE("Posting Date", SalesInvoiceHeader."Posting Date");
                    DetailedGSTLedgerEntry.SETRANGE("Transaction Type", DetailedGSTLedgerEntry."Transaction Type"::Sales);
                    DetailedGSTLedgerEntry.SETRANGE("Document No.", SalesInvoiceHeader."No.");
                    DetailedGSTLedgerEntry.SETRANGE("Document Line No.", SalesInvoiceLine."Line No.");
                    IF DetailedGSTLedgerEntry.FINDFIRST THEN REPEAT TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'IGST' THEN IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'CGST' THEN CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                            IF(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') OR (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')THEN SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'Cess' THEN Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                        UNTIL DetailedGSTLedgerEntry.NEXT = 0;
                    EInvoiceLineEntries.VALIDATE("GST Amount", TotalBaseGst);
                    EInvoiceLineEntries.VALIDATE("IGST Amount", IGST_);
                    EInvoiceLineEntries.VALIDATE("CGST Amount", CGST_);
                    EInvoiceLineEntries.VALIDATE("SGST Amount", SGST_);
                    EInvoiceLineEntries.VALIDATE("Other Charge Amount", 0);
                    EInvoiceLineEntries.VALIDATE("Amount to Customer", ((SalesInvoiceLine."Amount Including VAT") / CurrFactor) + TotalBaseGst);
                    LineNo+=10000;
                    EInvoiceLineEntries.INSERT;
                until SalesInvoiceLine.Next = 0;
        end;
        //Sales Credit Memo
        if SalesCrMemoHeader.Get(DocNo)then begin
            if SalesCrMemoHeader."Currency Code" <> '' then CurrFactor:=SalesCrMemoHeader."Currency Factor";
            if Loc_Reg.Get(SalesCrMemoHeader."Location Code")then;
            if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.")then;
            // SalesCrMemoHeader.CalcFields(Amount, "Amount to Customer");
            SalesCrMemoHeader.TestField("Nature of Supply", SalesCrMemoHeader."nature of supply"::B2B);
            EInvoiceEntries.Init;
            EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Cr Memo");
            EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"Credit Note");
            EInvoiceEntries.Validate("Document No.", DocNo);
            EInvoiceEntries.Validate("Posting Date", SalesCrMemoHeader."Posting Date");
            EInvoiceEntries.Validate("Location Code", SalesCrMemoHeader."Location Code");
            EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
            EInvoiceEntries.Validate("Seller Location Code", SalesCrMemoHeader."Location Code");
            EInvoiceEntries.Validate("Dispatch Location Code", SalesCrMemoHeader."Location Code");
            if SalesCrMemoHeader."Sell-to Customer No." <> SalesCrMemoHeader."Bill-to Customer No." then EInvoiceEntries.Validate("Buyer Code", SalesCrMemoHeader."Bill-to Customer No.")
            else
                EInvoiceEntries.Validate("Buyer Code", SalesCrMemoHeader."Sell-to Customer No.");
            EInvoiceEntries.Validate("Ship Code", SalesCrMemoHeader."Ship-to Code");
            EInvoiceEntries.Validate(Transporter, '');
            EInvoiceEntries.Validate("Bill of Entry Date", SalesCrMemoHeader."Bill Of Export Date");
            EInvoiceEntries.Validate("Bill of Entry No.", SalesCrMemoHeader."Bill Of Export No.");
            EInvoiceEntries.Validate(Distance, Dis_);
            EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."Vehicle Type");
            EInvoiceEntries.Validate("Vehicle No", '');
            EInvoiceEntries.Validate("Trans Doc Date", 0D);
            EInvoiceEntries.Validate("Trans Doc No", '');
            EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
            EInvoiceEntries.Validate(Transporter, '');
            if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::Registered then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered)
            else if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::Export then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Export)
                else if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::"Deemed Export" then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::"Deemed Export")
                    else if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::"SEZ Development" then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::SEZ)
                        else if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::"SEZ Unit" then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::"SEZ Unit")
                            else if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::Unregistered then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Unregistered)
                                else if SalesCrMemoHeader."GST Customer Type" = SalesCrMemoHeader."gst customer type"::Exempted then EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered)
                                    else
                                        EInvoiceEntries.Validate("GST Customer Type", EInvoiceEntries."gst customer type"::Registered);
            EInvoiceEntries.Validate("Reverse Charge", false);
            DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
            DetailedGSTLedgerEntry.SetRange("Posting Date", SalesCrMemoHeader."Posting Date");
            DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
            DetailedGSTLedgerEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
            if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                until DetailedGSTLedgerEntry.Next = 0;
            EInvoiceEntries.Validate("IGST Amount", Abs(IGST_));
            EInvoiceEntries.Validate("CGST Amount", Abs(CGST_));
            EInvoiceEntries.Validate("SGST Amount", Abs(SGST_));
            TcsAmount:=0;
            SalesCrMemoLine.Reset;
            SalesCrMemoLine.SetRange("Document No.", DocNo);
            SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            if SalesCrMemoLine.FindFirst then repeat LineGSTBaseAmount+=SalesCrMemoLine."VAT Base Amount";
                until SalesCrMemoLine.Next = 0;
            SalesCrMemoLine.Reset;
            SalesCrMemoLine.SetRange("Document No.", DocNo);
            SalesCrMemoLine.SetFilter("No.", '%1', GSTRegistrationNos."PP Round Off Account No");
            SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            if SalesCrMemoLine.FindFirst then repeat RoundOff_+=SalesCrMemoLine."Line Amount";
                until SalesCrMemoLine.Next = 0;
            EInvoiceEntries.Validate("GST Base Amount", (LineGSTBaseAmount + (RoundOff_ * -1)) / CurrFactor);
            EInvoiceEntries.Validate("Total Discount Amount", Line_Disc / CurrFactor);
            EInvoiceEntries.Validate("Other Charge", (OtherCharg_ + TcsAmount) / CurrFactor);
            EInvoiceEntries.Validate("Round Off Amount", RoundOff_ / CurrFactor);
            EInvoiceEntries.Validate("Total GST Amount", Abs(TotalBaseGst));
            EInvoiceEntries.Validate("Nett Amount", (LineGSTBaseAmount / CurrFactor) + Abs(TotalBaseGst));
            SalesCrMemoLine.Reset;
            SalesCrMemoLine.SetCurrentkey("Line No.");
            SalesCrMemoLine.SetRange("Document No.", DocNo);
            SalesCrMemoLine.SetRange("HSN/SAC Code", '');
            SalesCrMemoLine.SetFilter("No.", '<>%1&<>%2', '', GSTRegistrationNos."PP Round Off Account No");
            if SalesCrMemoLine.FindFirst then Error('please check your hsn on line no ' + Format(SalesCrMemoLine."Line No.") + ' you cann''t generate einvoice/ewaybill without hsn.');
            EInvoiceEntries.Insert;
            LineNo:=10000;
            SalesCrMemoLine.Reset;
            SalesCrMemoLine.SetCurrentkey("Line No.");
            SalesCrMemoLine.SetRange("Document No.", DocNo);
            SalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            SalesCrMemoLine.SetFilter("No.", '<>%1', GSTRegistrationNos."PP Round Off Account No");
            if SalesCrMemoLine.FindFirst then repeat IGST_:=0;
                    CGST_:=0;
                    SGST_:=0;
                    Cess_:=0;
                    OtherCharg_:=0;
                    TotalBaseGst:=0;
                    Line_Disc:=0;
                    EInvoiceLineEntries.Init;
                    EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Sales Cr Memo");
                    EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Credit Note");
                    EInvoiceLineEntries.Validate("Document No.", DocNo);
                    EInvoiceLineEntries.Validate("Posting Date", SalesCrMemoLine."Posting Date");
                    EInvoiceLineEntries.Validate("Document Line No.", LineNo);
                    EInvoiceLineEntries.Validate(Type, SalesCrMemoLine.Type);
                    EInvoiceLineEntries.Validate("No.", SalesCrMemoLine."No.");
                    EInvoiceLineEntries.Validate(Description, SalesCrMemoLine."Description 2");
                    if not HSNSAC.Get(SalesCrMemoLine."GST Group Code", SalesCrMemoLine."HSN/SAC Code")then Error('Please check the HSN Code /GST Group Code in this  Doc No. ' + DocNo);
                    EInvoiceLineEntries.Validate("GST Group Code", SalesCrMemoLine."GST Group Code");
                    EInvoiceLineEntries.Validate("HSN Code", SalesCrMemoLine."HSN/SAC Code");
                    EInvoiceLineEntries.Validate("Unit Price", SalesCrMemoLine."Unit Price" / CurrFactor);
                    if SalesCrMemoLine."Unit of Measure Code" <> '' then begin
                        UOM.Reset;
                        UOM.Get(SalesCrMemoLine."Unit of Measure Code");
                        if UOM."EInv QUC" <> '' then EInvoiceLineEntries.Validate("Unit of Measure Code", UOM."EInv QUC")
                        else
                            EInvoiceLineEntries.Validate("Unit of Measure Code", SalesCrMemoLine."Unit of Measure Code");
                    end
                    else
                        EInvoiceLineEntries.Validate("Unit of Measure Code", 'Nos');
                    Clear(GSTGroupCodeRec);
                    GSTGroupCodeRec.Get(SalesCrMemoLine."GST Group Code");
                    EInvoiceLineEntries.VALIDATE(GST, GSTGroupCodeRec." PP GST Rate");
                    EInvoiceLineEntries.Validate(Quantity, SalesCrMemoLine.Quantity);
                    if SalesCrMemoLine."Line Discount %" = 100 then EInvoiceLineEntries.Validate(Amount, SalesCrMemoLine."Line Discount Amount" / CurrFactor)
                    else
                        EInvoiceLineEntries.Validate(Amount, (SalesCrMemoLine."VAT Base Amount" + SalesCrMemoLine."Line Discount Amount" + SalesCrMemoLine."Inv. Discount Amount") / CurrFactor);
                    EInvoiceLineEntries.Validate("Discount Amount", (SalesCrMemoLine."Line Discount Amount" + SalesCrMemoLine."Inv. Discount Amount") / CurrFactor);
                    DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
                    DetailedGSTLedgerEntry.SetRange("Posting Date", SalesCrMemoHeader."Posting Date");
                    DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
                    DetailedGSTLedgerEntry.SetRange("Document No.", SalesCrMemoHeader."No.");
                    DetailedGSTLedgerEntry.SetRange("Document Line No.", SalesCrMemoLine."Line No.");
                    if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                        until DetailedGSTLedgerEntry.Next = 0;
                    EInvoiceLineEntries.Validate("GST Amount", Abs(TotalBaseGst));
                    EInvoiceLineEntries.Validate("IGST Amount", Abs(IGST_));
                    EInvoiceLineEntries.Validate("CGST Amount", Abs(CGST_));
                    EInvoiceLineEntries.Validate("SGST Amount", Abs(SGST_));
                    EInvoiceLineEntries.Validate("Other Charge Amount", 0);
                    EInvoiceLineEntries.Validate("Amount to Customer", ((SalesCrMemoLine."Amount Including VAT") / CurrFactor) + Abs(TotalBaseGst));
                    LineNo+=10000;
                    EInvoiceLineEntries.Insert;
                until SalesCrMemoLine.Next = 0;
        end;
        //Transfer Shipment
        IF TransferShipmentHeader.GET(DocNo)THEN BEGIN
            Loc_Reg.RESET;
            Loc_To.RESET;
            IF Loc_Reg.GET(TransferShipmentHeader."Transfer-from Code")THEN;
            IF Loc_To.GET(TransferShipmentHeader."Transfer-to Code")THEN;
            IF GSTRegistrationNos.GET(Loc_Reg."GST Registration No.")THEN;
            EInvoiceEntries.INIT;
            EInvoiceEntries.VALIDATE("Entry Type", EInvoiceEntries."Entry Type"::"Sales Shipment");
            EInvoiceEntries.VALIDATE("Document Type", EInvoiceEntries."Document Type"::Invoice);
            EInvoiceEntries.VALIDATE("Document No.", DocNo);
            EInvoiceEntries.VALIDATE("Posting Date", TransferShipmentHeader."Posting Date");
            EInvoiceEntries.VALIDATE("Location Code", TransferShipmentHeader."Transfer-from Code");
            EInvoiceEntries.VALIDATE("Location GST Reg No", Loc_Reg."GST Registration No.");
            EInvoiceEntries.VALIDATE("Seller Location Code", TransferShipmentHeader."Transfer-from Code");
            EInvoiceEntries.VALIDATE("Dispatch Location Code", TransferShipmentHeader."Transfer-from Code");
            EInvoiceEntries.VALIDATE("Ship Code", TransferShipmentHeader."Transfer-to Code");
            EInvoiceEntries.VALIDATE("Buyer Code", TransferShipmentHeader."Transfer-to Code");
            Loc.RESET;
            IF Loc.GET(TransferShipmentHeader."Transfer-from Code")THEN BEGIN
                IF Loc."GST Registration No." <> '' THEN EInvoiceEntries.VALIDATE("GST Customer Type", EInvoiceEntries."GST Customer Type"::Registered);
            END;
            EInvoiceEntries.VALIDATE("Reverse Charge", FALSE);
            DetailedGSTLedgerEntry.SETRANGE("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
            DetailedGSTLedgerEntry.SETRANGE("Posting Date", TransferShipmentHeader."Posting Date");
            DetailedGSTLedgerEntry.SETRANGE("Transaction Type", DetailedGSTLedgerEntry."Transaction Type"::Sales);
            DetailedGSTLedgerEntry.SETRANGE("Document No.", TransferShipmentHeader."No.");
            IF DetailedGSTLedgerEntry.FINDFIRST THEN REPEAT TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                    IF DetailedGSTLedgerEntry."GST Component Code" = 'IGST' THEN IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                    IF DetailedGSTLedgerEntry."GST Component Code" = 'CGST' THEN CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                    IF(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') OR (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')THEN SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                    IF DetailedGSTLedgerEntry."GST Component Code" = 'Cess' THEN Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                UNTIL DetailedGSTLedgerEntry.NEXT = 0;
            TransferShipmentLine.RESET;
            TransferShipmentLine.SETRANGE("Document No.", DocNo);
            IF TransferShipmentLine.FINDFIRST THEN REPEAT OtherCharg_+=TransferShipmentLine.Amount;
                UNTIL TransferShipmentLine.NEXT = 0;
            EInvoiceEntries.VALIDATE("Total Discount Amount", 0);
            EInvoiceEntries.VALIDATE("IGST Amount", IGST_);
            EInvoiceEntries.VALIDATE("CGST Amount", CGST_);
            EInvoiceEntries.VALIDATE("SGST Amount", SGST_);
            EInvoiceEntries.VALIDATE("Nett Amount", OtherCharg_ + IGST_ + CGST_ + SGST_);
            EInvoiceEntries.VALIDATE("GST Base Amount", OtherCharg_);
            EInvoiceEntries.VALIDATE("Other Charge", 0);
            EInvoiceEntries.VALIDATE("Round Off Amount", 0);
            EInvoiceEntries.VALIDATE("Total GST Amount", TotalBaseGst);
            EInvoiceEntries.VALIDATE(Distance, 0);
            EInvoiceEntries.VALIDATE("Trans Doc Date", 0D);
            EInvoiceEntries.VALIDATE("Trans Doc No", '');
            EInvoiceEntries.VALIDATE("Trans Mode", EInvoiceEntries."Trans Mode"::Road);
            EInvoiceEntries.VALIDATE("Transporter Id", PurchCrMemoHdr."Shipment Method Code");
            EInvoiceEntries.VALIDATE("Transporter Name", '');
            EInvoiceEntries.VALIDATE("Vehicle No", '');
            EInvoiceEntries.VALIDATE("Vehicle Type", EInvoiceEntries."Vehicle Type"::Regular);
            TransferShipmentLine.RESET;
            TransferShipmentLine.SETCURRENTKEY("Line No.");
            TransferShipmentLine.SETRANGE("Document No.", DocNo);
            TransferShipmentLine.SETRANGE("HSN/SAC Code", '');
            TransferShipmentLine.SETFILTER("Item No.", '<>%1', '');
            IF TransferShipmentLine.FINDFIRST THEN ERROR('please check your hsn on line no ' + FORMAT(TransferShipmentLine."Line No.") + ' you cann''t generate einvoice/ewaybill without hsn.');
            EInvoiceEntries.INSERT;
            LineNo:=10000;
            TransferShipmentLine.RESET;
            TransferShipmentLine.SETCURRENTKEY("Line No.");
            TransferShipmentLine.SETRANGE("Document No.", DocNo);
            TransferShipmentLine.SETFILTER(Quantity, '<>%1', 0);
            IF TransferShipmentLine.FINDFIRST THEN REPEAT IGST_:=0;
                    CGST_:=0;
                    SGST_:=0;
                    Cess_:=0;
                    OtherCharg_:=0;
                    TotalBaseGst:=0;
                    EInvoiceLineEntries.INIT;
                    EInvoiceLineEntries.VALIDATE("Entry Type", EInvoiceLineEntries."Entry Type"::"Sales Shipment");
                    EInvoiceLineEntries.VALIDATE("Document Type", EInvoiceLineEntries."Document Type"::Invoice);
                    EInvoiceLineEntries.VALIDATE("Document No.", DocNo);
                    EInvoiceLineEntries.VALIDATE("Posting Date", TransferShipmentHeader."Posting Date");
                    EInvoiceLineEntries.VALIDATE("Document Line No.", LineNo);
                    EInvoiceLineEntries.VALIDATE(Type, EInvoiceLineEntries.Type::Item);
                    EInvoiceLineEntries.VALIDATE("No.", TransferShipmentLine."Item No.");
                    EInvoiceLineEntries.VALIDATE(Description, TransferShipmentLine.Description);
                    EInvoiceLineEntries.VALIDATE("GST Group Code", TransferShipmentLine."GST Group Code");
                    EInvoiceLineEntries.VALIDATE("HSN Code", TransferShipmentLine."HSN/SAC Code");
                    EInvoiceLineEntries.VALIDATE("Unit Price", TransferShipmentLine."Unit Price");
                    IF TransferShipmentLine."Unit of Measure Code" <> '' THEN BEGIN
                        UOM.RESET;
                        UOM.GET(TransferShipmentLine."Unit of Measure Code");
                        IF UOM."EInv QUC" <> '' THEN EInvoiceLineEntries.VALIDATE("Unit of Measure Code", UOM."EInv QUC")
                        ELSE
                            EInvoiceLineEntries.VALIDATE("Unit of Measure Code", TransferShipmentLine."Unit of Measure Code");
                    END
                    ELSE
                        EInvoiceLineEntries.VALIDATE("Unit of Measure Code", 'Nos');
                    Clear(GSTGroupCodeRec);
                    GSTGroupCodeRec.Get(TransferShipmentLine."GST Group Code");
                    EInvoiceLineEntries.VALIDATE(GST, GSTGroupCodeRec." PP GST Rate");
                    EInvoiceLineEntries.VALIDATE(Quantity, TransferShipmentLine.Quantity);
                    EInvoiceLineEntries.VALIDATE(Amount, TransferShipmentLine.Amount);
                    DetailedGSTLedgerEntry.SETRANGE("Entry Type", DetailedGSTLedgerEntry."Entry Type"::"Initial Entry");
                    DetailedGSTLedgerEntry.SETRANGE("Posting Date", TransferShipmentHeader."Posting Date");
                    DetailedGSTLedgerEntry.SETRANGE("Transaction Type", DetailedGSTLedgerEntry."Transaction Type"::Sales);
                    DetailedGSTLedgerEntry.SETRANGE("Document No.", TransferShipmentHeader."No.");
                    DetailedGSTLedgerEntry.SETRANGE("Document Line No.", TransferShipmentLine."Line No.");
                    IF DetailedGSTLedgerEntry.FINDFIRST THEN REPEAT TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'IGST' THEN IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'CGST' THEN CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                            IF(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') OR (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')THEN SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                            IF DetailedGSTLedgerEntry."GST Component Code" = 'Cess' THEN Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                        UNTIL DetailedGSTLedgerEntry.NEXT = 0;
                    EInvoiceLineEntries.VALIDATE("Discount Amount", 0);
                    EInvoiceLineEntries.VALIDATE("GST Amount", TotalBaseGst);
                    EInvoiceLineEntries.VALIDATE("IGST Amount", IGST_);
                    EInvoiceLineEntries.VALIDATE("CGST Amount", CGST_);
                    EInvoiceLineEntries.VALIDATE("SGST Amount", SGST_);
                    EInvoiceLineEntries.VALIDATE("Amount to Customer", TransferShipmentLine.Amount + SGST_ + IGST_ + CGST_);
                    EInvoiceLineEntries.VALIDATE("Other Charge Amount", 0);
                    LineNo+=10000;
                    EInvoiceLineEntries.INSERT;
                UNTIL TransferShipmentLine.NEXT = 0;
        END;
        //Purchase Return
        if PurchCrMemoHdr.Get(DocNo)then begin
            Loc_Reg.Reset;
            if Loc_Reg.Get(PurchCrMemoHdr."Location Code")then if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.")then;
            PurchCrMemoHdr.TestField("Nature of Supply", PurchCrMemoHdr."nature of supply"::B2B);
            EInvoiceEntries.Init;
            EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Purchse Cr Memo");
            EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"Debit Note");
            EInvoiceEntries.Validate("Document No.", DocNo);
            EInvoiceEntries.Validate("Posting Date", PurchCrMemoHdr."Posting Date");
            EInvoiceEntries.Validate("Location Code", PurchCrMemoHdr."Location Code");
            EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
            EInvoiceEntries.Validate("Seller Location Code", PurchCrMemoHdr."Location Code");
            EInvoiceEntries.Validate("Dispatch Location Code", PurchCrMemoHdr."Location Code");
            EInvoiceEntries.Validate("Buyer Code", PurchCrMemoHdr."Buy-from Vendor No.");
            EInvoiceEntries.Validate("Ship Code", PurchCrMemoHdr."Ship-to Code");
            //  EInvoiceEntries.Validate("Nett Amount", PurchCrMemoHdr."Amount to Vendor");
            EInvoiceEntries.Validate("GST Customer Type", PurchCrMemoHdr."GST Vendor Type");
            PurchCrMemoLine.Reset;
            PurchCrMemoLine.SetRange("Document No.", DocNo);
            PurchCrMemoLine.SetRange("GST Reverse Charge", true);
            if PurchCrMemoLine.FindFirst then EInvoiceEntries.Validate("Reverse Charge", true)
            else
                EInvoiceEntries.Validate("Reverse Charge", false);
            DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
            DetailedGSTLedgerEntry.SetRange("Posting Date", PurchCrMemoHdr."Posting Date");
            DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Purchase);
            DetailedGSTLedgerEntry.SetRange("Document No.", PurchCrMemoHdr."No.");
            if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                until DetailedGSTLedgerEntry.Next = 0;
            EInvoiceEntries.Validate("IGST Amount", Abs(IGST_));
            EInvoiceEntries.Validate("CGST Amount", Abs(CGST_));
            EInvoiceEntries.Validate("SGST Amount", Abs(SGST_));
            EInvoiceEntries.Validate("GST Base Amount", PurchCrMemoHdr.Amount);
            PurchCrMemoLine.Reset;
            PurchCrMemoLine.SetRange("Document No.", DocNo);
            PurchCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            if PurchCrMemoLine.FindFirst then repeat Line_Disc+=PurchCrMemoLine."Line Discount Amount";
                // OtherCharg_ += PurchCrMemoLine."Charges To Vendor";
                until PurchCrMemoLine.Next = 0;
            PurchCrMemoLine.Reset;
            PurchCrMemoLine.SetRange("Document No.", DocNo);
            PurchCrMemoLine.SetFilter("No.", '%1', GSTRegistrationNos."PP Round Off Account No");
            PurchCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            if PurchCrMemoLine.FindFirst then repeat RoundOff_+=PurchCrMemoLine."Line Amount";
                until PurchCrMemoLine.Next = 0;
            EInvoiceEntries.Validate("GST Base Amount", PurchCrMemoHdr.Amount + (RoundOff_ * -1));
            EInvoiceEntries.Validate("Total Discount Amount", Line_Disc);
            EInvoiceEntries.Validate("Other Charge", OtherCharg_);
            EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
            EInvoiceEntries.Validate("Total GST Amount", Abs(TotalBaseGst));
            EInvoiceEntries.Validate(Distance, 0);
            EInvoiceEntries.Validate("Trans Doc Date", 0D);
            EInvoiceEntries.Validate("Trans Doc No", '');
            EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
            EInvoiceEntries.Validate("Transporter Id", PurchCrMemoHdr."Shipment Method Code");
            EInvoiceEntries.Validate("Transporter Name", '');
            EInvoiceEntries.Validate("Vehicle No", '');
            EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."vehicle type"::Regular);
            PurchCrMemoLine.Reset;
            PurchCrMemoLine.SetCurrentkey("Line No.");
            PurchCrMemoLine.SetRange("Document No.", DocNo);
            PurchCrMemoLine.SetRange("HSN/SAC Code", '');
            PurchCrMemoLine.SetFilter("No.", '<>%1&<>%2', '', GSTRegistrationNos."PP Round Off Account No");
            if PurchCrMemoLine.FindFirst then Error('please check your hsn on line no ' + Format(TransferShipmentLine."Line No.") + ' you cann''t generate einvoice/ewaybill without hsn.');
            EInvoiceEntries.Insert;
            LineNo:=10000;
            PurchCrMemoLine.Reset;
            PurchCrMemoLine.SetCurrentkey("Line No.");
            PurchCrMemoLine.SetRange("Document No.", DocNo);
            PurchCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            PurchCrMemoLine.SetFilter("No.", '<>%1', GSTRegistrationNos."PP Round Off Account No");
            if PurchCrMemoLine.FindFirst then repeat IGST_:=0;
                    CGST_:=0;
                    SGST_:=0;
                    Cess_:=0;
                    OtherCharg_:=0;
                    TotalBaseGst:=0;
                    EInvoiceLineEntries.Init;
                    EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Purchse Cr Memo");
                    EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Debit Note");
                    EInvoiceLineEntries.Validate("Document No.", DocNo);
                    EInvoiceLineEntries.Validate("Posting Date", PurchCrMemoLine."Posting Date");
                    EInvoiceLineEntries.Validate("Document Line No.", LineNo);
                    EInvoiceLineEntries.Validate(Type, PurchCrMemoLine.Type);
                    EInvoiceLineEntries.Validate("No.", PurchCrMemoLine."No.");
                    EInvoiceLineEntries.Validate(Description, PurchCrMemoLine.Description);
                    EInvoiceLineEntries.Validate("GST Group Code", PurchCrMemoLine."GST Group Code");
                    EInvoiceLineEntries.Validate("HSN Code", PurchCrMemoLine."HSN/SAC Code");
                    if PurchCrMemoLine."Unit of Measure Code" <> '' then begin
                        UOM.Reset;
                        UOM.Get(PurchCrMemoLine."Unit of Measure Code");
                        if UOM."EInv QUC" <> '' then EInvoiceLineEntries.Validate("Unit of Measure Code", UOM."EInv QUC")
                        else
                            EInvoiceLineEntries.Validate("Unit of Measure Code", PurchCrMemoLine."Unit of Measure Code");
                    end
                    else
                        EInvoiceLineEntries.Validate("Unit of Measure Code", 'Nos');
                    EInvoiceLineEntries.Validate("Unit Price", PurchCrMemoLine."Direct Unit Cost");
                    EInvoiceLineEntries.Validate(Quantity, PurchCrMemoLine.Quantity);
                    //  EInvoiceLineEntries.Validate(GST, ROUND(PurchCrMemoLine."GST %", 1));
                    EInvoiceLineEntries.Validate(Amount, PurchCrMemoLine.Amount);
                    //EInvoiceLineEntries.Validate("Amount to Customer", PurchCrMemoLine."Amount To Vendor");
                    EInvoiceLineEntries.Validate("Discount Amount", PurchCrMemoLine."Line Discount Amount");
                    DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
                    DetailedGSTLedgerEntry.SetRange("Posting Date", PurchCrMemoHdr."Posting Date");
                    DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Purchase);
                    DetailedGSTLedgerEntry.SetRange("Document No.", PurchCrMemoHdr."No.");
                    DetailedGSTLedgerEntry.SetRange("Document Line No.", PurchCrMemoLine."Line No.");
                    if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                        until DetailedGSTLedgerEntry.Next = 0;
                    EInvoiceLineEntries.Validate("GST Amount", Abs(TotalBaseGst));
                    EInvoiceLineEntries.Validate("IGST Amount", Abs(IGST_));
                    EInvoiceLineEntries.Validate("CGST Amount", Abs(CGST_));
                    EInvoiceLineEntries.Validate("SGST Amount", Abs(SGST_));
                    LineNo+=10000;
                    EInvoiceLineEntries.Insert;
                until PurchCrMemoLine.Next = 0;
        end;
        if SalesShipmentHeader.get(DocNo)then begin
            if SalesShipmentHeader."Currency Code" <> '' then CurrFactor:=SalesShipmentHeader."Currency Factor";
            Clear(Customer_Rec);
            if Customer_Rec.get(SalesShipmentHeader."Sell-to Customer No.")then cust_flag:=true;
            if Loc_Reg.Get(SalesShipmentHeader."Location Code")then;
            if GSTRegistrationNos.Get(Loc_Reg."GST Registration No.")then;
            EInvoiceEntries.Init;
            EInvoiceEntries.Validate("Entry Type", EInvoiceEntries."entry type"::"Sales Shipment");
            EInvoiceEntries.Validate("Document Type", EInvoiceEntries."document type"::"sales shipment");
            EInvoiceEntries.Validate("Document No.", DocNo);
            EInvoiceEntries.Validate("Posting Date", SalesShipmentHeader."Posting Date");
            EInvoiceEntries.Validate("Location Code", SalesShipmentHeader."Location Code");
            EInvoiceEntries.Validate("Location GST Reg No", Loc_Reg."GST Registration No.");
            EInvoiceEntries.Validate("Seller Location Code", SalesShipmentHeader."Location Code");
            EInvoiceEntries.Validate("Dispatch Location Code", SalesShipmentHeader."Location Code");
            EInvoiceEntries.Validate("Ship Legel Name", Customer_Rec.Name);
            if SalesShipmentHeader."Ship-to Name" <> '' then begin
                EInvoiceEntries.Validate("Ship Trade Name", SalesShipmentHeader."Ship-to Name");
                EInvoiceEntries.Validate("Ship Address 1", SalesShipmentHeader."Ship-to Address");
                EInvoiceEntries.Validate("Ship Address 2", SalesShipmentHeader."Ship-to Address 2");
                EInvoiceEntries.Validate("Ship City", SalesShipmentHeader."Ship-to City");
                EInvoiceEntries.Validate("Ship Pin Code", SalesShipmentHeader."Ship-to Post Code");
            end
            else
            begin
                EInvoiceEntries.Validate("Ship Trade Name", Customer_Rec.Name);
                EInvoiceEntries.Validate("Ship Address 1", Customer_Rec.Address);
                EInvoiceEntries.Validate("Ship Address 2", Customer_Rec."Address 2");
                EInvoiceEntries.Validate("Ship City", Customer_Rec.City);
                EInvoiceEntries.Validate("Ship Pin Code", Customer_Rec."Post Code");
            end;
            EInvoiceEntries.Validate("Trans Doc No", SalesShipmentHeader."LR/RR No.");
            EInvoiceEntries.Validate("Trans Doc Date", SalesShipmentHeader."LR/RR Date");
            EInvoiceEntries.Validate("Bill of Entry Date", SalesShipmentHeader."Bill Of Export Date");
            EInvoiceEntries.Validate("Bill of Entry No.", SalesShipmentHeader."Bill Of Export No.");
            EInvoiceEntries.Validate("Transporter Name", SalesShipmentHeader."Name Of Transporter");
            EInvoiceEntries.Validate("Ship State", Customer_Rec."State Code");
            EInvoiceEntries.Validate("Ship GST Registration No.", Customer_Rec."GST Registration No.");
            EInvoiceEntries.Validate("GST Customer Type", Customer_Rec."GST Customer Type");
            // EInvoiceEntries.Validate("Currency Code", Customer_Rec."Currency Code");LK
            EInvoiceEntries.Validate("Shipment Port Code", SalesShipmentHeader."Port code");
            EInvoiceEntries.Validate("Buyer Trade Name", SalesShipmentHeader."Sell-to Customer Name");
            EInvoiceEntries.Validate("Buyer Address 1", SalesShipmentHeader."Sell-to Address");
            EInvoiceEntries.Validate("Buyer Address 2", SalesShipmentHeader."Sell-to Address 2");
            EInvoiceEntries.Validate("Buyer City", SalesShipmentHeader."Sell-to City");
            EInvoiceEntries.Validate("Buyer State", SalesShipmentHeader.State);
            EInvoiceEntries.Validate("Buyer GST Registration No.", Customer_Rec."GST Registration No.");
            EInvoiceEntries.Validate("Reverse Charge", false);
            EInvoiceEntries.Validate(EwbDocumentType, EInvoiceEntries.EwbDocumentType::"Tax Invoice");
            EInvoiceEntries.Validate(EwbSupplyType, EInvoiceEntries.EwbSupplyType::Outward);
            EInvoiceEntries.Validate(EwbSubSupplyType, EInvoiceEntries.EwbSubSupplyType::Others); //LK
            EInvoiceEntries.Validate(EInvoiceEntries.EwbSubSupplyDesc, 'Export Delivery Challan');
            DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
            DetailedGSTLedgerEntry.SetRange("Posting Date", SalesShipmentHeader."Posting Date");
            DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
            DetailedGSTLedgerEntry.SetRange("Document No.", SalesShipmentHeader."No.");
            if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                    if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                until DetailedGSTLedgerEntry.Next = 0;
            EInvoiceEntries.Validate("IGST Amount", IGST_);
            EInvoiceEntries.Validate("CGST Amount", CGST_);
            EInvoiceEntries.Validate("SGST Amount", SGST_);
            TcsAmount:=0;
            SalesShipmentLine.Reset;
            SalesShipmentLine.SetRange("Document No.", DocNo);
            SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
            if SalesShipmentLine.FindFirst then repeat Line_Disc+=0;
                    OtherCharg_+=0;
                until SalesShipmentLine.Next = 0;
            SalesShipmentLine.Reset;
            SalesShipmentLine.SetRange("Document No.", DocNo);
            SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
            if SalesShipmentLine.FindFirst then repeat RoundOff_+=0;
                until SalesShipmentLine.Next = 0;
            TcsAmount:=0;
            TcsEntry.Reset();
            TCSEntry.SetRange("Document No.", SalesShipmentHeader."No.");
            TCSEntry.CalcSums("TCS Amount");
            TcsAmount:=TCSEntry."TCS Amount";
            //kartik
            GetAmount_pre:=0;
            SalesShipmentLine.Reset;
            SalesShipmentLine.SetRange("Document No.", DocNo);
            if SalesShipmentLine.FindFirst()then repeat if CurrFactor <> 0 then GetAmount_pre+=(SalesShipmentLine."Unit Price" * SalesShipmentLine.Quantity) / CurrFactor
                    else
                        GetAmount_pre+=(SalesShipmentLine."Unit Price" * SalesShipmentLine.Quantity);
                until SalesShipmentLine.Next() = 0;
            //kartik
            EInvoiceEntries.Validate("GST Base Amount", GetAmount_pre + (RoundOff_ * -1) - TcsGLAccountAmt);
            EInvoiceEntries.Validate("Total Discount Amount", Line_Disc);
            EInvoiceEntries.Validate("Other Charge", OtherCharg_ + TcsAmount + TcsGLAccountAmt);
            EInvoiceEntries.Validate("Round Off Amount", RoundOff_);
            EInvoiceEntries.Validate("Total GST Amount", TotalBaseGst);
            EInvoiceEntries.Validate("Nett Amount", EInvoiceEntries."GST Base Amount" + EInvoiceEntries."Total GST Amount" + EInvoiceEntries."Other Charge" + EInvoiceEntries."Round Off Amount");
            EInvoiceEntries.Validate(Distance, 0);
            EInvoiceEntries.Validate("Trans Mode", EInvoiceEntries."trans mode"::Road);
            EInvoiceEntries.Validate("Vehicle No", SalesShipmentHeader."Vehicle No.");
            EInvoiceEntries.Validate("Vehicle Type", EInvoiceEntries."vehicle type"::Regular);
            EInvoiceEntries.Insert;
            LineNo:=10000;
            IsOnlyChargeGL:=false;
            SalesShipmentLine.Reset;
            SalesShipmentLine.SetCurrentkey("Line No.");
            SalesShipmentLine.SetRange("Document No.", DocNo);
            SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
            if SalesShipmentLine.FindFirst then IsOnlyChargeGL:=true;
            SalesShipmentLine.Reset;
            SalesShipmentLine.SetCurrentkey("Line No.");
            SalesShipmentLine.SetRange("Document No.", DocNo);
            SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
            SalesShipmentLine.SetFilter("No.", '<>%1&<>%2', GSTRegistrationNos."PP Round Off Account No", GSTRegistrationNos."PP TCS Account No");
            if SalesShipmentLine.FindFirst then repeat IGST_:=0;
                    CGST_:=0;
                    SGST_:=0;
                    Cess_:=0;
                    OtherCharg_:=0;
                    TotalBaseGst:=0;
                    Line_Disc:=0;
                    EInvoiceLineEntries.Init;
                    EInvoiceLineEntries.Validate("Entry Type", EInvoiceLineEntries."entry type"::"Sales Shipment");
                    EInvoiceLineEntries.Validate("Document Type", EInvoiceLineEntries."document type"::"Sales Shipment");
                    EInvoiceLineEntries.Validate("Document No.", DocNo);
                    EInvoiceLineEntries.Validate("Posting Date", SalesShipmentLine."Posting Date");
                    EInvoiceLineEntries.Validate("Document Line No.", LineNo);
                    EInvoiceLineEntries.Validate(Type, SalesShipmentLine.Type);
                    EInvoiceLineEntries.Validate("No.", SalesShipmentLine."No.");
                    EInvoiceLineEntries.Validate(Description, SalesShipmentLine.Description);
                    //kartik
                    Clear(Item_rec);
                    if Item_rec.get(SalesShipmentLine."No.")then;
                    //kartik
                    UnitofMeasure.Reset;
                    if UnitofMeasure.Get(Item_rec."Purch. Unit of Measure")then EInvoiceLineEntries.Validate("Unit of Measure Code", Item_rec."Purch. Unit of Measure");
                    EInvoiceLineEntries.Validate("GST Group Code", SalesShipmentLine."GST Group Code");
                    // if Item_rec."HSN/SAC Code"
                    EInvoiceLineEntries.Validate("HSN Code", SalesShipmentLine."HSN/SAC Code");
                    Clear(GStGroup);
                    GSTGroup.Get(SalesShipmentLine."GST Group Code"); //lk
                    EInvoiceLineEntries.Validate(GST, GSTGroup." PP GST Rate");
                    EInvoiceLineEntries.Validate(Quantity, SalesShipmentLine.Quantity);
                    EInvoiceLineEntries.Validate("Unit Price", SalesShipmentLine."Unit Price");
                    if CurrFactor <> 0 then EInvoiceLineEntries.Validate(Amount, (SalesShipmentLine."Unit Price" * SalesShipmentLine.Quantity) / CurrFactor)
                    else
                        EInvoiceLineEntries.Validate(Amount, SalesShipmentLine."Unit Price" * SalesShipmentLine.Quantity);
                    EInvoiceLineEntries.Validate("Discount Amount", 0);
                    DetailedGSTLedgerEntry.SetRange("Entry Type", DetailedGSTLedgerEntry."entry type"::"Initial Entry");
                    DetailedGSTLedgerEntry.SetRange("Posting Date", SalesShipmentHeader."Posting Date");
                    DetailedGSTLedgerEntry.SetRange("Transaction Type", DetailedGSTLedgerEntry."transaction type"::Sales);
                    DetailedGSTLedgerEntry.SetRange("Document No.", SalesShipmentHeader."No.");
                    DetailedGSTLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
                    if DetailedGSTLedgerEntry.FindFirst then repeat TotalBaseGst:=TotalBaseGst - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'IGST' then IGST_:=IGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'CGST' then CGST_:=CGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if(DetailedGSTLedgerEntry."GST Component Code" = 'SGST') or (DetailedGSTLedgerEntry."GST Component Code" = 'UTGST')then SGST_:=SGST_ - DetailedGSTLedgerEntry."GST Amount";
                            if DetailedGSTLedgerEntry."GST Component Code" = 'Cess' then Cess_:=Cess_ - DetailedGSTLedgerEntry."GST Amount";
                        until DetailedGSTLedgerEntry.Next = 0;
                    LoadingChargAmt:=0;
                    LoadingChargGStAmt:=0;
                    TotalBaseGst:=(TotalBaseGst + LoadingChargGStAmt);
                    EInvoiceLineEntries.Validate("GST Amount", TotalBaseGst);
                    if IGST_ <> 0 then EInvoiceLineEntries.Validate("IGST Amount", TotalBaseGst);
                    if CGST_ <> 0 then begin
                        EInvoiceLineEntries.Validate("CGST Amount", TotalBaseGst / 2);
                        EInvoiceLineEntries.Validate("SGST Amount", TotalBaseGst / 2);
                    end;
                    EInvoiceLineEntries.Validate("Amount to Customer", EInvoiceLineEntries.Amount + EInvoiceLineEntries."GST Amount");
                    EInvoiceLineEntries.Validate("Other Charge Amount", 0);
                    LineNo+=10000;
                    EInvoiceLineEntries.Insert;
                until SalesShipmentLine.Next = 0;
        end;
    end;
}
