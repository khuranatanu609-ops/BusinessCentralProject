page 50011 "Party User Name List"
{
    ApplicationArea = All;
    Caption = 'Party User Name List';
    PageType = List;
    SourceTable = "Party User Name";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = all;
                }
                field("PAN No."; Rec."PAN No.")
                {
                    ApplicationArea = all;
                }
                field("Phone No"; Rec."Phone No")
                {
                    ApplicationArea = all;
                }
                field("Address "; Rec."Address ")
                {
                    ApplicationArea = all;
                }
                field("Adhar No."; Rec."Adhar No.")
                {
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
