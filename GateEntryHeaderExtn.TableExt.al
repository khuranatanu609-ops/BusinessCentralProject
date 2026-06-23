tableextension 50015 GateEntryHeaderExtn extends "Gate Entry Header"
{
    fields
    {
        field(50000; "Vendor No."; Code[20])
        {
            Caption = 'Vendor/Customer No.';
            DataClassification = ToBeClassified;
            TableRelation = IF(Type=CONST(Customer))Customer."No."
            else IF(Type=CONST(Vendor))Vendor."No.";

            trigger OnValidate()
            var
                myInt: Integer;
                Customer: Record Customer;
                Vendor: Record Vendor;
            begin
                Vendor.Reset();
                Vendor.SetRange("No.", Rec."Vendor No.");
                if Vendor.FindFirst()then begin
                    rec."Vendor Name":=Vendor.Name;
                    Rec."State Name":=Vendor."State Code";
                    Rec."Vendor Gst Registation No.":=Vendor."GST Registration No.";
                end;
                Customer.Reset();
                Customer.SetRange("No.", Rec."Vendor No.");
                if Customer.FindFirst()then begin
                    rec."Vendor Name":=Customer.Name;
                    Rec."State Name":=Customer."State Code";
                    Rec."Vendor Gst Registation No.":=Customer."GST Registration No.";
                end;
            end;
        }
        field(50001; "Vendor Name"; code[50])
        {
            Caption = 'Vendor/Customer Name';
            DataClassification = ToBeClassified;
        //TableRelation = Vendor.Name;
        }
        field(50002; "Invoice/Challan No"; Code[20])
        {
            Caption = 'Invoice Challan No';
            DataClassification = ToBeClassified;
        }
        field(50003; "State Name"; Text[50])
        {
            Caption = 'State Name';
            DataClassification = ToBeClassified;
        }
        field(50004; "Vendor Gst Registation No."; Code[20])
        {
            Caption = 'State Name';
            DataClassification = ToBeClassified;
        }
        field(50009; "Challan No."; Code[20])
        {
            Caption = 'Challan No.';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                myInt: Integer;
                GateEntryLine: Record "Gate Entry Line";
            begin
                GateEntryLine.Reset();
                GateEntryLine.SetRange("Entry Type", Rec."Entry Type");
                GateEntryLine.SetRange("Gate Entry No.", Rec."No.");
                if GateEntryLine.FindFirst()then repeat GateEntryLine.Validate("Challan No.", Rec."Challan No.");
                        // GateEntryLine."Challan No." := Rec."Challan No.";
                        GateEntryLine.Modify();
                    until GateEntryLine.Next() = 0;
            end;
        }
        field(50010; "Challan Date"; Date)
        {
            Caption = 'Challan Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                myInt: Integer;
                GateEntryLine: Record "Gate Entry Line";
            begin
                GateEntryLine.Reset();
                GateEntryLine.SetRange("Entry Type", Rec."Entry Type");
                GateEntryLine.SetRange("Gate Entry No.", Rec."No.");
                if GateEntryLine.FindFirst()then repeat GateEntryLine.Validate("Challan Date", Rec."Challan Date");
                        GateEntryLine.Validate("Challan No.", Rec."Challan No.");
                        GateEntryLine.Modify();
                    until GateEntryLine.Next() = 0;
            end;
        }
        field(50015; "Weight Slip No."; text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Unloading Supervisor"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50017; "Bardana Quality"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50018; "Type"; Option)
        {
            OptionCaption = 'Vendor,Customer';
            OptionMembers = Vendor, Customer;
        }
        field(50019; "Invoice No."; Code[20])
        {
            TableRelation = "Sales Invoice Header"."No.";

            trigger OnValidate()
            var
                myInt: Integer;
                SIH: Record "Sales Invoice Header";
            begin
            // SIH.Reset();
            // SIH.SetRange("No.", "Invoice No.");
            // if not SIH.FindFirst() then
            //     Error('Invoice Not Find');
            end;
            trigger OnLookup()
            var
                myInt: Integer;
                SalesInvHeader: Record "Sales Invoice Header";
                GateEntryLine: Record "Gate Entry Line";
            begin
                SalesInvHeader.Reset();
                SalesInvHeader.SetRange("Sell-to Customer No.", Rec."Vendor No.");
                if SalesInvHeader.FindFirst()then begin
                    if PAGE.RunModal(PAGE::"Posted Sales Invoices", SalesInvHeader) = ACTION::LookupOK then begin
                        Rec."Invoice No.":=SalesInvHeader."No.";
                    end;
                end;
            end;
        }
        field(50020; "Made of Transport"; Text[100])
        {
        }
        field(50021; "Driver Name"; Text[100])
        {
        }
        field(50022; "Driver Mobile No."; Code[12])
        {
        }
        field(50023; "Transport Name"; Text[100])
        {
        }
        field(50024; "Shipment No."; Text[100])
        {
            trigger OnValidate()
            var
                myInt: Integer;
                SSH: Record "Sales Shipment Header";
            begin
            // SSH.Reset();
            // SSH.SetRange("No.", "Invoice No.");
            // if not SSH.FindFirst() then
            //     Error('Shipment Not Find');
            end;
            trigger OnLookup()
            var
                myInt: Integer;
                SalesInvHeader: Record "Sales Shipment Header";
                GATEentryHeader: Record "Gate Entry Header";
                GateEntryLine: Record "Gate Entry Line";
            begin
                SalesInvHeader.Reset();
                SalesInvHeader.SetRange("Sell-to Customer No.", Rec."Vendor No.");
                if SalesInvHeader.FindFirst()then begin
                    if PAGE.RunModal(PAGE::"Posted Sales Shipments", SalesInvHeader) = ACTION::LookupOK then begin
                        Rec."Shipment No.":=SalesInvHeader."No.";
                    end;
                end;
            end;
        }
        field(50025; "Container No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "Rejected Vehical"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "Final Destination"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        modify("Location Code")
        {
        trigger OnAfterValidate()
        var
            UserSetup: Record "User Setup";
        begin
        // if UserSetup.Get(UserId) then begin
        //     if (UserSetup."Location Filter" = false) and (Rec."Location Code" = 'FOOD') then
        //         Error('You are not allowed to select "FOOD" as Location.');
        // end;
        end;
        }
    }
    trigger OnInsert()
    var
        myInt: Integer;
    begin
    // Validate("Location Code", 'HO');
    end;
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
        S: Record "Sales Line";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
    var journal: Record "Gen. Journal Line";
    j: Page 18557;
}
