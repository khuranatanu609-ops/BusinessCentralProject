Page 50038 "EInvoice Subform"
{
    InsertAllowed = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "EInvoice Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;

                group(Control1000000098)
                {
                    ShowCaption = false;

                    field("Entry Type"; Rec."Entry Type")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        ToolTip = 'Specifies the value of the Entry Type field.';
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        ToolTip = 'Specifies the value of the Document Type field.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        ToolTip = 'Specifies the value of the Document No. field.';
                    }
                    field("Posting Date"; Rec."Posting Date")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = false;
                        ToolTip = 'Specifies the value of the Posting Date field.';
                    }
                    field("Location Code"; Rec."Location Code")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Location Code field.';
                    }
                    field("Location GST Reg No"; Rec."Location GST Reg No")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Location GST Reg No field.';
                    }
                }
                group(Statistics)
                {
                    Caption = 'Statistics';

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
                    field("Cess Amount"; Rec."Cess Amount")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Cess Amount field.';
                    }
                    field("GST Base Amount"; Rec."GST Base Amount")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the GST Base Amount field.';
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
            group("E-Way Bill Details")
            {
                Caption = 'E-Way Bill Details';

                field("Is Eway Bill Generate"; Rec."Is Eway Bill Generate")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Is Eway Bill Generate field.';
                }
                field(IsPartA; Rec.IsPartA)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the IsPartA field.';
                }
                field(Transporter; Rec.Transporter)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Transporter field.';
                }
                field("Transporter Id"; Rec."Transporter Id")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Transporter Id field.';
                }
                field("Transporter Name"; Rec."Transporter Name")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the Transporter Name field.';
                }
                field("Vehicle Type"; Rec."Vehicle Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Vehicle Type field.';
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
                field(InvTransactionType; Rec.InvTransactionType)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the InvTransactionType field.';
                }
                field(EwbDocumentType; Rec.EwbDocumentType)
                {
                    ApplicationArea = Basic, Suite;
                    //Editable = visualuser;
                    ToolTip = 'Specifies the value of the EwbDocumentType field.';
                }
                field(EwbSupplyType; Rec.EwbSupplyType)
                {
                    ApplicationArea = Basic, Suite;
                    // Editable = visualuser;
                    ToolTip = 'Specifies the value of the EwbSupplyType field.';
                }
                field(EwbSubSupplyType; Rec.EwbSubSupplyType)
                {
                    ApplicationArea = Basic, Suite;
                    // Editable = visualuser;
                    ToolTip = 'Specifies the value of the EwbSubSupplyType field.';
                }
                field(EwbSubSupplyDesc; Rec.EwbSubSupplyDesc)
                {
                    ApplicationArea = Basic, Suite;
                // Editable = visualuser;
                }
            }
            group("Seller/Dispatch Details")
            {
                Caption = 'Seller/Dispatch Details';

                group("Seller Details")
                {
                    Caption = 'Seller Details';
                    Editable = visualuser;

                    field("Seller Location Code"; Rec."Seller Location Code")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller Location Code field.';
                    }
                    field("Seller Trade Name"; Rec."Seller Trade Name")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller Trade Name field.';
                    }
                    field("Seller Legel Name"; Rec."Seller Legel Name")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller Legel Name field.';
                    }
                    field("Seller Address 1"; Rec."Seller Address 1")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller Address 1 field.';
                    }
                    field("Seller Address 2"; Rec."Seller Address 2")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller Address 2 field.';
                    }
                    field("Seller City"; Rec."Seller City")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller City field.';
                    }
                    field("Seller Pin Code"; Rec."Seller Pin Code")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller Pin Code field.';
                    }
                    field("Seller State"; Rec."Seller State")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller State field.';
                    }
                    field("Seller GST Registration No."; Rec."Seller GST Registration No.")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Seller GST Registration No. field.';
                    }
                }
                group("Dispatch Details")
                {
                    Caption = 'Dispatch Details';

                    field("Dispatch Location Code"; Rec."Dispatch Location Code")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Dispatch Location Code field.';
                    }
                    field("Dispatch Name"; Rec."Dispatch Name")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Dispatch Name field.';
                    }
                    field("Dispatch Address 1"; Rec."Dispatch Address 1")
                    {
                        ApplicationArea = Basic, Suite;
                        //Editable = visualuser;
                        ToolTip = 'Specifies the value of the Dispatch Address 1 field.';
                    }
                    field("Dispatch Address 2"; Rec."Dispatch Address 2")
                    {
                        ApplicationArea = Basic, Suite;
                        //Editable = visualuser;
                        ToolTip = 'Specifies the value of the Dispatch Address 2 field.';
                    }
                    field("Dispatch City"; Rec."Dispatch City")
                    {
                        ApplicationArea = Basic, Suite;
                        //Editable = visualuser;
                        ToolTip = 'Specifies the value of the Dispatch City field.';
                    }
                    field("Dispatch Pin Code"; Rec."Dispatch Pin Code")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Dispatch Pin Code field.';
                    }
                    field("Dispatch State"; Rec."Dispatch State")
                    {
                        ApplicationArea = Basic, Suite;
                        //Editable = visualuser;
                        ToolTip = 'Specifies the value of the Dispatch State field.';
                    }
                }
            }
            group("Buyer/Ship Details")
            {
                Caption = 'Buyer/Ship Details';

                group("Buyer Details")
                {
                    Caption = 'Buyer Details';

                    field("Buyer Code"; Rec."Buyer Code")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer Code field.';
                    }
                    field("Buyer Trade Name"; Rec."Buyer Trade Name")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer Trade Name field.';
                    }
                    field("Buyer Legel Name"; Rec."Buyer Legel Name")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer Legel Name field.';
                    }
                    field("Buyer Address 1"; Rec."Buyer Address 1")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer Address 1 field.';
                    }
                    field("Buyer Address 2"; Rec."Buyer Address 2")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer Address 2 field.';
                    }
                    field("Buyer City"; Rec."Buyer City")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Buyer City field.';
                    }
                    field("Buyer Pin Code"; Rec."Buyer Pin Code")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer Pin Code field.';
                    }
                    field("Buyer State"; Rec."Buyer State")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer State field.';
                    }
                    field("Buyer GST Registration No."; Rec."Buyer GST Registration No.")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Buyer GST Registration No. field.';
                    }
                    field("Buyer Country"; Rec."Buyer Country")
                    {
                        TableRelation = "Country Code".Code;
                        ApplicationArea = all;
                    }
                }
                group("Ship Details")
                {
                    Caption = 'Ship Details';

                    field("Ship Code"; Rec."Ship Code")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship Code field.';
                    }
                    field("Ship Trade Name"; Rec."Ship Trade Name")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship Trade Name field.';
                    }
                    field("Ship Legel Name"; Rec."Ship Legel Name")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship Legel Name field.';
                    }
                    field("Ship Address 1"; Rec."Ship Address 1")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship Address 1 field.';
                    }
                    field("Ship Address 2"; Rec."Ship Address 2")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship Address 2 field.';
                    }
                    field("Ship City"; Rec."Ship City")
                    {
                        ApplicationArea = Basic, Suite;
                        ToolTip = 'Specifies the value of the Ship City field.';
                    }
                    field("Ship Pin Code"; Rec."Ship Pin Code")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship Pin Code field.';
                    }
                    field("Ship State"; Rec."Ship State")
                    {
                        ApplicationArea = Basic, Suite;
                        // Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship State field.';
                    }
                    field("Ship GST Registration No."; Rec."Ship GST Registration No.")
                    {
                        ApplicationArea = Basic, Suite;
                        Editable = visualuser;
                        ToolTip = 'Specifies the value of the Ship GST Registration No. field.';
                    }
                }
            }
            part(Control1000000053; "EInvoice Line Entries")
            {
                Caption = 'Lines';
                SubPageLink = "Entry Type"=field("Entry Type"), "Document Type"=field("Document Type"), "Document No."=field("Document No."); //                              NavDocNo = field(NavDocNo);
                ApplicationArea = all;
            }
            group("Export Details")
            {
                Caption = 'Export Details';

                field("Bill of Entry No."; Rec."Bill of Entry No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Bill of Entry No. field.';
                }
                field("Bill of Entry Date"; Rec."Bill of Entry Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Bill of Entry Date field.';
                }
                field("Shipment Port Code"; Rec."Shipment Port Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Shipment Port Code field.';
                    TableRelation = "Port Code Master".Code;
                }
            }
            group("E-Invoice Details")
            {
                Caption = 'E-Invoice Details';
                Editable = false;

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
            }
        }
    }
    actions
    {
        area(processing)
        {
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
                    Visible = IsOnlyEwb;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Generate E-Invoice action.';

                    trigger OnAction()
                    var
                        SalesInvheader: Record "Sales Invoice Header";
                        SalesInvheader1: Record "Sales Invoice Header";
                        Customer: Record Customer;
                        SalesHeader: Record "Sales Header";
                    begin
                        if Rec."ACK No." <> '' then begin
                            if Rec.EInvCancelled = false then Error('E-Invoice Generated');
                        end;
                        if Rec."Is Eway Bill Generate" then begin
                            Rec.TestField(Rec."Vehicle No");
                            // Rec.TestField(Rec."Transporter Id");
                            // Rec.TestField(Rec."Transporter Name");
                            Rec.TestField(Rec.Distance);
                        // TESTFIELD("Trans Mode");
                        end;
                        EInvoiceEntries.Reset;
                        Clear(EInvoicePrint1);
                        EInvoiceEntries.SetRange("Entry Type", Rec."Entry Type");
                        EInvoiceEntries.SetRange("Document Type", Rec."Document Type");
                        EInvoiceEntries.SetRange("Document No.", Rec."Document No.");
                        if EInvoiceEntries.FindFirst then begin
                            EInvoicePrint1.SetTableview(EInvoiceEntries);
                            EInvoicePrint1.Run;
                        end;
                        EInvoiceManagment.GenerateEInvoiceFromBC(Rec."Document No.", Format(Rec."Document Type"), Format(Rec."Entry Type")); //KK Comment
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
                    Visible = IsOnlyEwb;
                    ToolTip = 'Executes the Cancel E-Invoice action.';

                    trigger OnAction()
                    begin
                        EInvoiceManagment.CancelEInvoiceFromBC(Rec."Document No."); //KK Comment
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
                    Visible = IsOnlyEwb;
                    ToolTip = 'Executes the Generate E-Bill By IRN No. action.';

                    trigger OnAction()
                    begin
                        IF Rec."Is Eway Bill Generate" THEN BEGIN
                            Rec.TestField(EwbDocumentType);
                            Rec.TestField(EwbSupplyType);
                            Rec.TestField(EwbSubSupplyType);
                            IF NOT Rec.IsPartA THEN BEGIN
                                Rec.TESTFIELD("Transporter Name");
                                Rec.TESTFIELD(Distance);
                                Rec.TESTFIELD("Vehicle No");
                            END;
                            EInvoiceEntries.Reset;
                            Clear(EInvoicePrint1);
                            EInvoiceEntries.SetRange("Entry Type", Rec."Entry Type");
                            EInvoiceEntries.SetRange("Document Type", Rec."Document Type");
                            EInvoiceEntries.SetRange("Document No.", Rec."Document No.");
                            if EInvoiceEntries.FindFirst then begin
                                EInvoicePrint1.SetTableview(EInvoiceEntries);
                                EInvoicePrint1.Run;
                            end;
                            EInvoiceManagment.GenerateEinvoiceByIRNNoFromBC(Rec."Document No."); // KK Comment 
                        end;
                    end;
                }
                action("Cancel E-Bill By IRN No.")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel E-Bill';
                    Ellipsis = true;
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = visualuser;
                    ToolTip = 'Executes the Cancel E-Bill By IRN No. action.';

                    trigger OnAction()
                    begin
                        EInvoiceManagment.CancelEwayBillFromBC(Rec."Document No."); //KK Comment   
                    end;
                }
                action("Gen Eway Bill For Other")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Gen Eway Bill For Other';
                    Ellipsis = true;
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Generate E-Bill. action.';

                    trigger OnAction()
                    begin
                        if(Rec."Total GST Amount" <> 0) and (Rec."Buyer GST Registration No." <> 'URP') and (Rec."IRN No." = '') and ((Rec."Entry Type" <> rec."Entry Type"::Import) AND ((Rec."Entry Type" <> Rec."Entry Type"::"Sales Shipment") AND (rec."Buyer GST Registration No." <> rec."Seller GST Registration No.")) and (rec."Entry Type" <> rec."Entry Type"::"Purchse Cr Memo"))then Error('E-Invoice is Required for generate E-Way Bill.');
                        IF Rec."Is Eway Bill Generate" THEN BEGIN
                            Rec.TestField(EwbDocumentType);
                            Rec.TestField(EwbSupplyType);
                            Rec.TestField(EwbSubSupplyType);
                            IF NOT Rec.IsPartA THEN BEGIN
                                Rec.TESTFIELD("Transporter Name");
                                Rec.TESTFIELD(Distance);
                                Rec.TESTFIELD("Vehicle No");
                            END;
                            EInvoiceEntries.Reset;
                            Clear(EwayPrint1);
                            EInvoiceEntries.SetRange("Entry Type", Rec."Entry Type");
                            EInvoiceEntries.SetRange("Document Type", Rec."Document Type");
                            EInvoiceEntries.SetRange("Document No.", Rec."Document No.");
                            if EInvoiceEntries.FindFirst then begin
                                EwayPrint1.SetTableview(EInvoiceEntries);
                                EwayPrint1.Run;
                            end;
                            IF(Rec."Eway Bill No." = '') OR (Rec."Eway Bill Cancelled")THEN EInvoiceManagment.GenerateEwaybillFromBC(Rec."Document No.", FORMAT(Rec."Document Type"), FORMAT(Rec."Entry Type")); //, Rec.NavDocNo // to be check
                        END;
                    end;
                }
            }
            group(Reports)
            {
                Caption = 'Reports';

                action("Calculate Distance")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Calculate Distance';
                    Ellipsis = true;
                    Image = Calculate;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Calculate Distance action.';

                    trigger OnAction()
                    var
                        VarDistance: Text;
                        Distance_Var: Integer;
                    begin
                        VarDistance:=EInvoiceManagment.CalculateDistanceFromBC(Rec."Location GST Reg No", Rec."Dispatch Pin Code", Rec."Ship Pin Code"); //KK Comment
                        Message(VarDistance);
                        if VarDistance <> '' then begin
                            Evaluate(Distance_Var, VarDistance);
                            Rec.Distance:=Distance_Var;
                        end;
                    end;
                }
                action("Einvoice Print")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Einvoice Print';
                    Ellipsis = true;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Einvoice Print action.';
                    Visible = IsOnlyEwb;

                    trigger OnAction()
                    var
                    begin
                        Rec.TestField(Rec."ACK No.");
                        EInvoiceEntries.Reset;
                        Clear(EInvoicePrint1);
                        EInvoiceEntries.SetRange("Entry Type", Rec."Entry Type");
                        EInvoiceEntries.SetRange("Document Type", Rec."Document Type");
                        EInvoiceEntries.SetRange("Document No.", Rec."Document No.");
                        // EInvoiceEntries.SetRange(NavDocNo, rec.NavDocNo);
                        if EInvoiceEntries.FindFirst then begin
                            EInvoicePrint1.SetTableview(EInvoiceEntries);
                            EInvoicePrint1.Run;
                        end;
                    end;
                }
                action("Eway Bill Print")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Eway Bill Print';
                    Image = Email;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Executes the Eway Bill Print action.';

                    trigger OnAction()
                    var
                        EInvoiceEntries: Record "EInvoice Header";
                        EInvoicePrint1: Report "E-Way Bill Prints";
                        CustRec: Record Customer;
                        CompInfo: Record "Company Information";
                        CompEmail: Text;
                        CompName: Text;
                        SalespersonPurchaser: Record "Salesperson/Purchaser";
                        Contact: Record Contact;
                        ContactEmail: Text;
                        EwayBillPatrh: Text;
                        LinkPath: Text;
                        Location: Record Location;
                    begin
                        Rec.TestField(Rec."Eway Bill No.");
                        EInvoiceEntries.Reset;
                        Clear(EInvoicePrint1);
                        EInvoiceEntries.SetRange("Entry Type", Rec."Entry Type");
                        EInvoiceEntries.SetRange("Document Type", Rec."Document Type");
                        EInvoiceEntries.SetRange("Document No.", Rec."Document No.");
                        // EInvoiceEntries.SetRange(NavDocNo, rec.NavDocNo);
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
        IsOnlyEwb:=true;
    end;
    trigger OnOpenPage()
    begin
        // if Rec.NavDocNo <> '' then begin
        //     Rec.SetRange(Rec.NavDocNo, Rec.NavDocNo);
        //     if not Rec.FindFirst then
        //         EInvoiceList.InsertEntry(Rec.NavDocNo);
        // end;
        if Rec."Document No." <> '' then begin
            Rec.SetRange(Rec."Document No.", Rec."Document No.");
            if not Rec.FindFirst then EInvoiceList.InsertEntry(Rec."Document No.");
        end;
        // usEr_rEc.Reset;
        // if usEr_rEc.Get(UserId) then begin
        //     if (usEr_rEc."User ID" = 'SATHYA') or (usEr_rEc."User ID" = 'NARENDER') then
        //       
        //     else
        //         visualuser := false;
        // end else
        //     visualuser := false;
        visualuser:=true end;
    var EwayPrint1: Report "E-Way Bill Prints";
    EInvoiceEntries: Record "EInvoice Header";
    EInvoicePrint1: Report "EInvoice Print";
    IsOnlyEwb: Boolean;
    SIH: Record "Sales Invoice Header";
    DgsteEntry: Record "Detailed GST Ledger Entry";
    SIL: Record "Sales Invoice Line";
    GLSetup: Record "General Ledger Setup";
    EInvoiceList: Page "EInvoice Lists";
    EInvoiceManagment: Codeunit "EInvoice Managment";
    visualuser: Boolean;
    usEr_rEc: Record "User Setup";
    editable_field: Boolean;
    UserSetup: Record "User Setup";
}
