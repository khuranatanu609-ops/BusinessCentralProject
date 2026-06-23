page 50145 "Expence Document"
{
    ApplicationArea = All;
    Caption = 'Expence Document';
    PageType = Document;
    SourceTable = "Expence Header";
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("PO NO"; Rec."PO NO")
                {
                    ApplicationArea = all;
                }
                field("Vendor No"; Rec."Vendor No")
                {
                    ApplicationArea = all;
                    TableRelation = Vendor."No.";

                    trigger OnValidate()
                    var
                        VendorRec: Record Vendor;
                    begin
                        VendorRec.Reset();
                        VendorRec.SetRange("No.", rec."Vendor No");
                        if VendorRec.FindFirst()then begin
                            rec."Vendor Name":=VendorRec.Name;
                        // rec."Vendor City" := VendorRec.City;
                        end;
                    end;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = all;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = all;
                }
                field(No; Rec.No)
                {
                    ApplicationArea = all;
                }
            }
            part("Expence Subform"; "Expence Subform")
            {
                SubPageLink = "PO NO"=field("PO NO"), "Vendor No"=field("Vendor No");
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreateLines)
            {
                ApplicationArea = All;
                Caption = 'Create Expense Lines';
                Image = CreateLines;

                trigger OnAction()
                var
                    PurchaseLine: Record "Purchase Line";
                    Bags: Decimal;
                    qty: Decimal;
                    total: Decimal;
                begin
                //  CreateExpenseLines();
                // PurchaseLine.Reset();
                // Clear(Bags);
                // Clear(qty);
                // Clear(total);
                // PurchaseLine.SetRange("Document No.", rec."PO NO");
                // if PurchaseLine.FindSet() then
                //     repeat
                //         qty += PurchaseLine.Quantity;
                //         Bags += PurchaseLine."Recive Bag";
                //         total += PurchaseLine."Line Amount";
                //     until PurchaseLine.Next() = 0;
                end;
            }
            action(Amount)
            {
                ApplicationArea = All;
                Caption = 'Amount';
                Image = CreateLines;

                trigger OnAction()
                var
                    ExpLine: Record "Expence Line";
                    Expenceheadser: Record "Expence Header";
                    VendorRec: Record Vendor;
                begin
                // ExpLine.Reset();
                // VendorRec.Reset();
                // ExpLine.SetRange("PO NO", rec."PO NO");
                // if ExpLine.FindSet() then begin
                //     VendorRec.SetRange("No.", Rec."Vendor No");
                //     if VendorRec.FindFirst() then
                //         if ExpLine.Name = 'DAMMI' then
                //             ExpLine."Per %" := 1;
                //     if ExpLine.Name = 'MANDI LABOUR' then
                //         ExpLine."Per %" := VendorRec."MANDI LABOUR";
                //     if ExpLine.Name = 'LOADING & STICHING' then
                //         ExpLine."Per %" := VendorRec."LOADING & STICHING";
                //     if ExpLine.Name = 'COMMISSION' then
                //         ExpLine."Per %" := VendorRec.COMMISSION;
                //     if ExpLine.Name = 'DALALI' then
                //         ExpLine."Per %" := VendorRec.DALALI;
                //     if ExpLine.Name = 'MARKET FEES' then
                //         ExpLine."Per %" := VendorRec."MARKET FEES";
                // end;
                end;
            }
        }
    }
// local procedure InsertExpenseLine(LineName: Text[100]; LineAmount: Decimal)
// var
//     ExpLine: Record "Expence Line";
// begin
//     ExpLine.Init();
//     ExpLine.SetRange("PO NO", rec."PO NO");
//     //  ExpLine.SetRange("Vendor No", rec."Vendor No");
//     ExpLine.Validate(Name, LineName);
//     ExpLine.Validate("Per %", LineAmount);
//     // ExpLine.Validate(Option, ExpLine.Option::A);
//     ExpLine.Insert(true);
// end;
// local procedure CreateExpenseLines()
// var
//     ExpLine: Record "Expence Line";
//     Expenceheadser: Record "Expence Header";
//     VendorRec: Record Vendor;
// begin
//     // Delete existing lines for this PO No.
//     ExpLine.Reset();
//     ExpLine.SetRange("PO NO", rec."PO NO");
//     // ExpLine.SetRange("Vendor No", rec."Vendor No");
//     if ExpLine.FindSet() then
//         // ExpLine.DeleteAll();
//         if VendorRec.get(rec."Vendor No") then
//             InsertExpenseLine('DAMMI', VendorRec.DAMMI);
//     InsertExpenseLine('MANDI LABOUR', VendorRec."MANDI LABOUR");
//     InsertExpenseLine('LOADING & STICHING', VendorRec."LOADING & STICHING");
//     InsertExpenseLine('COMMISSION', VendorRec.COMMISSION);
//     InsertExpenseLine('DALALI', VendorRec.DALALI);
//     InsertExpenseLine('MARKET FEES', VendorRec."MARKET FEES");
//     InsertExpenseLine('RDF', VendorRec.RDF);
//     InsertExpenseLine('CANCER FUND', VendorRec."CANCER FUND");
//     InsertExpenseLine('Bardana Setup', VendorRec."Bardana Setup");
//     InsertExpenseLine('Per Pack Qty', VendorRec."Per Pack Qty");
//     InsertExpenseLine('Other Charges', VendorRec."Other Amounts");
// end;
}
