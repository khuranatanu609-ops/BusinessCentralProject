codeunit 60000 "Purchase Management"
{
    trigger OnRun()
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnAfterPostInvoice', '', false, false)]
    procedure KeepPurchOrdersAfterInvoiced(TotalPurchLine: Record "Purchase Line"; var PurchHeader: Record "Purchase Header")
    var
        PurchLine: Record "Purchase Line";
        DailyBuyItemLine: Record "Daily Buy Item  line";
    begin
        PurchLine.Reset();
        DailyBuyItemLine.Reset();
        PurchLine.SetRange("Document Type", PurchLine."Document Type"::Invoice);
        PurchLine.SetRange("Document No.", PurchHeader."No.");
        if PurchLine.FindSet()then repeat DailyBuyItemLine.Reset();
                DailyBuyItemLine.SetRange("Document No.", PurchHeader."Mandi Invoice No.");
                DailyBuyItemLine.SetRange("Item No.", PurchLine."No.");
                if DailyBuyItemLine.FindFirst()then begin
                    // if DailyBuyItemLine."Updated Weight" <> 0 then
                    //     DailyBuyItemLine."Pending Qty." := DailyBuyItemLine."Updated Weight" - PurchLine.Quantity
                    // else
                    //     DailyBuyItemLine."Pending Qty." := DailyBuyItemLine.Weight - PurchLine.Quantity;
                    DailyBuyItemLine.Modify();
                end;
            until PurchLine.Next() = 0;
    end;
    var Vendor: Record Vendor;
}
