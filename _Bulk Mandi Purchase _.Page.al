page 50010 "Bulk Mandi Purchase "
{
    ApplicationArea = All;
    Caption = 'Bulk Mandi Purchase ';
    PageType = List;
    SourceTable = "Bulk Purchase";
    UsageCategory = Lists;
    SourceTableView = where("PO NO"=filter(''));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(select; Rec.select)
                {
                    ApplicationArea = all;
                }
                field("Party No"; Rec."Party No")
                {
                    ApplicationArea = all;
                    TableRelation = Vendor;

                    trigger OnValidate()
                    var
                        VendorRec: Record Vendor;
                    begin
                        VendorRec.Reset();
                        if VendorRec.get(rec."Party No")then rec.Validate("Party Name", VendorRec.Name);
                    end;
                }
                field("Party Name"; Rec."Party Name")
                {
                    ApplicationArea = all;
                }
                field("Item No"; Rec."Item No")
                {
                    ApplicationArea = all;
                    TableRelation = Item;

                    trigger OnValidate()
                    var
                        ItemRec: Record Item;
                    begin
                    // ItemRec.Reset();
                    // if ItemRec.get(rec."Item No") then
                    // rec.Validate();
                    end;
                }
                field("Location Code"; Rec."Location Code")
                {
                    TableRelation = Location;
                    ApplicationArea = all;
                }
                field("Posting  Date"; Rec."Posting  Date")
                {
                    ApplicationArea = all;
                }
                field("Purchase Invoice No"; Rec."Purchase Invoice No")
                {
                    ApplicationArea = all;
                }
                field(bag; Rec.bag)
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    begin
                        rec.Amount:=rec.Qty * rec.Rate;
                    end;
                }
                field(Qty; Rec.Qty)
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    begin
                        rec.Amount:=rec.Qty * rec.Rate;
                    end;
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = all;

                    trigger OnValidate()
                    begin
                        rec.Amount:=rec.Qty * rec.Rate;
                    end;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                }
                field("I-Form"; Rec."I-Form")
                {
                    ApplicationArea = all;
                }
                field("PO NO"; Rec."PO NO")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action(CheckPost)
            {
                Caption = 'Create Purchase Order';
                Image = NewDocument;
                ApplicationArea = All;

                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    PurchLine: Record "Purchase Line";
                    VendorRec: Record Vendor;
                    LineNo: Integer;
                    BulkLine: Record "Bulk Purchase";
                    ItemRec: Record Item;
                    CurrentInvoiceNo: Code[20];
                    CurrentVendorNo: Code[20];
                begin
                    if not Confirm('Do you want to create Purchase Orders for selected records?')then exit;
                    // Find all selected bulk lines
                    BulkLine.Reset();
                    BulkLine.SetRange(select, true);
                    if BulkLine.FindSet()then begin
                        if REC."PO NO" = '' then begin
                            repeat // Check if new Purchase Header is needed (group by Party No + Invoice No)
                                if(BulkLine."Party No" <> CurrentVendorNo) or (BulkLine."Purchase Invoice No" <> CurrentInvoiceNo)then begin
                                    // Initialize new PO
                                    Clear(PurchHeader);
                                    PurchHeader.Init();
                                    PurchHeader."Document Type":=PurchHeader."Document Type"::Order;
                                    PurchHeader.Validate("Buy-from Vendor No.", BulkLine."Party No");
                                    PurchHeader.Validate("Order Date", BulkLine."Posting  Date");
                                    PurchHeader.Validate("Location Code", 'HO');
                                    PurchHeader."Mandi Invoice No.":=BulkLine."Purchase Invoice No";
                                    PurchHeader.Insert(true);
                                    CurrentVendorNo:=BulkLine."Party No";
                                    CurrentInvoiceNo:=BulkLine."Purchase Invoice No";
                                    LineNo:=10000;
                                end;
                                // Add Purchase Line
                                Clear(PurchLine);
                                PurchLine.Init();
                                PurchLine."Document Type":=PurchLine."Document Type"::Order;
                                PurchLine."Document No.":=PurchHeader."No.";
                                PurchLine."Line No.":=LineNo;
                                PurchLine."Type":=PurchLine."Type"::Item;
                                PurchLine.Validate("No.", BulkLine."Item No");
                                PurchLine.Validate("PBT Quantity", BulkLine.Qty);
                                PurchLine.Validate(PurchLine."PBT Quantity");
                                PurchLine.Validate("Direct Unit Cost", BulkLine.Rate);
                                if ItemRec.Get(BulkLine."Item No")then PurchLine.Validate(PurchLine.Quantity, BulkLine.Qty + (BulkLine.Qty * ItemRec."Purchase Tolrence") / 100);
                                PurchLine.Validate(PurchLine."Calculate Tolrence", true);
                                BulkLine."PO NO":=PurchHeader."No.";
                                BulkLine.Modify();
                                PurchLine.Insert(true);
                                LineNo+=10000;
                            until BulkLine.Next() = 0;
                            Message('Purchase Orders created successfully.');
                        end
                        else
                            Message('No records selected.');
                    end
                    else
                        Error('You Have already Created this order ' + rec."PO NO");
                end;
            }
        }
    }
}
