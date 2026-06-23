tableextension 50011 "purchase header " extends "Purchase Header" //OriginalId
{
    fields
    {
        field(50000; "PB Order Type"; Code[20])
        {
            Caption = 'Order Type';
            DataClassification = ToBeClassified;
            TableRelation = "Option Master".Code where(Type=const("PO Type"));
        }
        field(50002; Destination; Code[20])
        {
            Caption = 'Destination';
            DataClassification = ToBeClassified;
        }
        field(50003; Transportation; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Transportation Method"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Transporter Name"; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "From Arrival"; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Broker Name"; Text[40])
        {
            DataClassification = ToBeClassified;
        }
        field(50008; Brokerage; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Delivery Terms"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',FOR, EXMILL,FOB,CIF';
            OptionMembers = "", FOR, EXMINLL, FOB, CIF;
        }
        field(50010; "Cash Discount"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; Deduction; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Short Close"; Boolean)
        {
        }
        field(50013; Discount; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Ex.Invoice No."; Text[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Control Sample"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "Skip Gate Enrty"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "Validity Days"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Get Recipt No."; Code[20])
        {
        }
        field(50020; "LR/RR No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50021; "LR/RR Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(50022; "Mandi Invoice No."; code[20])
        {
            Caption = 'Mandi Invoice No.';
            DataClassification = ToBeClassified;
        }
        field(50023; "Broker code "; code[20])
        {
            Caption = 'Broker Code.';
            DataClassification = ToBeClassified;
            TableRelation = Vendor where("Vendor Posting Group"=filter('BROKER'));

            trigger OnValidate()
            var
                venRec: Record Vendor;
            begin
                if venRec.get(rec."Broker code ")then rec.Validate("Broker Name", venRec.Name);
                rec.Modify();
            end;
        }
        field(50024; "Vendor Invoice Date"; Date)
        {
        }
        field(50025; "Souda"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "Prepared by"; Text[50])
        {
            Caption = 'Prepared by';
            DataClassification = ToBeClassified;
        }
        field(50027; "Referred by"; Text[50])
        {
            Caption = 'Referred by';
            DataClassification = ToBeClassified;
        }
        field(50028; "Referred by Phone No"; Code[20])
        {
            Caption = 'Referred by Phone No';
            DataClassification = ToBeClassified;
        }
        // field(50023; "Vehicle No. "; Code[10])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50020; "New Location Code"; Code[20])
        // {
        //     Caption = 'Location Code';
        //     trigger OnLookup()
        //     var
        //         UserSetup: Record "User Setup";
        //         LocationRec: Record Location;
        //     begin
        //         // Get the current user's setup
        //         if UserSetup.Get(UserId) then begin
        //             LocationRec.Reset();
        //             if UserSetup."Location Filter" then
        //                 LocationRec.SetFilter(Code, '<>%1', 'FOOD');
        //             if LocationRec.FindFirst() then begin
        //                 if PAGE.RunModal(PAGE::"Location List", LocationRec) = ACTION::LookupOK then begin
        //                     Rec."New Location Code" := LocationRec.Code;
        //                     Rec."Location Code" := LocationRec.Code;
        //                 end;
        //             end;
        //         end;
        //     end;
        // }
        field(50029; Narration; Text[1000])
        {
            Caption = 'Narration';
            DataClassification = ToBeClassified;
        }
        field(50030; "Expence Vendor"; Decimal)
        {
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
        // modify("No.")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         myInt: Integer;
        //     begin
        //         if "No. Series" = 'SP-RTE' then begin
        //             Rec."Location Code" := 'FOOD';
        //             Rec."PB Order Type" := 'FD-SERV';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD');
        //             // Rec.Validate("PB Order Type", 'FD-SERV');
        //         end;
        //         if "No. Series" = 'P-RTE-PAC' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'PI-RTE-ST' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'ST-INL' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'PO-FOOD' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'PO-FOOD' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'STORE';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'STORE');
        //         end;
        //     end;
        // }
        // modify("No. Series")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         myInt: Integer;
        //     begin
        //         if "No. Series" = 'SP-RTE' then begin
        //             Rec."Location Code" := 'FOOD';
        //             Rec."PB Order Type" := 'FD-SERV';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD');
        //             // Rec.Validate("PB Order Type", 'FD-SERV');
        //         end;
        //         if "No. Series" = 'P-RTE-PAC' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'PI-RTE-ST' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'ST-INL' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'PO-FOOD' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'PACKING';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'PACKING');
        //         end;
        //         if "No. Series" = 'PO-FOOD' then begin
        //             Rec."Location Code" := 'FOOD-STORE';
        //             Rec."PB Order Type" := 'STORE';
        //             rec.Modify();
        //             // Rec.Validate("Location Code", 'FOOD-STORE');
        //             // Rec.Validate("PB Order Type", 'STORE');
        //         end;
        //     end;
        // }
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
        modify("Vendor Shipment No.")
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            CLEAR(REC."Vendor Shipment No.");
            if Rec.Get("No.")then REC."Vendor Shipment No.":=Rec."Vendor Invoice No.";
        end;
        }
    }
    trigger OnDelete()
    var
        myInt: Integer;
    // UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
    var UserSetup: Record "User Setup";
}
