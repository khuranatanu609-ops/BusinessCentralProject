tableextension 50023 "Sales Invoice Header extn" extends "Sales Invoice Header" //OriginalId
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
        field(50004; "GROSS WEIGHT IN KGS"; Code[20])
        {
            Caption = 'GROSS WEIGHT';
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
        field(50008; "Broker Name"; Code[20])
        {
            Caption = 'Broker Code';
            DataClassification = ToBeClassified;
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
            TableRelation = Customer;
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
        field(50026; "FOb Value"; Decimal)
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
        field(50034; "Name Of Transporter"; code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50036; "Policy No."; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50037; "Broker Name 1"; Text[100])
        {
            Caption = 'Broker Name';
            DataClassification = ToBeClassified;
        }
        field(50038; "E-Invocie Cancelled"; Code[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("EInvoice Header"."ACK No." where("Document No."=field("No.")));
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
        field(50041; "E-Invocie ACK"; Code[30])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("EInvoice Header"."ACK No." where("Document No."=field("No.")));
        }
        // field(50041; "Driver Name"; Text[100])
        // {
        //     Caption = 'Driver Name';
        //     DataClassification = ToBeClassified;
        // }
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
        field(50046; "NOTIFY PARTY 1"; Text[100])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Notify Party";
        }
        field(50047; "NOTIFY PARTY 2"; Text[100])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Notify Party";
        }
        field(50048; "To Port of Discharge"; Text[100])
        {
            Caption = 'To Port of Discharge';
            DataClassification = ToBeClassified;
        }
        field(50049; "WORK DESCRIPTION 1"; Text[1000])
        {
            Caption = 'WORK DESCRIPTION';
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
