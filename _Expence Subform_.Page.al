page 50144 "Expence Subform"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Expence Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = all;
                    TableRelation = "G/L Account"."No." where("No."=filter(5452..5498));

                    trigger OnValidate()
                    var
                        "G/LAccount": Record "G/L Account";
                    begin
                        "G/LAccount".Reset();
                        if "G/LAccount".get(rec.Code)then rec.Name:="G/LAccount".Name;
                    end;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
                field("Per %"; Rec."Per %")
                {
                    ApplicationArea = all;
                }
                field("Option"; Rec."Option")
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    var
                        Expenceheade: Record "Expence Header";
                    begin
                    // Expenceheade.Reset();
                    // Expenceheade.SetRange(No, rec."PO NO");
                    // if Expenceheade.FindFirst() then;
                    //     if rec.Option = rec.Option::Amount then
                    //         rec.Amount := Expenceheade."Total Amount" * rec."Per %" / 100;
                    // if rec.Option = rec.Option::Amount then
                    //     rec.Amount := Expenceheade."Total Bags" * rec."Per %" / 100;
                    end;
                }
            // field(Amount; Rec.Amount)
            // {
            //     ApplicationArea = all;
            // }
            // field("PO NO"; Rec."PO NO")
            // {
            //     ApplicationArea = all;
            // }
            }
        }
    }
}
