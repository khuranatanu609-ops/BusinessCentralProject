tableextension 50002 SalesHeaderEXt extends "Sales Header"
{
    fields
    {
        field(50000; "Short Close"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Port of loading"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Port of Discharge"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "END USER"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "SUPPLY MEANT"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "DISTRICT CODE"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Broker Code"; Code[20])
        {
            Caption = 'Broker Code.';
            DataClassification = ToBeClassified;
            TableRelation = Vendor where("Vendor Posting Group"=filter('BROKER'));

            trigger OnValidate()
            var
                venRec: Record Vendor;
            begin
                if venRec.get(rec."Broker code")then rec.Validate("Broker Name ", venRec.Name);
                rec.Modify();
            end;
        }
        field(50009; "Delivery Terms"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',FOR, EXMILL,FOB,CIF,TL,EXPORT';
            OptionMembers = "", FOR, EXMINLL, FOB, CIF, TL, EXPORT;
        }
        field(50010; "Discount"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; Commison; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Notify Party"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Notify Party';
        // TableRelation = Customer;
        }
        field(50013; "Final Destination"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Delivery "; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',FOB, CIF,CFR,DDU';
            OptionMembers = "", FOB, CIF, CFR, DDU;
        }
        field(50015; PAYMENT; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "HS CODE"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "UK TARRIF CODE"; CODE[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "PRE-CARRIAGE BY"; CODE[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "VESSEL & VOYAGE NO."; CODE[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "EPCG LICENCE"; CODE[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "Container No."; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Notify Party 1"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50023; "Notify Party 2"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Notify Party 3"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Notify Party 4"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "FOb Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50027; Deduction; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Seal No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50029; "Port code"; Text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50030; "Shipping bill Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50031; "Loading Slip No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50032; "Shipping No.vt"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50033; "Validity Days"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50034; "Name Of Transporter"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50035; "Your Reference Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        // field(50036;"")
        field(50036; "Policy No."; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50037; "Broker Name "; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50038; "Transporter Name"; Text[100])
        {
            Caption = 'Transporter Name';
            DataClassification = ToBeClassified;
        }
        field(50039; "Driver Number"; Code[50])
        {
            Caption = 'Driver Number';
            DataClassification = ToBeClassified;
        }
        field(50040; "Driver Name"; Text[100])
        {
            Caption = 'Driver Name';
            DataClassification = ToBeClassified;
        }
        field(50042; "Country of final Destination"; Text[100])
        {
            Caption = 'Country of final Destination';
            DataClassification = ToBeClassified;
        }
        field(50043; "Place of Receipt by pre-carrier"; Text[100])
        {
            Caption = 'Place of Receipt by pre-carrier';
            DataClassification = ToBeClassified;
        }
        field(50044; "Terms of Delivery and Payment"; Text[100])
        {
            Caption = 'Terms of Delivery and Payment';
            DataClassification = ToBeClassified;
        }
        field(50045; "Sales Contract"; Text[100])
        {
            Caption = 'Sales Contract';
            DataClassification = ToBeClassified;
        }
        field(50046; "WORK DESCRIPTION 1"; Text[1000])
        {
            Caption = 'WORK DESCRIPTION';
            DataClassification = ToBeClassified;
        }
        field(50047; "To Port of Discharge"; Text[100])
        {
            Caption = 'To Port ';
            DataClassification = ToBeClassified;
        }
        field(50050; "Dispatch From "; Text[100])
        {
            Caption = 'Dispatch From ';
            DataClassification = ToBeClassified;
        }
        field(50051; Narration; Text[1000])
        {
            Caption = 'Narration';
            DataClassification = ToBeClassified;
        }
        modify("Document Date")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            if Rec."Document Type" = rec."Document Type"::Order then if rec."Order Date" > rec."Document Date" then Error('Please select different date');
        end;
        }
        modify("Due Date")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            if Rec."Document Type" = rec."Document Type"::Order then if rec."Order Date" > rec."Due Date" then Error('Please select different date');
        end;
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
        modify("Order Date")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            if Rec."Document Type" = rec."Document Type"::Order then if rec."Order Date" > rec."Order Date" then Error('Please select different date');
        end;
        }
        modify("Posting Date")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            if Rec."Document Type" = rec."Document Type"::Order then if rec."Order Date" > rec."Posting Date" then Error('Please select different date');
        end;
        }
        modify("Shipping No.")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            Rec."Shipping No.vt":=Rec."Shipping No.";
        end;
        }
    }
    trigger OnAfterModify()
    var
    begin
        if rec."Posting No." <> '' then if xRec."Posting No." <> rec."Posting No." then Error('Invoice no. ' + rec."Posting No." + ' is already assign on this order');
    end;
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Have Note Permison');
    end;
}
