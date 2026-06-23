codeunit 50009 ArchiveFullySalesOrders
{
    Permissions = tabledata "Sales Header"=rimd;

    procedure OrderClose(OrderNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        FullyInvoiced: Boolean;
        SalesOrderArchive: Codeunit ArchiveManagement;
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("No.", OrderNo);
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange(Status, SalesHeader.Status::Released);
        if SalesHeader.FindSet()then repeat FullyInvoiced:=true;
                SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                SalesLine.SetRange("Document No.", SalesHeader."No.");
                if SalesLine.FindSet()then repeat if(SalesLine.Quantity <> SalesLine."Quantity Shipped") or (SalesLine.Quantity <> SalesLine."Quantity Invoiced")then begin
                            FullyInvoiced:=false;
                            exit;
                        end;
                    until SalesLine.Next() = 0;
                if FullyInvoiced then begin
                    SalesOrderArchive.ArchiveSalesDocument(SalesHeader);
                    SalesHeader.Delete(true);
                end;
            until SalesHeader.Next() = 0;
    end;
    procedure OrderCloseAuto(OrderNo: Code[20])
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        FullyInvoiced: Boolean;
        SalesOrderArchive: Codeunit ArchiveManagement;
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("No.", OrderNo);
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange(Status, SalesHeader.Status::Released);
        SalesHeader.SetRange("Short Close", false);
        if SalesHeader.FindSet()then repeat FullyInvoiced:=true;
                SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                SalesLine.SetRange("Document No.", SalesHeader."No.");
                if SalesLine.FindSet()then repeat if(SalesLine.Quantity <> SalesLine."Quantity Shipped") or (SalesLine.Quantity <> SalesLine."Quantity Invoiced")then begin
                            FullyInvoiced:=false;
                            exit;
                        end;
                    until SalesLine.Next() = 0;
                if FullyInvoiced then begin
                    SalesOrderArchive.StoreSalesDocument(SalesHeader, false);
                    SalesHeader.Delete(true);
                end;
            until SalesHeader.Next() = 0;
    end;
}
