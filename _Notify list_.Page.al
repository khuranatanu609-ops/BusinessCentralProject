page 50031 "Notify list"
{
    ApplicationArea = All;
    Caption = 'Notify list';
    PageType = List;
    SourceTable = "Notify Party";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code "; Rec."Code ")
                {
                    ApplicationArea = all;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = all;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = all;
                }
                field(Country; Rec.Country)
                {
                    ApplicationArea = all;
                    TableRelation = "Country Code";
                }
                field(Email; Rec.Email)
                {
                    ApplicationArea = all;
                }
                field(Phone; Rec.Phone)
                {
                    ApplicationArea = all;
                }
                field("PIN Code"; Rec."PIN Code")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
