page 50030 "Item Dateils"
{
    Caption = 'Item Dateils';
    PageType = CardPart;
    SourceTable = "Purchase Line";

    layout
    {
        area(Content)
        {
            field("Document No."; Rec."Document No.")
            {
                ApplicationArea = all;
            }
            field(Quantity; Rec.Quantity)
            {
                ApplicationArea = all;
            }
            field("Unit Cost"; Rec."Unit Cost")
            {
                ApplicationArea = all;
            }
            field("Quantity Received"; Rec."Quantity Received")
            {
                ApplicationArea = all;
            }
            field("Qty. Invoiced (Base)"; Rec."Qty. Invoiced (Base)")
            {
                ApplicationArea = all;
            }
            field("Line Amount"; Rec."Line Amount")
            {
                ApplicationArea = all;
            }
        }
    }
}
