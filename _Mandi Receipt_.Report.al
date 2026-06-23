report 50100 "Mandi Receipt"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = '.Lalit\src\Report\50100-Mandi Receipt.rdlc';
    Caption = 'Mandi Receipt';
    ApplicationArea = all;

    dataset
    {
        dataitem("Daily Buy Item header"; "Daily Buy Item header")
        {
            RequestFilterFields = "No.";

            column(PartyName; CompInfo1.Name)
            {
            }
            column(Remark; Remark)
            {
            }
            column(partyAddrees; CompInfo1.Address)
            {
            }
            column(partyAddrees2; CompInfo1."Address 2")
            {
            }
            column(PartGstNo; CompInfo1."GST Registration No.")
            {
            }
            column(PartyCity; CompInfo1.City)
            {
            }
            column(PartySTate; CompInfo1."State Code")
            {
            }
            column(CompInfo_Name; CompInfo.Name)
            {
            }
            column(CompInfo_Name2; CompInfo."Name 2")
            {
            }
            column(CompInfo_Address; CompInfo.Address)
            {
            }
            column(CompInfo_Address2; CompInfo."Address 2")
            {
            }
            column(CompInfo_City; CompInfo.City)
            {
            }
            column(CompInfo_PhoneNo; CompInfo."Phone No.")
            {
            }
            column(StateCodeGST; StateCodeGST)
            {
            }
            column(CompInfo_StateCode; CompInfo."State Code")
            {
            }
            column(location_Name; location.Name)
            {
            }
            column(CompInfo_Picture; CompInfomk.Picture)
            {
            }
            column(SrNo; SrNo)
            {
            }
            column(Posting_Date; Date)
            {
            }
            column(CompanyGstNo; location."GST Registration No.")
            {
            }
            column(CompanyPan; CompInfo."P.A.N. No.")
            {
            }
            column(compFSSAIno;'')
            {
            }
            column(CompIECNO;'')
            {
            }
            column(CompStateCode; CompInfo."State Code")
            {
            }
            column(CompanyStateName; CompanyStateName)
            {
            }
            column(AverageRate_DailyBuyItemheader; "Average Rate")
            {
            }
            column(DriverName_DailyBuyItemheader; "Driver Name")
            {
            }
            column(ItemNo_DailyBuyItemheader; "Item No")
            {
            }
            column(Name_DailyBuyItemheader; Name)
            {
            }
            column(No_DailyBuyItemheader; "No.")
            {
            }
            column(NoSeries_DailyBuyItemheader; "No. Series")
            {
            }
            column(PONo_DailyBuyItemheader; "PO No.")
            {
            }
            column(SerialNo_DailyBuyItemheader; "Serial No.")
            {
            }
            column(SystemCreatedAt_DailyBuyItemheader; SystemCreatedAt)
            {
            }
            column(SystemCreatedBy_DailyBuyItemheader; SystemCreatedBy)
            {
            }
            column(SystemId_DailyBuyItemheader; SystemId)
            {
            }
            column(SystemModifiedAt_DailyBuyItemheader; SystemModifiedAt)
            {
            }
            column(SystemModifiedBy_DailyBuyItemheader; SystemModifiedBy)
            {
            }
            column(TotalAmount_DailyBuyItemheader; "Total Amount")
            {
            }
            column(TotalWeight_DailyBuyItemheader; "Total Weight")
            {
            }
            column(VehicleNo_DailyBuyItemheader; "Vehicle No.")
            {
            }
            column(VendorName_DailyBuyItemheader; "Vendor Name")
            {
            }
            column(VendorNo_DailyBuyItemheader; "Vendor No.")
            {
            }
            dataitem("Daily Buy Item  line"; "Daily Buy Item  line")
            {
                DataItemLinkReference = "Daily Buy Item header";
                DataItemLink = "Document No."=field("No.");

                column(ActRecBag_DailyBuyItemline; "Act. Rec. Bag")
                {
                }
                column(Amount_DailyBuyItemline; Amount)
                {
                }
                column(Bag_DailyBuyItemline; Bag)
                {
                }
                column(Date_DailyBuyItemline; "Date")
                {
                }
                column(Weight; "Daily Buy Item  line".Weight)
                {
                }
                column(Description_DailyBuyItemline; Description)
                {
                }
                column(DispatchBag_DailyBuyItemline; "Dispatch Bag")
                {
                }
                column(DispatchWeight_DailyBuyItemline; "Dispatch Weight")
                {
                }
                column(DispatchedWieght_DailyBuyItemline; "Dispatched Wieght")
                {
                }
                column(DocumentNo_DailyBuyItemline; "Document No.")
                {
                }
                column(FillAmount_DailyBuyItemline; "Fill Amount")
                {
                }
                column(FillWeight_DailyBuyItemline; "Fill Weight")
                {
                }
                column(FilledBag_DailyBuyItemline; "Filled Bag")
                {
                }
                column(FilledPercentage_DailyBuyItemline; "Filled Percentage")
                {
                }
                column(INTRASIT_DailyBuyItemline; INTRASIT)
                {
                }
                column(itemNo_DailyBuyItemline; "item No.")
                {
                }
                column(LineNo_DailyBuyItemline; "Line No.")
                {
                }
                column(Name_DailyBuyItemline; Name)
                {
                }
                column(PendingAmount_DailyBuyItemline; "Pending Amount")
                {
                }
                column(PendingBag_DailyBuyItemline; "Pending Bag")
                {
                }
                column(PendingWeight_DailyBuyItemline; "Pending Weight")
                {
                }
                column(PONo_DailyBuyItemline; "PO No.")
                {
                }
                column(Rate_DailyBuyItemline; Rate)
                {
                }
                column(ReceiptWieght_DailyBuyItemline; "Receipt Wieght")
                {
                }
                column(SerialNo_DailyBuyItemline; "Serial No.")
                {
                }
                column(ShortaagedWieght_DailyBuyItemline; "Shortaaged Wieght")
                {
                }
                column(VendorNo_DailyBuyItemline; "Vendor No.")
                {
                }
                column(Weight_DailyBuyItemline; Weight)
                {
                }
                trigger OnPreDataItem()
                var
                    myInt: Integer;
                begin
                    SrNo:=0;
                //CompInfomk.get();
                end;
                trigger OnAfterGetRecord()
                begin
                    SrNo+=1 end;
            }
            trigger OnAfterGetRecord()
            begin
                Clear(CompanyStateName);
                if CompInfo.get then begin
                    State_Rec.Reset();
                    State_Rec.SetRange(code, CompInfo."State Code");
                    if State_Rec.FindFirst()then CompanyStateName:=State_Rec.Description;
                end;
                CompInfo1.Reset();
                if CompInfo1.get then begin
                end;
                Clear(CompanyStateName);
                StateCodeGST:='';
                if CompInfo.get("Daily Buy Item header"."Vendor No.")then begin
                    State_Rec.Reset();
                    State_Rec.SetRange(code, CompInfo."State Code");
                    if State_Rec.FindFirst()then CompanyStateName:=State_Rec.Description;
                    StateCodeGST:=State_Rec."State Code (GST Reg. No.)";
                end;
            //  Clear(CompInfomk);
            end;
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                SrNo:=0;
            //   if CompInfomk.get then;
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
                    field(Remarks; Remark)
                    {
                        ApplicationArea = all;
                    }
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
    trigger OnInitReport()
    var
    begin
    end;
    var CompInfo: Record Vendor;
    CompInfo1: Record "Company Information";
    CompInfomk: Record "Company Information";
    location: Record Location;
    CompanyStateName: Text;
    state_Rec: Record State;
    SrNo: Integer;
    StateCodeGST: Code[20];
    Remark: Text[200];
}
