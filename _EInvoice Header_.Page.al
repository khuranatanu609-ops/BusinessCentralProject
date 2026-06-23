Page 50077 "EInvoice Header"
{
    ApplicationArea = Basic, Suite;
    DeleteAllowed = false;
    Editable = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "EInvoice Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;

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
                field("Cess Amount"; Rec."Cess Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Cess Amount field.';
                }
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
                }
                field("Seller GST Registration No."; Rec."Seller GST Registration No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Seller GST Registration No. field.';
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
                field("Seller Location Code"; Rec."Seller Location Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Seller Location Code field.';
                }
                field("Seller Email"; Rec."Seller Email")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Seller Email field.';
                }
                field("Seller Phone No"; Rec."Seller Phone No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Seller Phone No field.';
                }
                field("Dispatch Location Code"; Rec."Dispatch Location Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Location Code field.';
                }
                field("Dispatch Name"; Rec."Dispatch Name")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Name field.';
                }
                field("Dispatch Address 1"; Rec."Dispatch Address 1")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Address 1 field.';
                }
                field("Dispatch Address 2"; Rec."Dispatch Address 2")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Address 2 field.';
                }
                field("Dispatch City"; Rec."Dispatch City")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch City field.';
                }
                field("Dispatch Pin Code"; Rec."Dispatch Pin Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Pin Code field.';
                }
                field("Dispatch State"; Rec."Dispatch State")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch State field.';
                }
                field("Dispatch Email"; Rec."Dispatch Email")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Email field.';
                }
                field("Dispatch Phone No"; Rec."Dispatch Phone No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Phone No field.';
                }
                field("Buyer Code"; Rec."Buyer Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Code field.';
                }
                field("Buyer GST Registration No."; Rec."Buyer GST Registration No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer GST Registration No. field.';
                }
                field("Buyer Trade Name"; Rec."Buyer Trade Name")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Trade Name field.';
                }
                field("Buyer Legel Name"; Rec."Buyer Legel Name")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Legel Name field.';
                }
                field("Buyer Address 1"; Rec."Buyer Address 1")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Address 1 field.';
                }
                field("Buyer Address 2"; Rec."Buyer Address 2")
                {
                    ApplicationArea = Basic, Suite;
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
                    ToolTip = 'Specifies the value of the Buyer Pin Code field.';
                }
                field("Buyer State"; Rec."Buyer State")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer State field.';
                }
                field("Buyer Email"; Rec."Buyer Email")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Email field.';
                }
                field("Buyer Phone No"; Rec."Buyer Phone No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Phone No field.';
                }
                field("Ship Code"; Rec."Ship Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Code field.';
                }
                field("Ship GST Registration No."; Rec."Ship GST Registration No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship GST Registration No. field.';
                }
                field("Ship Trade Name"; Rec."Ship Trade Name")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Trade Name field.';
                }
                field("Ship Legel Name"; Rec."Ship Legel Name")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Legel Name field.';
                }
                field("Ship Address 1"; Rec."Ship Address 1")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Address 1 field.';
                }
                field("Ship Address 2"; Rec."Ship Address 2")
                {
                    ApplicationArea = Basic, Suite;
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
                    ToolTip = 'Specifies the value of the Ship Pin Code field.';
                }
                field("Ship State"; Rec."Ship State")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship State field.';
                }
                field("GST Customer Type"; Rec."GST Customer Type")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the GST Customer Type field.';
                }
                field("e-Commerce Operator"; Rec."e-Commerce Operator")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the e-Commerce Operator field.';
                }
                field("Reverse Charge"; Rec."Reverse Charge")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Reverse Charge field.';
                }
                field("Ship Email"; Rec."Ship Email")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Email field.';
                }
                field("Ship Phone No"; Rec."Ship Phone No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Phone No field.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Currency Code field.';
                }
                field("Seller Country"; Rec."Seller Country")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Seller Country field.';
                }
                field("Dispatch Country"; Rec."Dispatch Country")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Dispatch Country field.';
                }
                field("Buyer Country"; Rec."Buyer Country")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Buyer Country field.';
                }
                field("Ship Country"; Rec."Ship Country")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Ship Country field.';
                }
                field("Supplier Refund Option"; Rec."Supplier Refund Option")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Supplier Refund Option field.';
                }
                field("Cess Non Advol Value"; Rec."Cess Non Advol Value")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Cess Non Advol Value field.';
                }
                field("State Cess Value"; Rec."State Cess Value")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the State Cess Value field.';
                }
                field("Total Discount Amount"; Rec."Total Discount Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Total Discount Amount field.';
                }
                field("Total Value In FCNR"; Rec."Total Value In FCNR")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Total Value In FCNR field.';
                }
                field("EwayBill Cancel Code"; Rec."EwayBill Cancel Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EwayBill Cancel Code field.';
                }
                field("EwayBill Cancel Remark"; Rec."EwayBill Cancel Remark")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the EwayBill Cancel Remark field.';
                }
                field("Location GST Reg No"; Rec."Location GST Reg No")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Location GST Reg No field.';
                }
                field(Transporter; Rec.Transporter)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Transporter field.';
                }
                field("IGST On Intra"; Rec."IGST On Intra")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the IGST On Intra field.';
                }
            }
        }
    }
    actions
    {
    }
}
