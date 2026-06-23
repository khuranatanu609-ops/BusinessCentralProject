report 50101 "Date Wise Stock Summary"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Date Wise Stock Summary';
    DefaultLayout = RDLC;
    RDLCLayout = 'src/Rep50101.Date Wise Stock Summary.rdl';

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "Inventory Posting Group";

            column(StartDate; StartDate)
            {
            }
            column(ShowSummary; ShowSummary)
            {
            }
            column(ShowonlyQty; ShowonlyQty)
            {
            }
            column(HideValue; HideValue)
            {
            }
            column(OpeningValue; OpeningValue)
            {
            }
            column(EndDate; EndDate)
            {
            }
            column(Item_Category_Code; "Item Category Code")
            {
            }
            column(ClosingValue; ClosingValue)
            {
            }
            column(CompInfo_pic; CompInfo.Picture)
            {
            }
            column(compinfo_Name; CompInfo.Name)
            {
            }
            column(compinfo_Address; CompInfo.Address)
            {
            }
            column(compinfo_Address2; CompInfo."Address 2")
            {
            }
            column(compinfo_city; CompInfo.City)
            {
            }
            column(No_; "No.")
            {
            }
            column(Description; Description)
            {
            }
            column(item_Opening_Qty; item_Opening_Qty)
            {
            }
            column(Unit_of_Measure_Code; NewUMo)
            {
            }
            column(Pur_Qty; Pur_Qty)
            {
            }
            column(PurRetrun_Qty; PurRetrun_Qty)
            {
            }
            column(PPRetrunmulti; PPRetrunmulti)
            {
            }
            column(PurRetrun_rate; PurRetrun_rate)
            {
            }
            column(item_Opening_Rate; "Unit Cost")
            {
            }
            column(Pur_rate; PPmulti)
            {
            }
            column(Prod_Qty; Prod_Qty)
            {
            }
            column(Consumption_Qty; Consumption_Qty)
            {
            }
            column(purchValueMilt; purchValueMilt)
            {
            }
            column(Prod_Dev; Prod_Dev)
            {
            }
            column(ProdValueMil; ProdValueMil)
            {
            }
            column(purchValueMiltRetrun; purchValueMiltRetrun)
            {
            }
            column(First_Total; First_Total)
            {
            }
            column(First_Value; First_Value)
            {
            }
            column(Consumption_Dev; Consumption_Dev)
            {
            }
            column(Consumption_multiple; Consumption_multiple)
            {
            }
            column(Second_Total; Second_Total)
            {
            }
            column(second_Value; second_Value)
            {
            }
            column(second_Dev; second_Dev)
            {
            }
            column(Rejected_Qty; Rejected_Qty)
            {
            }
            column(Rejected_Dev; Rejected_Dev)
            {
            }
            column(Rejected_Multiple; Rejected_Multiple)
            {
            }
            column(Closing_Qty; Closing_Qty)
            {
            }
            column(Expo_sale_qty; Expo_sale_qty)
            {
            }
            column(Expo_sale_Dev; Expo_sale_Dev)
            {
            }
            column(Expo_sale_Multi; Expo_sale_Multi)
            {
            }
            column(Dom_sale_qty; Dom_sale_qty)
            {
            }
            column(Dom_sale_Dev; Dom_sale_Dev)
            {
            }
            column(Dom_sale_Multi; Dom_sale_Multi)
            {
            }
            column(Skipzero; Skipzero)
            {
            }
            column(PostiveQty; PostiveQty)
            {
            }
            column(NegQty; NegQty)
            {
            }
            column(TransferIn_Qty; TransferIn_Qty)
            {
            }
            column(TransferIn_Value; TransferIn_Value)
            {
            }
            column(TransferOut_Qty; TransferOut_Qty)
            {
            }
            column(TransferOut_Value; TransferOut_Value)
            {
            }
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                // if LocationCode <> '' then
                //     SetRange("Location Filter", LocationCode);
                if ItemCategory <> '' then SetRange("Item Category Code", ItemCategory);
                if LocationCode <> '' then SetRange("Location Filter", LocationCode);
                if ItmFilter <> '' then SetRange("No.", ItmFilter);
                if BaranchFilter <> '' then SetRange("Global Dimension 1 Filter", BaranchFilter);
            end;
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
                TotalQty: Decimal;
            begin
                //openingQy
                Clear(item_Opening_Qty);
                Clear(OpeningValue);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetRange("Posting Date", 0D, StartDate - 1);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields("Cost Amount (Actual)");
                        item_Opening_Qty+=ILE.Quantity;
                        OpeningValue+=ILE."Cost Amount (Actual)" until ILE.Next() = 0;
                end;
                Clear(ClosingValue);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetRange("Posting Date", 0D, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields("Cost Amount (Actual)");
                        // item_Opening_Qty += Abs(ILE.Quantity);
                        ClosingValue+=ILE."Cost Amount (Actual)" until ILE.Next() = 0;
                end;
                //Descr and Uom
                Clear(NewDescription);
                Clear(NewUMo);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                if ILE.FindFirst()then begin
                    NewDescription:=ILE.Description;
                    NewUMo:=ILE."Unit of Measure Code";
                end;
                //purchase
                Clear(Pur_Qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::Purchase);
                ILE.SetFilter("Document Type", '%1|%2', ILE."Document Type"::"Purchase Invoice", ILE."Document Type"::"Purchase Receipt");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat Pur_Qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(PurRetrun_Qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::Purchase);
                ILE.SetFilter("Document Type", '%1|%2', ILE."Document Type"::"Purchase Credit Memo", ILE."Document Type"::"Purchase Return Shipment");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat PurRetrun_Qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(PurRetrun_rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Document Type", '%1|%2', ILE."Document Type"::"Purchase Credit Memo", ILE."Document Type"::"Purchase Return Shipment");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::Purchase);
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        PurRetrun_rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                Clear(PPRetrunmulti);
                if PPRetrunmulti = 0 then if PurRetrun_rate <> 0 then if PurRetrun_Qty <> 0 then PPRetrunmulti:=PurRetrun_rate / PurRetrun_Qty;
                Clear(purchValueMiltRetrun);
                purchValueMiltRetrun:=PPRetrunmulti * PurRetrun_Qty;
                Clear(Pur_rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::Purchase);
                ILE.SetFilter("Document Type", '%1|%2', ILE."Document Type"::"Purchase Invoice", ILE."Document Type"::"Purchase Receipt");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Pur_rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                Clear(PPmulti);
                if PPmulti = 0 then if Pur_rate <> 0 then if Pur_Qty <> 0 then PPmulti:=Pur_rate / Pur_Qty;
                Clear(purchValueMilt);
                purchValueMilt:=PPmulti * Pur_Qty;
                //Done
                //Production
                Clear(Prod_Qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1|%2', ILE."Entry Type"::Output, ILE."Entry Type"::Consumption);
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                ILE.SetFilter(ILE.Quantity, '>%1', 0);
                if ILE.FindFirst()then begin
                    repeat Prod_Qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(Prod_rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1|%2', ILE."Entry Type"::Output, ILE."Entry Type"::Consumption);
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                ILE.SetFilter(ILE.Quantity, '>%1', 0);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Prod_rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                Clear(Prod_Dev);
                if Prod_Dev = 0 then if Prod_rate <> 0 then if Prod_Qty <> 0 then Prod_Dev:=Prod_rate / Prod_Qty;
                Clear(ProdValueMil);
                ProdValueMil:=Prod_Dev * Prod_Qty;
                Clear(First_Total);
                First_Total:=item_Opening_Qty + Pur_Qty + Prod_Qty + PurRetrun_Qty;
                Clear(First_Value);
                First_Value:=ProdValueMil + purchValueMilt + purchValueMiltRetrun;
                //exportsale
                Clear(Expo_sale_qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("No. Series", 'EXP D|RTE-EXP-DL|PSI-EXP');
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat Expo_sale_qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(Expo_sale_Rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("No. Series", 'EXP D|RTE-EXP-DL|PSI-EXP');
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Expo_sale_Rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                Clear(Expo_sale_Dev);
                if Expo_sale_Dev = 0 then if Expo_sale_Rate <> 0 then if Consumption_Qty <> 0 then Expo_sale_Dev:=Expo_sale_Rate / Expo_sale_qty;
                Clear(Expo_sale_Multi);
                Expo_sale_Multi:=Expo_sale_Dev * Expo_sale_qty;
                //Domsale
                Clear(Dom_sale_qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                // ILE.SetFilter("Entry Type", '%1|%2', ILE."Entry Type"::"Negative Adjmt.", ILE."Entry Type"::Sale);
                ILE.SetFilter("No. Series", 'DE|DOM-DEL|PSI-DOM|RTSO-DOM|SO-RT-DOM|VT-BS|PSCM|SAL CON++');
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat Dom_sale_qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                // Message(Format(Dom_sale_qty));
                Clear(Dom_sale_Rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("No. Series", 'DE|DOM-DEL|PSI-DOM|RTSO-DOM|SO-RT-DOM|VT-BS|PSCM|SAL CON++');
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Dom_sale_Rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                // ILE.Reset();
                // ILE.SetRange("Item No.", "No.");
                // ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::"Negative Adjmt.");
                // ILE.SetRange("Posting Date", StartDate, EndDate);
                // if ILE.FindFirst() then begin
                //     repeat
                //         ILE.CalcFields(ILE."Cost Amount (Actual)");
                //         Dom_sale_Rate += ILE."Cost Amount (Actual)";
                //         Dom_sale_qty += ILE.Quantity;
                //     until ILE.Next() = 0;
                // end;
                Clear(PostiveQty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::"Positive Adjmt.");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        PostiveQty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(NegQty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::"Negative Adjmt.");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        NegQty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                //  Message(Format(Dom_sale_Rate));
                Clear(Dom_sale_Dev);
                if Dom_sale_Dev = 0 then if Dom_sale_Rate <> 0 then if Dom_sale_qty <> 0 then Dom_sale_Dev:=Dom_sale_Rate / Dom_sale_qty;
                Clear(Dom_sale_Multi);
                Dom_sale_Multi:=Dom_sale_Dev * Expo_sale_qty;
                //Concumption
                Clear(Consumption_Qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::Consumption);
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                ILE.SetFilter(ILE."Quantity", '<%1', 0);
                if ILE.FindFirst()then begin
                    repeat Consumption_Qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(Consumption_Rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::Consumption);
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                ILE.SetFilter(ILE."Quantity", '<%1', 0);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Consumption_Rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                Clear(TransferIn_Qty);
                Clear(TransferIn_Value);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::"Transfer");
                ILE.SetFilter("Document Type", '%1', ILE."Document Type"::"Transfer Receipt");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields("Cost Amount (Actual)");
                        TransferIn_Qty+=ILE.Quantity;
                        TransferIn_Value+=ILE."Cost Amount (Actual)";
                    until ILE.Next() = 0;
                end;
                Clear(TransferOut_Qty);
                Clear(TransferOut_Value);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1', ILE."Entry Type"::"Transfer");
                ILE.SetFilter("Document Type", '%1', ILE."Document Type"::"Transfer Shipment");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields("Cost Amount (Actual)");
                        TransferOut_Qty+=ILE.Quantity;
                        TransferOut_Value+=ILE."Cost Amount (Actual)";
                    until ILE.Next() = 0;
                end;
                //Assamble  
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Entry Type", '%1|%2', ILE."Entry Type"::"Assembly Consumption", ILE."Entry Type"::"Assembly Output");
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then ILE.SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat Consumption_Qty+=ILE.Quantity;
                        ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Consumption_Rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next() = 0;
                end;
                Clear(Consumption_Dev);
                if Consumption_Dev = 0 then if Consumption_Rate <> 0 then if Consumption_Qty <> 0 then Consumption_Dev:=Consumption_Rate / Consumption_Qty;
                Clear(Consumption_multiple);
                Consumption_multiple:=Consumption_Dev * Consumption_Qty;
                //Rejected
                Clear(Rejected_Qty);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Location Code", 'REJECTED');
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat Rejected_Qty+=ILE.Quantity;
                    until ILE.Next() = 0;
                end;
                Clear(Rejected_Rate);
                ILE.Reset();
                ILE.SetRange("Item No.", "No.");
                ILE.SetFilter("Location Code", 'REJECTED');
                ILE.SetRange("Posting Date", StartDate, EndDate);
                if ItmFilter <> '' then ILE.SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then ILE.SetRange("Global Dimension 1 Code", BaranchFilter);
                if ILE.FindFirst()then begin
                    repeat ILE.CalcFields(ILE."Cost Amount (Actual)");
                        Rejected_Rate+=ILE."Cost Amount (Actual)";
                    until ILE.Next = 0;
                end;
                Clear(Rejected_Dev);
                if Rejected_Dev = 0 then if Consumption_Qty <> 0 then if Consumption_Rate <> 0 then Rejected_Dev:=Consumption_Rate / Consumption_Qty;
                Clear(Rejected_Multiple);
                Rejected_Multiple:=Rejected_Dev * Consumption_Qty;
                Second_Total:=Consumption_Qty + Rejected_Qty + Expo_sale_qty + Dom_sale_qty;
                second_Value:=Consumption_multiple + Rejected_Multiple + Expo_sale_Multi + Dom_sale_Multi;
                Clear(second_Dev);
                if second_Dev = 0 then if Second_Total <> 0 then if second_Value <> 0 then second_Dev:=second_Value / Second_Total;
                Clear(Closing_Qty);
                Closing_Qty:=First_Total + Second_Total + (PostiveQty + NegQty) + (TransferIn_Qty + TransferOut_Qty);
                if Skipzero = true then begin
                    // if (Closing_Qty = 0) and (item_Opening_Qty = 0) then
                    if(First_Total = 0) and (Second_Total = 0) and (Closing_Qty = 0)then CurrReport.Skip();
                end;
            end;
        }
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemLinkReference = Item;
            DataItemLink = "Item No."=field("No.");

            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                SetRange("Posting Date", StartDate, EndDate);
                if "Item Ledger Entry"."Posting Date" = 0D then CurrReport.Skip();
            end;
        }
        dataitem("Item Ledger Entry2"; "Item Ledger Entry")
        {
            // DataItemLinkReference = Item;
            // DataItemLink = "Item No." = field("No.");
            CalcFields = "Cost Amount (Actual)";
            DataItemTableView = SORTING("Item No.", "Posting Date", "Entry No.")ORDER(Ascending);

            column(PostingDate; Format("Posting Date"))
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(ItemDescription; Itemrec.Description)
            {
            }
            column(UOM; Item."Base Unit of Measure")
            {
            }
            column(EntryType; Format("Entry Type"))
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(QtyIn; QtyIn)
            {
            }
            column(QtyOut; QtyOut)
            {
            }
            column(Rate; Rate)
            {
            }
            column(ValueIn; ValueIn)
            {
            }
            column(ValueOut; ValueOut)
            {
            }
            column(RunningQty; RunningQty)
            {
            }
            column(RunningValue; RunningValue)
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Lot_No_; "Lot No.")
            {
            }
            column(OpeningQty; OpeningQty)
            {
            }
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                RunningQty:=0;
                RunningValue:=0;
                LastItemNo:=''; // Reset item tracking at report start
                if ShowSummary = false then CurrReport.Break();
                SetRange("Posting Date", StartDate, EndDate);
                if LocationCode <> '' then SetRange("Location Code", LocationCode);
                if ItmFilter <> '' then SetRange("Item No.", ItmFilter);
                if BaranchFilter <> '' then SetRange("Global Dimension 1 Code", BaranchFilter);
                if ItemCategory <> '' then SetRange("Item Category Code", ItemCategory);
            end;
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                if ShowSummary = false then CurrReport.Break();
                if LastItemNo <> "Item No." then begin
                    RunningQty:=0;
                    RunningValue:=0;
                    LastItemNo:="Item No.";
                    OpeningQty:=0;
                    OpeningValueSum:=0;
                    if StartDate <> 0D then begin
                        ILE.RESET;
                        ILE.SETRANGE("Item No.", "Item Ledger Entry2"."Item No.");
                        if StartDate <> 0D then ILE.SETRANGE("Posting Date", 0D, StartDate - 1);
                        ILE.CALCSUMS(Quantity);
                        OpeningQty+=ILE.Quantity;
                        repeat ILE.CalcFields("Cost Amount (Actual)");
                            OpeningValueSum+=ILE."Cost Amount (Actual)";
                        until ILE.Next() = 0;
                    end;
                    // ItemLedgerEntryTemp.Reset();
                    // ItemLedgerEntryTemp.SetCurrentKey("Item No.", "Posting Date");
                    // ItemLedgerEntryTemp.SetRange("Entry No.", "Entry No.");
                    // ItemLedgerEntryTemp.SetRange("Document No.", "Document No.");
                    // ItemLedgerEntryTemp.SetRange("Item No.", "Item No.");
                    // ItemLedgerEntryTemp.SetFilter("Posting Date", '<%1', StartDate);
                    // if ItemLedgerEntryTemp.FindSet() then
                    //     repeat
                    //         ItemLedgerEntryTemp.CalcFields("Cost Amount (Actual)");
                    //         // OpeningQty += ItemLedgerEntryTemp.Quantity;
                    //         OpeningValueSum += ItemLedgerEntryTemp."Cost Amount (Actual)";
                    //     until ItemLedgerEntryTemp.Next() = 0;
                    // end;
                    RunningQty:=OpeningQty;
                    RunningValue:=OpeningValueSum;
                end;
                if LastItemNo <> "Item No." then begin
                    RunningQty:=0;
                    RunningValue:=0;
                    LastItemNo:="Item No.";
                end;
                Clear(QtyIn);
                Clear(QtyOut);
                Clear(Rate);
                Clear(ValueIn);
                Clear(ValueOut);
                // Determine Qty In/Out
                if "Quantity" > 0 then QtyIn:="Quantity"
                else
                    QtyOut:=-("Quantity");
                // Determine Value In/Out
                if "Cost Amount (Actual)" > 0 then ValueIn:="Cost Amount (Actual)"
                else
                    ValueOut:=-("Cost Amount (Actual)");
                // Calculate Rate
                if QtyIn <> 0 then Rate:=ValueIn / QtyIn
                else if QtyOut <> 0 then Rate:=ValueOut / QtyOut;
                // Running Balances
                RunningQty+="Quantity";
                RunningValue+="Cost Amount (Actual)";
                // Get item description and UOM
                Itemrec.Reset();
                Itemrec.SetRange("No.", "Item Ledger Entry2"."Item No.");
                if Itemrec.FindFirst()then;
            end;
        }
    }
    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group("Select Your Date")
                {
                    field(StartDate; StartDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                    }
                    field(EndDate; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date';
                    }
                    field(Skipzero; Skipzero)
                    {
                        ApplicationArea = all;
                    }
                    field(ShowSummary; ShowSummary)
                    {
                        ApplicationArea = all;
                        Visible = false;
                    }
                    field("Show Only Qty."; ShowonlyQty)
                    {
                        ApplicationArea = all;
                        Visible = false;
                    }
                    field("Location"; LocationCode)
                    {
                        TableRelation = Location.Code;
                        ApplicationArea = all;
                    }
                    field(ItemFilter; ItmFilter)
                    {
                        TableRelation = Item;
                        ApplicationArea = all;
                    }
                    field(BaranchFilter; BaranchFilter)
                    {
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Dimension Code"=filter('BRANCH'));
                    }
                    field(ItemCategory; ItemCategory)
                    {
                        TableRelation = "Item Category";
                        ApplicationArea = all;
                    }
                }
            }
        }
    }
    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        CompInfo.get();
        CompInfo.CalcFields(Picture);
        ShowonlyQty:=true;
    end;
    var ShowonlyQty: Boolean;
    TransferOut_Value: Decimal;
    TransferOut_Qty: Decimal;
    TransferIn_Qty: Decimal;
    TransferIn_Value: Decimal;
    purchValueMiltRetrun: Decimal;
    PPRetrunmulti: Decimal;
    PurRetrun_rate: Decimal;
    PurRetrun_Qty: Decimal;
    ItemCategory: Code[20];
    ItmFilter: Code[20];
    LocationCode: Code[20];
    BaranchFilter: Code[20];
    ItemLedgerEntryTemp: Record "Item Ledger Entry";
    OpeningValueSum: Decimal;
    OpeningQty: Decimal;
    LastItemNo: Code[20];
    ShowSummary: Boolean;
    RunningValue: Decimal;
    RunningQty: Decimal;
    QtyOut: Decimal;
    Rate: Decimal;
    QtyIn: Decimal;
    ValueOut: Decimal;
    ValueIn: Decimal;
    NegQty: Decimal;
    PostiveQty: Decimal;
    HideValue: Decimal;
    Skipzero: Boolean;
    ClosingValue: Decimal;
    OpeningValue: Decimal;
    myInt: Integer;
    StartDate: Date;
    EndDate: Date;
    CompInfo: Record "Company Information";
    ILE: Record "Item Ledger Entry";
    item_Opening_Qty: Decimal;
    item_Opening_Rate: Decimal;
    NewDescription: code[150];
    NewUMo: Code[100];
    Pur_Qty: Decimal;
    Pur_rate: Decimal;
    PPmulti: Decimal;
    Prod_Qty: Decimal;
    Consumption_Qty: Decimal;
    Consumption_Rate: Decimal;
    purchValueMilt: Decimal;
    Prod_rate: Decimal;
    Prod_Dev: Decimal;
    ProdValueMil: Decimal;
    First_Total: Decimal;
    First_Dev: Decimal;
    First_Value: Decimal;
    Consumption_Dev: Decimal;
    Consumption_multiple: Decimal;
    Second_Total: Decimal;
    second_Dev: Decimal;
    second_Value: Decimal;
    Rejected_Qty: Decimal;
    Rejected_Rate: Decimal;
    Rejected_Dev: Decimal;
    Rejected_Multiple: Decimal;
    Closing_Qty: Decimal;
    Closing_rate: Decimal;
    closing_Dev: Decimal;
    closing_Multiple: Decimal;
    a: Page 38;
    Expo_sale_qty: Decimal;
    Expo_sale_Rate: Decimal;
    Expo_sale_Dev: Decimal;
    Expo_sale_Multi: Decimal;
    Dom_sale_qty: Decimal;
    Dom_sale_Rate: Decimal;
    Dom_sale_Dev: Decimal;
    Dom_sale_Multi: Decimal;
    Itemrec: Record Item;
}
