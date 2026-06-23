page 50012 "Brand Name "
{
    ApplicationArea = Basic, Suite;
    Caption = 'Brand Name ';
    SourceTable = "Brand Name";
    PageType = List;
    RefreshOnActivate = true;
    ShowFilter = false;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Brank Code"; Rec."Brank Code")
                {
                    Caption = 'Brand Code';
                    ApplicationArea = all;
                }
                field("Brank Name"; Rec."Brank Name")
                {
                    Caption = 'Brand Name';
                    ApplicationArea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
