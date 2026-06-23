codeunit 50007 "Resolve Invoice No. Processor"
{
    procedure ResolveByDocumentNo()
    var
        ShipmentLine: Record "Sales Shipment Line";
        Window: Dialog;
        Counter: Integer;
    begin
        Counter:=0;
        Window.Open('Updating Resolved Invoice Nos... #1###');
        // ShipmentLine.SetRange("Document No.", ShipmentDocNo);
        if ShipmentLine.FindSet()then begin
            repeat Counter+=1;
                Window.Update(1, Format(Counter));
                ResolveInvoiceForLine(ShipmentLine);
            until ShipmentLine.Next() = 0;
        end;
        Window.Close();
    end;
    local procedure ResolveInvoiceForLine(var ShipmentLine: Record "Sales Shipment Line")
    var
        InvoiceLine: Record "Sales Invoice Line";
        ResolvedInvNo: Code[20];
        InvocieDate: Date;
    begin
        Clear(ResolvedInvNo);
        Clear(InvocieDate);
        // Try via Shipment
        InvoiceLine.Reset();
        InvoiceLine.SetRange("Shipment No.", ShipmentLine."Document No.");
        InvoiceLine.SetRange("Shipment Line No.", ShipmentLine."Line No.");
        if InvoiceLine.FindFirst()then begin
            ResolvedInvNo:=InvoiceLine."Document No.";
            InvocieDate:=InvoiceLine."Posting Date";
        end
        else
        begin
            // Try via Order Line
            if ShipmentLine."Order No." <> '' then begin
                InvoiceLine.Reset();
                InvoiceLine.SetRange("Order No.", ShipmentLine."Order No.");
                InvoiceLine.SetRange("Order Line No.", ShipmentLine."Order Line No.");
                if InvoiceLine.FindFirst()then begin
                    ResolvedInvNo:=InvoiceLine."Document No.";
                    ShipmentLine.DirectInvoiceFilter:=true;
                    InvocieDate:=InvoiceLine."Posting Date";
                end;
            end;
        end;
        // Save result
        if ShipmentLine."Resolved Invoice No." <> ResolvedInvNo then begin
            ShipmentLine."Resolved Invoice No.":=ResolvedInvNo;
            ShipmentLine.Modify();
        end;
    end;
}
