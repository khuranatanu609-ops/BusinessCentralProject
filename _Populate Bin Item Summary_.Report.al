report 50061 "Populate Bin Item Summary"
{
    ProcessingOnly = true;
    UsageCategory = Administration;
    ApplicationArea = All;
    Caption = 'Populate Bin Item Summary';

    dataset
    {
        dataitem(Item; Item)
        {
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
            // SetRange("No.", 'R-RM-00105');
            end;
            trigger OnAfterGetRecord()
            var
                BinContent: Record "Bin Content";
                BinItemSummary: Record "Bin Item Summary";
                ItemLedgerEntry: Record "Item Ledger Entry";
                LocationHandled: Dictionary of[Code[10], Boolean];
            begin
                // 1. Insert bin-wise quantities
                BinContent.Reset();
                BinContent.SetRange("Item No.", "No.");
                if BinContent.FindSet()then begin
                    repeat BinContent.CalcFields(Quantity);
                        BinItemSummary.Reset();
                        BinItemSummary.SetRange("Item No.", "No.");
                        BinItemSummary.SetRange("Location Code", BinContent."Location Code");
                        BinItemSummary.SetRange("Bin Code", BinContent."Bin Code");
                        if not BinItemSummary.FindFirst()then begin
                            BinItemSummary.Init();
                            BinItemSummary."Item No.":="No.";
                            BinItemSummary."Item Description":=Description;
                            BinItemSummary."Location Code":=BinContent."Location Code";
                            BinItemSummary."Bin Code":=BinContent."Bin Code";
                            BinItemSummary."BIN Quantity":=BinContent.Quantity;
                            BinItemSummary."Item Category":="Item Category Code";
                            BinItemSummary.Insert();
                        end
                        else
                        begin
                            BinItemSummary."BIN Quantity"+=BinContent.Quantity;
                            BinItemSummary.Modify();
                        end;
                        // Mark location as handled
                        if not LocationHandled.ContainsKey(BinContent."Location Code")then LocationHandled.Add(BinContent."Location Code", true);
                    until BinContent.Next() = 0;
                end;
                // 2. Insert if Item has no bin at all
                if not HasBin("No.")then begin
                    BinItemSummary.Reset();
                    BinItemSummary.SetRange("Item No.", "No.");
                    BinItemSummary.SetRange("Location Code", '');
                    BinItemSummary.SetRange("Bin Code", '');
                    if not BinItemSummary.FindFirst()then begin
                        BinItemSummary.Init();
                        BinItemSummary."Item No.":="No.";
                        BinItemSummary."Item Description":=Description;
                        BinItemSummary."Location Code":='';
                        BinItemSummary."Bin Code":='';
                        BinItemSummary."Stock Quantity":=0;
                        BinItemSummary."Item Category":="Item Category Code";
                        BinItemSummary.Insert();
                    end;
                end;
                // 3. Now check ILE locations not already handled
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Item No.", "No.");
                if ItemLedgerEntry.FindSet()then begin
                    repeat if not LocationHandled.ContainsKey(ItemLedgerEntry."Location Code")then begin
                            BinItemSummary.Reset();
                            BinItemSummary.SetRange("Item No.", "No.");
                            BinItemSummary.SetRange("Location Code", ItemLedgerEntry."Location Code");
                            BinItemSummary.SetRange("Bin Code", '');
                            if not BinItemSummary.FindFirst()then begin
                                BinItemSummary.Init();
                                BinItemSummary."Item No.":="No.";
                                BinItemSummary."Item Description":=Description;
                                BinItemSummary."Location Code":=ItemLedgerEntry."Location Code";
                                BinItemSummary."Bin Code":='';
                                BinItemSummary."Stock Quantity":=0;
                                BinItemSummary."BIN Quantity":=GetILEQuantity("No.", ItemLedgerEntry."Location Code");
                                ;
                                BinItemSummary."Item Category":="Item Category Code";
                                BinItemSummary.Insert();
                            end;
                            LocationHandled.Add(ItemLedgerEntry."Location Code", true);
                        end;
                    until ItemLedgerEntry.Next() = 0;
                end;
            end;
        }
    }
    trigger OnPreReport()
    var
        BinItemSummary: Record "Bin Item Summary";
    begin
        BinItemSummary.DeleteAll();
    end;
    local procedure HasBin(ItemNo: Code[20]): Boolean var
        BinContent: Record "Bin Content";
    begin
        BinContent.SetRange("Item No.", ItemNo);
        exit(BinContent.FindFirst());
    end;
    local procedure GetILEQuantity(ItemNo: Code[20]; LocationCode: Code[10]): Decimal var
        ILE: Record "Item Ledger Entry";
        TotalQty: Decimal;
    begin
        TotalQty:=0;
        ILE.SetRange("Item No.", ItemNo);
        ILE.SetRange("Location Code", LocationCode);
        if ILE.FindSet()then repeat TotalQty+=ILE.Quantity;
            until ILE.Next() = 0;
        exit(TotalQty);
    end;
}
