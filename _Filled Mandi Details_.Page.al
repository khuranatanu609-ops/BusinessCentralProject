page 50001 "Filled Mandi Details"
{
    ApplicationArea = All;
    Caption = 'Filled Mandi Details';
    PageType = CardPart;
    SourceTable = "Daily Buy Item  line";

    layout
    {
        area(content)
        {
            // field("Pack Size"; Rec."Pack Size")
            // {
            //     ApplicationArea = All;
            // }
            field("Vendor No."; Rec."Vendor No.")
            {
                ApplicationArea = All;
            }
            field(Date; Rec.Date)
            {
                ApplicationArea = All;
            }
            field(DAMMI; Rec.DAMMI)
            {
                ApplicationArea = ALL;
            }
            field("MANDI LABOUR"; Rec."MANDI LABOUR")
            {
                ApplicationArea = ALL;
            }
            field("LOADING & STICHING"; Rec."LOADING & STICHING")
            {
                ApplicationArea = ALL;
            }
            field(COMMISSION; Rec.COMMISSION)
            {
                ApplicationArea = ALL;
            }
            field(DALALI; Rec.DALALI)
            {
                ApplicationArea = ALL;
            }
            field("MARKET FEES"; Rec."MARKET FEES")
            {
                ApplicationArea = ALL;
            }
            field(PDF; Rec.HRDF)
            {
                ApplicationArea = ALL;
            }
            field("CANCER FUND"; Rec."CANCER FUND")
            {
                ApplicationArea = ALL;
            }
            // field("MANDI DHARA FOF PAYMENT"; Rec."MANDI DHARA FOF PAYMENT")
            // {
            //     ApplicationArea = ALL;
            // }
            field("Bardana Setup"; Rec."Bardana Setup")
            {
                ApplicationArea = All;
            }
            field("Per Pack Qty"; Rec."Per Pack Qty")
            {
                ApplicationArea = all;
            }
            field("Total Bags"; Rec."Total Bags")
            {
                ApplicationArea = all;
            }
            field("Total Weight"; Rec."Total Weight")
            {
                ApplicationArea = all;
            }
            field("Total Weight Amount"; Rec."Total Weight Amount")
            {
                ApplicationArea = all;
            }
        }
    }
}
