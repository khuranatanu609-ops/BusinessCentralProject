page 50092 "Mandi Details List"
{
    ApplicationArea = All;
    Caption = 'Mandi Details List';
    PageType = List;
    SourceTable = "Mandi Details";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No"; Rec."Item No")
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field("Pack Size"; Rec."Pack Size")
                {
                    ApplicationArea = all;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Caption = 'Party No';
                    ApplicationArea = all;

                    trigger OnValidate()
                    begin
                        VendorRec.Reset();
                        Clear(PartyName);
                        if VendorRec.get(rec."Vendor No.")then PartyName:=VendorRec.Name;
                    end;
                }
                field(PartyName; PartyName)
                {
                    ApplicationArea = all;
                    Caption = 'Party Name';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = all;
                }
                field("Expected Qty"; Rec."Expected Qty")
                {
                    ApplicationArea = all;
                }
                field("Expected Rate"; Rec."Expected Rate")
                {
                    ApplicationArea = all;
                }
                field("Bardana Setup"; Rec."Bardana Setup")
                {
                    Caption = 'Bardana Weight';
                    ApplicationArea = all;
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
                field("MANDI DHARA FOF PAYMENT"; Rec."MANDI DHARA FOF PAYMENT")
                {
                    ApplicationArea = ALL;
                }
                field("Initail update time"; Rec."Initail update time")
                {
                    ApplicationArea = all;
                }
                field("Fills-Up time"; Rec."Fills-Up time")
                {
                    Caption = 'Fill-Up Time';
                    ApplicationArea = all;
                }
                field("Per Pack Qty"; Rec."Per Pack Qty")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        VendorRec.Reset();
        Clear(PartyName);
        if VendorRec.get(rec."Vendor No.")then PartyName:=VendorRec.Name;
    end;
    var PartyName: Text[100];
    VendorRec: Record Vendor;
}
