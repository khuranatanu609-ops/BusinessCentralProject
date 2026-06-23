pageextension 50025 "Purchase List" extends "Purchase List"
{
    layout
    {
        modify("Assigned User ID")
        {
            Visible = false;
        }
        modify("Vendor Authorization No.")
        {
            Visible = false;
        }
        modify("Location Code")
        {
            Visible = false;
        }
        addafter("No.")
        {
            field("Vendor Invoice No."; Rec."Vendor Invoice No.")
            {
                ApplicationArea = all;
            }
            field("Order Date"; Rec."Order Date")
            {
                ApplicationArea = all;
            }
            field(QTY; QTY)
            {
                ApplicationArea = all;
                Caption = 'QTY';
            }
            field(Rate; Rate)
            {
                ApplicationArea = all;
            }
            field("Buy-from City"; Rec."Buy-from City")
            {
                ApplicationArea = all;
                Caption = 'City';
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        myInt: Integer;
    begin
        Clear(NewLineAmount);
        Clear(QTY);
        Clear(Rate);
        Clear(PendingQTY);
        Clear(ReciveQty);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", Rec."No.");
        if PurchaseLine.FindFirst()then begin
            if PurchaseLine.Quantity <> 0 then repeat NewLineAmount+=PurchaseLine."PBT Quantity" * PurchaseLine."Direct Unit Cost";
                    QTY+=PurchaseLine.Quantity;
                    Rate:=PurchaseLine."Unit Cost";
                    Name:=PurchaseLine.Description;
                    PendingQTY+=PurchaseLine.Quantity - PurchaseLine."Qty. Received (Base)";
                    ReciveQty+=PurchaseLine."Qty. Received (Base)";
                until PurchaseLine.Next() = 0;
        end end;
    var NewLineAmount: Decimal;
    QTY: Decimal;
    Rate: Decimal;
    PendingQTY: Decimal;
    Name: Text[100];
    ReciveQty: Decimal;
    myInt: Integer;
    re: Record "Quality Specification Line";
    PurchaseLine: Record "Purchase Line";
}
