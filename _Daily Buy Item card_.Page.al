page 50095 "Daily Buy Item card"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Daily Buy Item  line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                Caption = 'General';

                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                    TableRelation = "Party User Name";
                // DrillDownPageId = "Party User Name List";
                }
                field("item No."; Rec."item No.")
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field("Item Variant"; Rec."Item Variant")
                {
                    ApplicationArea = all;
                }
                // field(Description; Rec.Description)
                // {
                //     ApplicationArea = ALL;
                // }
                field(Bag; Rec.Bag)
                {
                    ApplicationArea = all;
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        dailyLine: Record "Daily Buy Item  line";
                    begin
                    // dailyLine.Reset();
                    // Clear(rec."Total Bags");
                    // Clear(rec."Total Weight");
                    // Clear(rec."Total Weight Amount");
                    // dailyLine.SetRange("Document No.", rec."Document No.");
                    // if dailyLine.FindSet() then
                    //     repeat
                    //         rec."Total Bags" += dailyLine.Bag;
                    //         rec."Total Weight" += dailyLine.Weight;
                    //         rec."Total Weight Amount" += dailyLine.Amount;
                    //     until dailyLine.Next = 0;
                    // rec.Modify(true);
                    end;
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = all;
                    ShowMandatory = true;

                    trigger OnValidate()
                    var
                        dailyLine: Record "Daily Buy Item  line";
                    begin
                    // dailyLine.Reset();
                    // Clear(rec."Total Bags");
                    // Clear(rec."Total Weight");
                    // Clear(rec."Total Weight Amount");
                    // dailyLine.SetRange("Document No.", rec."Document No.");
                    // if dailyLine.FindSet() then
                    //     repeat
                    //         rec."Total Bags" += dailyLine.Bag;
                    //         rec."Total Weight" += dailyLine.Weight;
                    //         rec."Total Weight Amount" += dailyLine.Amount;
                    //     until dailyLine.Next = 0;
                    // rec.Modify(true);
                    end;
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = all;
                    ShowMandatory = true;
                    Editable = false;

                    trigger OnValidate()
                    var
                        dailyLine: Record "Daily Buy Item  line";
                    begin
                    // dailyLine.Reset();
                    // Clear(TotalBag);
                    // Clear(TotalWight);
                    // Clear(TotalAmount);
                    // dailyLine.SetRange("Document No.", rec."Document No.");
                    // if dailyLine.FindSet() then
                    //     repeat
                    //         TotalBag += dailyLine.Bag;
                    //         TotalWight += dailyLine.Weight;
                    //         TotalAmount += dailyLine.Amount;
                    //     until dailyLine.Next = 0;
                    end;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                    ShowMandatory = true;
                    Editable = false;

                    trigger OnValidate()
                    var
                        dailyLine: Record "Daily Buy Item  line";
                    begin
                    // dailyLine.Reset();
                    // Clear(TotalBag);
                    // Clear(TotalWight);
                    // Clear(TotalAmount);
                    // dailyLine.SetRange("Document No.", rec."Document No.");
                    // if dailyLine.FindSet() then
                    //     repeat
                    //         TotalBag += dailyLine.Bag;
                    //         TotalWight += dailyLine.Weight;
                    //         TotalAmount += dailyLine.Amount;
                    //     until dailyLine.Next = 0;
                    end;
                }
                field("Filled Bag"; Rec."Filled Bag")
                {
                    ApplicationArea = all;
                    ShowMandatory = true;
                }
                field("Updated Weight"; Rec."Fill Weight")
                {
                    ApplicationArea = all;
                    ShowMandatory = true;
                }
                field("Fill Amount"; Rec."Fill Amount")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Dispatch Bag"; Rec."Dispatch Bag")
                {
                    ApplicationArea = all;
                }
                field("Dispatch Weight"; Rec."Dispatch Weight")
                {
                    ApplicationArea = all;
                }
                field("Pending  Bag"; Rec."Pending Bag")
                {
                    ApplicationArea = all;
                    Style = Attention;
                }
                field("Pending Weight"; Rec."Pending Weight")
                {
                    ApplicationArea = all;
                    Style = Attention;
                }
                field("Pending Amount"; Rec."Pending Amount")
                {
                    ApplicationArea = all;
                    Style = Attention;
                }
                field("Receipt Wieght"; Rec."Receipt Wieght")
                {
                    ApplicationArea = all;
                }
                field(INTRASIT; Rec.INTRASIT)
                {
                    ApplicationArea = all;
                }
                field("Shortaaged Wieght"; Rec."Shortaaged Wieght")
                {
                    ApplicationArea = all;
                }
                field("Dispatched Wieght"; Rec."Dispatched Wieght")
                {
                    ApplicationArea = all;
                }
                field("Date"; Rec."Date")
                {
                    ApplicationArea = all;
                }
                field("Filled Percentage"; Rec."Filled Percentage")
                {
                    ApplicationArea = all;
                }
                field("Act. Rec. Bag"; Rec."Act. Rec. Bag")
                {
                    ApplicationArea = all;
                }
                field("PO No."; Rec."PO No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
            }
            group(Totals)
            {
                ShowCaption = false;

                grid("Total")
                {
                    field("Total Bags"; Rec."Total Bags")
                    {
                        Caption = 'Total Bags';
                        ApplicationArea = all;
                        Editable = false;
                    }
                    field("Total Weight"; Rec."Total Weight")
                    {
                        ApplicationArea = all;
                        Caption = 'Total Weight';
                        Editable = false;
                    }
                    field("Total Weight Amount"; Rec."Total Weight Amount")
                    {
                        Caption = 'Total Bags Amount';
                        ApplicationArea = all;
                        Editable = false;
                    }
                }
            }
            // group(Option)
            // {
            //     grid(Option1)
            //     {
            //         field("MARKET FEE"; Rec."MARKET FEE")
            //         {
            //             ApplicationArea = all;
            //         }
            //         field(HRDF; Rec.RDF)
            //         {
            //             ApplicationArea = all;
            //         }
            //     }
            // }
            group(Total2)
            {
                ShowCaption = false;

                grid(total1)
                {
                    ShowCaption = false;

                    field("Total Fill Bags"; Rec."Total Fill Bags")
                    {
                        ApplicationArea = all;
                        Editable = false;
                    }
                    field("Total Filled Weight"; Rec."Total Filled Weight")
                    {
                        ApplicationArea = all;
                        Editable = false;
                    }
                    field("Total filled Weight Amount"; Rec."Total filled Weight Amount")
                    {
                        ApplicationArea = all;
                        Editable = false;
                    }
                }
            }
        }
    }
    var TotalBag: Decimal;
    TotalAmount: Decimal;
    TotalWight: Decimal;
    MARKETFEE: Boolean;
    RDF: Boolean;
}
