tableextension 50017 PostedGateEntryHeaderExt extends "Posted Gate Entry Header"
{
    fields
    {
        field(50000; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
        }
        field(50001; "Vendor Name"; code[50])
        {
            Caption = 'Vendor Name';
            DataClassification = ToBeClassified;
            TableRelation = Vendor.Name;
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
        }
        field(50010; "Challan Date"; Date)
        {
            Caption = 'Challan Date';
            DataClassification = CustomerContent;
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
            DataClassification = ToBeClassified;
        }
        field(50020; "Made of Transport"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "Driver Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Driver Mobile No."; Code[12])
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Transport Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Shipment No."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Container No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "Final Destination"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50090; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50091; PreQuality; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50093; "Status"; text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(50094; "New Source No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "New Status";Enum "Gate Entry Status")
        {
            FieldClass = FlowField;
            CalcFormula = min("Posted Gate Entry Line".Status where("Gate Entry No."=field("No.")));
        }
        field(50096; "Unloding Status"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50097; "Rejatoion Status"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50098; "Bill Qty"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gate Entry Item Line"."Actual Quantity" where("Gate Entry No."=field("No.")));
        }
        field(50099; "Bill Rate"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = lookup("Purchase Line"."Unit Price (LCY)" where("New Source No." = field()));
        }
        field(50100; "Loading"; Boolean)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
        field(50101; "Gross Weight"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
        field(50102; "TARE Weight"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
        field(50103; "Net Weight"; Decimal)
        {
        // FieldClass = FlowField;
        // CalcFormula = exist("Loading Details"."Gate Entry No." where("Gate Entry No." = field("Gate Entry No.")));
        }
    }
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
}
