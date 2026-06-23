report 50107 "Mandi Stock Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = '.Lalit\src\Report\50107-Mandi Stock Report.rdlc';
    Caption = 'Mandi Stock Report';
    ApplicationArea = all;

    dataset
    {
        dataitem(DailyBuyItemline; "Daily Buy Item  line")
        {
            RequestFilterFields = Date, "Vendor No.", "item No.";

            column(ActRecBag; "Act. Rec. Bag")
            {
            }
            column(Amount; Amount)
            {
            }
            column(Bag; Bag)
            {
            }
            column(Date; "Date")
            {
            }
            column(Description; Description)
            {
            }
            column(DispatchBag; "Dispatch Bag")
            {
            }
            column(DispatchWeight; "Dispatch Weight")
            {
            }
            column(DispatchedWieght; "Dispatched Wieght")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(FillAmount; "Fill Amount")
            {
            }
            column(FillWeight; "Fill Weight")
            {
            }
            column(FilledBag; "Filled Bag")
            {
            }
            column(FilledPercentage; "Filled Percentage")
            {
            }
            column(INTRASIT; INTRASIT)
            {
            }
            column(LineNo; "Line No.")
            {
            }
            column(Name; Name)
            {
            }
            column(PONo; "PO No.")
            {
            }
            column(PendingAmount; "Pending Amount")
            {
            }
            column(PendingBag; "Pending Bag")
            {
            }
            column(PendingWeight; "Pending Weight")
            {
            }
            column(Rate; Rate)
            {
            }
            column(ReceiptWieght; "Receipt Wieght")
            {
            }
            column(SerialNo; "Serial No.")
            {
            }
            column(ShortaagedWieght; "Shortaaged Wieght")
            {
            }
            column(Status; Status)
            {
            }
            column(VendorNo; "Vendor No.")
            {
            }
            column(Weight; Weight)
            {
            }
            column(itemNo; "item No.")
            {
            }
            column(truckNo; DailyStockRec."Vehicle No.")
            {
            }
            column(Driver; DailyStockRec."Driver Name")
            {
            }
            column(Vendor_No_; "Vendor No.")
            {
            }
            column(VendorName; VendorRec.Name)
            {
            }
            column(VendorStateName; StateRec.Description)
            {
            }
            trigger OnAfterGetRecord()
            begin
                DailyStockRec.Reset();
                if DailyStockRec.Get(DailyBuyItemline."Document No.")then;
                VendorRec.Reset();
                if VendorRec.get(DailyBuyItemline."Vendor No.")then;
                if StateRec.Get(VendorRec."State Code")then;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var MandiDetails: Record "Mandi Details";
    DailyStockRec: Record "Daily Buy Item header";
    VendorRec: Record Vendor;
    StateRec: Record State;
}
