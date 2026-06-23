Page 50089 "EInvoice Line Entries"
{
    PageType = ListPart;
    SourceTable = "EInvoice Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field("GST Group Code"; Rec."GST Group Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the GST Group Code field.';
                }
                field("HSN Code"; Rec."HSN Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the HSN Code field.';

                    trigger OnValidate()
                    var
                        HSNSAC: Record "HSN/SAC";
                    begin
                        Rec.IsService:=false;
                        if Rec.Type = Rec.Type::"G/L Account" then begin
                            HSNSAC.Reset;
                            HSNSAC.Get(Rec."GST Group Code", Rec."HSN Code");
                            if HSNSAC.Type = HSNSAC.Type::SAC then Rec.IsService:=true
                            else
                                Rec.IsService:=false;
                        end;
                        Rec.Modify;
                    end;
                }
                field("Batch Code"; Rec."Batch Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Batch Code field.';
                }
                field("Bar Code"; Rec."Bar Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Bar Code field.';
                }
                field("Warrenty Date"; Rec."Warrenty Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Warrenty Date field.';
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Expiry Date field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = Basic, Suite;
                    DecimalPlaces = 2: 3;
                    ToolTip = 'Specifies the value of the Unit Price field.';
                }
                field("IGST Amount"; Rec."IGST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the IGST Amount field.';
                }
                field("CGST Amount"; Rec."CGST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the CGST Amount field.';
                }
                field("SGST Amount"; Rec."SGST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the SGST Amount field.';
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Discount Amount field.';
                }
                field("Other Charge Amount"; Rec."Other Charge Amount")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the Other Charge Amount field.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field(GST; Rec.GST)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the GST field.';
                }
                field("GST Amount"; Rec."GST Amount")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the GST Amount field.';
                }
                field("Amount to Customer"; Rec."Amount to Customer")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies the value of the Amount to Customer field.';
                }
                field(IsService; Rec.IsService)
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the value of the IsService field.';
                }
            }
        }
    }
    actions
    {
    }
}
