page 50143 "Expence list"
{
    ApplicationArea = All;
    Caption = ' Mandi Expence list';
    PageType = List;
    SourceTable = "Expence Header";
    UsageCategory = Lists;
    CardPageId = "Expence Document";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = all;
                    Caption = 'Party Name';
                }
                field("Vendor No"; Rec."Vendor No")
                {
                    ApplicationArea = all;
                    Caption = 'Party No.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = all;
                }
                field(No; Rec.No)
                {
                }
            }
        }
    }
}
