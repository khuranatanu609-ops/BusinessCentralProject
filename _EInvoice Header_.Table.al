Table 50019 "EInvoice Header"
{
    //  DrillDownPageID = "EInvoice Subform";
    //LookupPageID = "EInvoice Subform";
    Permissions = TableData "EInvoice Header"=rimd;

    fields
    {
        field(3; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            DataClassification = ToBeClassified;
            // OptionCaption = 'Sales Invoice,Sales Cr Memo,Sales Shipment,Purchse Cr Memo,Delivery Challan';
            // OptionMembers = "Sales Invoice","Sales Cr Memo","Sales Shipment","Purchse Cr Memo","Delivery Challan";
            //  DataClassification = ToBeClassified;
            OptionCaption = 'Sales Invoice,Sales Cr Memo,Sales Shipment,Purchse Cr Memo,Import,Delivery Challan';
            OptionMembers = "Sales Invoice", "Sales Cr Memo", "Sales Shipment", "Purchse Cr Memo", "Import", "Delivery Challan";
        }
        field(6; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
            // OptionCaption = 'Invoice,Credit Note,Debit Note,Sales Shipment';
            // OptionMembers = Invoice,"Credit Note","Debit Note","Sales Shipment";
            OptionCaption = 'Invoice,Credit Note,Debit Note,Import,sales shipment';
            OptionMembers = Invoice, "Credit Note", "Debit Note", "Import", "sales shipment";
        }
        field(7; "Document No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Location Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(9; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Is Eway Bill Generate"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "ACK No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "ACK Date"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "IRN No."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; EInvCancelled; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "EInvCancelled ACK No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "EInvCancelled ACK Date"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "EInvCancelled IRN No."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "QR Code URL"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "QR Code URL Image"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Eway Bill No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Eway Bill Date"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Eway Bill Valid Upto"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Eway Bill Cancelled"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Eway Bill Cancel Date"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Eway Is Part B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Is Transporter Update"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Transporter Id"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Transporter Name"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Vehicle No"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(30; Distance; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Vehicle Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Regular,Over Dimensional Cargo';
            OptionMembers = Regular, "Over Dimensional Cargo";
        }
        field(32; "Trans Doc No"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Trans Doc Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(34; "Trans Mode"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Road,Rail,Air,Ship';
            OptionMembers = Road, Rail, Air, Ship;
        }
        field(35; "EInv Cancel Reason Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Wrong Entry";
        }
        field(36; "EInv Cancel Remark"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Total GST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(38; "IGST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "CGST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(40; "SGST Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(41; "GST Base Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(42; "Other Charge"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(43; "Round Off Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Nett Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Cess Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(61; "Bill of Entry No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(62; "Bill of Entry Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(63; "Shipment Port Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(64; "Seller GST Registration No."; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(65; "Seller Trade Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(66; "Seller Legel Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(81; "Seller Address 1"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(82; "Seller Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(83; "Seller City"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(84; "Seller Pin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(85; "Seller State"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = State;
        }
        field(86; "Seller Location Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Location;

            trigger OnValidate()
            begin
                Location.Reset;
                if Location.Get("Seller Location Code")then begin
                    "Seller Legel Name":=Location.Name;
                    "Seller Trade Name":=Location.Name;
                    "Seller Address 1":=Location.Address;
                    "Seller Address 2":=Location."Address 2";
                    "Seller City":=Location.City;
                    "Seller Pin Code":=Location."Post Code";
                    "Seller State":=Location."State Code";
                    "Seller GST Registration No.":=Location."GST Registration No.";
                    "Seller Email":=Location."E-Mail";
                    "Seller Phone No":=Location."Phone No.";
                    "Seller Country":=Location.County;
                end
                else
                begin
                    "Seller Legel Name":='';
                    "Seller Trade Name":='';
                    "Seller Address 1":='';
                    "Seller Address 2":='';
                    "Seller City":='';
                    "Seller Pin Code":='';
                    "Seller State":='';
                    "Seller GST Registration No.":='';
                    "Seller Email":='';
                    "Seller Phone No":='';
                    "Seller Country":='';
                end;
            end;
        }
        field(87; "Seller Email"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(88; "Seller Phone No"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(101; "Dispatch Location Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Location;

            trigger OnValidate()
            begin
                Location.Reset;
                if Location.Get("Dispatch Location Code")then begin
                    "Dispatch Name":=Location.Name;
                    "Dispatch Address 1":=Location.Address;
                    "Dispatch Address 2":=Location."Address 2";
                    "Dispatch City":=Location.City;
                    "Dispatch Pin Code":=Location."Post Code";
                    "Dispatch State":=Location."State Code";
                    "Dispatch Email":=Location."E-Mail";
                    "Dispatch Phone No":=Location."Phone No.";
                    "Dispatch Country":=Location.County;
                end
                else
                begin
                    "Dispatch Address 1":='';
                    "Dispatch Address 2":='';
                    "Dispatch City":='';
                    "Dispatch Pin Code":='';
                    "Dispatch State":='';
                    "Dispatch Email":='';
                    "Dispatch Phone No":='';
                    "Dispatch Country":='';
                end;
            end;
        }
        field(102; "Dispatch Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(103; "Dispatch Address 1"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(104; "Dispatch Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(105; "Dispatch City"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(106; "Dispatch Pin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(107; "Dispatch State"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = State;
        }
        field(108; "Dispatch Email"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(109; "Dispatch Phone No"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(120; "Buyer Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = if("Entry Type"=filter("Sales Invoice"|"Sales Cr Memo"))Customer
            else if("Entry Type"=filter("Sales Shipment"))Location
            else if("Entry Type"=filter("Purchse Cr Memo"))Vendor;

            trigger OnValidate()
            begin
                if("Entry Type" = "entry type"::"Sales Invoice") or ("Entry Type" = "entry type"::"Sales Cr Memo")then begin
                    Customer.Reset;
                    if Customer.Get("Buyer Code")then begin
                        "Buyer Legel Name":=Customer.Name;
                        "Buyer Trade Name":=Customer.Name;
                        "Buyer Address 1":=Customer.Address;
                        "Buyer Address 2":=Customer."Address 2";
                        "Buyer City":=Customer.City;
                        "Buyer Pin Code":=Customer."Post Code";
                        "Buyer State":=Customer."State Code";
                        "Buyer GST Registration No.":=Customer."GST Registration No.";
                        //"Buyer Email" := Customer."E-Mail";
                        "Buyer Phone No":=Customer."Phone No.";
                        "Buyer Country":=Customer.County;
                    end
                    else
                    begin
                        "Buyer Legel Name":='';
                        "Buyer Trade Name":='';
                        "Buyer Address 1":='';
                        "Buyer Address 2":='';
                        "Buyer City":='';
                        "Buyer Pin Code":='';
                        "Buyer State":='';
                        "Buyer GST Registration No.":='';
                        "Buyer Email":='';
                        "Buyer Phone No":='';
                        "Buyer Country":='';
                    end;
                end;
                if "Entry Type" = "entry type"::"Sales Shipment" then begin
                    Location.Reset;
                    if Location.Get("Buyer Code")then begin
                        "Buyer Legel Name":=Location.Name;
                        "Buyer Trade Name":=Location.Name;
                        "Buyer Address 1":=Location.Address;
                        "Buyer Address 2":=Location."Address 2";
                        "Buyer City":=Location.City;
                        "Buyer Pin Code":=Location."Post Code";
                        "Buyer State":=Location."State Code";
                        "Buyer GST Registration No.":=Location."GST Registration No.";
                        // "Buyer Email" := Location."E-Mail";
                        "Buyer Phone No":=Location."Phone No.";
                        "Buyer Country":=Location.County;
                    end
                    else
                    begin
                        "Buyer Legel Name":='';
                        "Buyer Trade Name":='';
                        "Buyer Address 1":='';
                        "Buyer Address 2":='';
                        "Buyer City":='';
                        "Buyer Pin Code":='';
                        "Buyer State":='';
                        "Buyer GST Registration No.":='';
                        "Buyer Email":='';
                        "Buyer Phone No":='';
                        "Buyer Country":='';
                    end;
                end;
                if("Entry Type" = "entry type"::"Delivery Challan")then begin
                    Vendor.Reset;
                    if Vendor.Get("Buyer Code")then begin
                        "Buyer Legel Name":=Vendor.Name;
                        "Buyer Trade Name":=Vendor.Name;
                        "Buyer Address 1":=Vendor.Address;
                        "Buyer Address 2":=Vendor."Address 2";
                        "Buyer City":=Vendor.City;
                        "Buyer Pin Code":=Vendor."Post Code";
                        "Buyer State":=Vendor."State Code";
                        "Buyer GST Registration No.":=Vendor."GST Registration No.";
                        // "Buyer Email" := Location."E-Mail";
                        "Buyer Phone No":=Vendor."Phone No.";
                        "Buyer Country":=Vendor."Country/Region Code";
                    end
                    else
                    begin
                        "Buyer Legel Name":='';
                        "Buyer Trade Name":='';
                        "Buyer Address 1":='';
                        "Buyer Address 2":='';
                        "Buyer City":='';
                        "Buyer Pin Code":='';
                        "Buyer State":='';
                        "Buyer GST Registration No.":='';
                        "Buyer Email":='';
                        "Buyer Phone No":='';
                        "Buyer Country":='';
                    end;
                end;
                if "Entry Type" = "entry type"::"Purchse Cr Memo" then begin
                    Vendor.Reset;
                    if Vendor.Get("Buyer Code")then begin
                        "Buyer Legel Name":=Vendor.Name;
                        "Buyer Trade Name":=Vendor.Name;
                        "Buyer Address 1":=Vendor.Address;
                        "Buyer Address 2":=Vendor."Address 2";
                        "Buyer City":=Vendor.City;
                        "Buyer Pin Code":=Vendor."Post Code";
                        "Buyer State":=Vendor."State Code";
                        "Buyer GST Registration No.":=Vendor."GST Registration No.";
                        //"Buyer Email" := Vendor."E-Mail";
                        "Buyer Phone No":=Vendor."Phone No.";
                        "Buyer Country":=Vendor.County;
                    end
                    else
                    begin
                        "Buyer Legel Name":='';
                        "Buyer Trade Name":='';
                        "Buyer Address 1":='';
                        "Buyer Address 2":='';
                        "Buyer City":='';
                        "Buyer Pin Code":='';
                        "Buyer State":='';
                        "Buyer GST Registration No.":='';
                        "Buyer Email":='';
                        "Buyer Phone No":='';
                        "Buyer Country":='';
                    end;
                end;
            end;
        }
        field(121; "Buyer GST Registration No."; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(122; "Buyer Trade Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(123; "Buyer Legel Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(124; "Buyer Address 1"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(125; "Buyer Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(126; "Buyer City"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(127; "Buyer Pin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(128; "Buyer State"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = State;
        }
        field(129; "Buyer Email"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(130; "Buyer Phone No"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(141; "Ship Code"; Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = if("Entry Type"=filter("Sales Invoice"|"Sales Cr Memo"))"Ship-to Address".Code where("Customer No."=field("Buyer Code"))
            else if("Entry Type"=filter("Sales Shipment"))Location
            else if("Entry Type"=filter("Purchse Cr Memo"))Vendor;

            trigger OnValidate()
            begin
                if("Entry Type" = "entry type"::"Sales Invoice") or ("Entry Type" = "entry type"::"Sales Cr Memo")then begin
                    if "Ship Code" <> '' then begin
                        ShiptoAddress.Reset;
                        if ShiptoAddress.Get("Buyer Code", "Ship Code")then begin
                            "Ship Trade Name":=ShiptoAddress.Name;
                            "Ship Legel Name":=ShiptoAddress.Name;
                            "Ship Address 1":=ShiptoAddress.Address;
                            "Ship Address 2":=ShiptoAddress."Address 2";
                            "Ship City":=ShiptoAddress.City;
                            "Ship Pin Code":=ShiptoAddress."Post Code";
                            "Ship State":=ShiptoAddress.State;
                            if ShiptoAddress."GST Registration No." <> '' then "Ship GST Registration No.":=ShiptoAddress."GST Registration No."
                            else
                                "Ship GST Registration No.":="Buyer GST Registration No.";
                            // "Ship Email" := ShiptoAddress."E-Mail";
                            "Ship Phone No":=ShiptoAddress."Phone No.";
                            "Ship Country":=ShiptoAddress.County;
                        end
                        else
                        begin
                            "Ship Trade Name":='';
                            "Ship Legel Name":='';
                            "Ship Address 1":='';
                            "Ship Address 2":='';
                            "Ship City":='';
                            "Ship Pin Code":='';
                            "Ship State":='';
                            "Ship GST Registration No.":='';
                            "Ship Email":='';
                            "Ship Phone No":='';
                            "Ship Country":='';
                        end;
                    end
                    else if Customer.Get("Buyer Code")then begin
                            "Ship Trade Name":=Customer.Name;
                            "Ship Legel Name":=Customer.Name;
                            "Ship Address 1":=Customer.Address;
                            "Ship Address 2":=Customer."Address 2";
                            "Ship City":=Customer.City;
                            "Ship Pin Code":=Customer."Post Code";
                            "Ship State":=Customer."State Code";
                            "Ship GST Registration No.":=Customer."GST Registration No.";
                            //"Ship Email" := Customer."E-Mail";
                            "Ship Phone No":=Customer."Phone No.";
                            "Ship Country":=Customer.County;
                        end;
                end;
                if "Entry Type" = "entry type"::"Sales Shipment" then begin
                    Location.Reset;
                    if Location.Get("Ship Code")then begin
                        "Ship Trade Name":=Location.Name;
                        "Ship Legel Name":=Location.Name;
                        "Ship Address 1":=Location.Address;
                        "Ship Address 2":=Location."Address 2";
                        "Ship City":=Location.City;
                        "Ship Pin Code":=Location."Post Code";
                        "Ship State":=Location."State Code";
                        "Ship GST Registration No.":=Location."GST Registration No.";
                        // "Ship Email" := Location."E-Mail";
                        "Ship Phone No":=Location."Phone No.";
                        "Ship Country":=Location.County;
                    end
                    else
                    begin
                        "Ship Trade Name":='';
                        "Ship Legel Name":='';
                        "Ship Address 1":='';
                        "Ship Address 2":='';
                        "Ship City":='';
                        "Ship Pin Code":='';
                        "Ship State":='';
                        "Ship GST Registration No.":='';
                        "Ship Email":='';
                        "Ship Phone No":='';
                        "Ship Country":='';
                    end;
                end;
                if("Entry Type" = "entry type"::"Delivery Challan")then begin
                    Vendor.Reset;
                    if Vendor.Get("Ship Code")then begin
                        "Ship Trade Name":=Vendor.Name;
                        "Ship Legel Name":=Vendor.Name;
                        "Ship Address 1":=Vendor.Address;
                        "Ship Address 2":=Vendor."Address 2";
                        "Ship City":=Vendor.City;
                        "Ship Pin Code":=Vendor."Post Code";
                        "Ship State":=Vendor."State Code";
                        "Ship GST Registration No.":=Vendor."GST Registration No.";
                        // "Ship Email" := Location."E-Mail";
                        "Ship Phone No":=Vendor."Phone No.";
                        "Ship Country":=Vendor."Country/Region Code";
                    end
                    else
                    begin
                        "Ship Trade Name":='';
                        "Ship Legel Name":='';
                        "Ship Address 1":='';
                        "Ship Address 2":='';
                        "Ship City":='';
                        "Ship Pin Code":='';
                        "Ship State":='';
                        "Ship GST Registration No.":='';
                        "Ship Email":='';
                        "Ship Phone No":='';
                        "Ship Country":='';
                    end;
                end;
                if "Entry Type" = "entry type"::"Purchse Cr Memo" then begin
                    Vendor.Reset;
                    if Vendor.Get("Buyer Code")then begin
                        "Ship Trade Name":=Vendor.Name;
                        "Ship Legel Name":=Vendor.Name;
                        "Ship Address 1":=Vendor.Address;
                        "Ship Address 2":=Vendor."Address 2";
                        "Ship City":=Vendor.City;
                        "Ship Pin Code":=Vendor."Post Code";
                        "Ship State":=Vendor."State Code";
                        "Ship GST Registration No.":=Vendor."GST Registration No.";
                        // "Ship Email" := Vendor."E-Mail";
                        "Ship Phone No":=Vendor."Phone No.";
                        "Ship Country":=Vendor.County;
                    end
                    else
                    begin
                        "Ship Trade Name":='';
                        "Ship Legel Name":='';
                        "Ship Address 1":='';
                        "Ship Address 2":='';
                        "Ship City":='';
                        "Ship Pin Code":='';
                        "Ship State":='';
                        "Ship GST Registration No.":='';
                        "Ship Email":='';
                        "Ship Phone No":='';
                        "Ship Country":='';
                    end;
                end;
            //kartik Update address
            // if rec."Ship Code" <> '' then begin
            //     if CopyStr(Rec."Ship Code", StrLen(rec."Ship Code") - 2, 3) = 'B2B' then begin
            //         //   Message('yes');
            //         SaleInheader_rec.Reset();
            //         SaleInheader_rec.SetRange("No.", rec."Document No.");
            //         if SaleInheader_rec.FindFirst() then begin
            //             "Ship Legel Name" := SaleInheader_rec."Iffco Whse. Name";
            //             "Ship Address 1" := SaleInheader_rec."Iffco Whse. Address";
            //             "Ship City" := SaleInheader_rec."Iffco Whse. City";
            //             "Ship Pin Code" := SaleInheader_rec."Iffco Post Code";
            //             "Ship State" := SaleInheader_rec."Delivery State";
            //         end;
            //     end;
            // end;
            //kartik Update address
            end;
        }
        field(142; "Ship GST Registration No."; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(143; "Ship Trade Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(144; "Ship Legel Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(145; "Ship Address 1"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(146; "Ship Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(147; "Ship City"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(148; "Ship Pin Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(149; "Ship State"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = State;
        }
        field(150; "GST Customer Type"; Option)
        {
            Caption = 'GST Customer Type';
            DataClassification = ToBeClassified;
            OptionCaption = ',Registered,Export,Deemed Export,SEZ,SEZ Unit,Unregistered,Composition,UIN';
            OptionMembers = , Registered, Export, "Deemed Export", SEZ, "SEZ Unit", Unregistered, Composition, UIN;

            trigger OnValidate()
            var
                InvTransType2: Boolean;
                InvTransType1: Boolean;
            begin
                InvTransType1:=false;
                InvTransType2:=false;
                if("Buyer Legel Name" <> "Ship Legel Name") or ("Buyer Trade Name" <> "Ship Trade Name") or ("Buyer Address 1" <> "Ship Address 1") or ("Buyer Address 2" <> "Ship Address 2") or ("Buyer City" <> "Ship City") or ("Buyer Pin Code" <> "Ship Pin Code") or ("Buyer State" <> "Ship State")then InvTransType1:=true;
                if("Seller Legel Name" <> "Dispatch Name") or ("Seller Address 1" <> "Dispatch Address 1") or ("Seller Address 2" <> "Dispatch Address 2") or ("Seller City" <> "Dispatch City") or ("Seller Pin Code" <> "Dispatch Pin Code") or ("Seller State" <> "Dispatch State")then InvTransType2:=true;
                if InvTransType1 then InvTransactionType:=InvTransactionType::"Bill to-Ship to";
                if InvTransType2 then InvTransactionType:=InvTransactionType::"Bill From-Dispatch From";
                if InvTransType1 and InvTransType2 then InvTransactionType:=InvTransactionType::"Combination of 2 and 3";
                if not InvTransType1 and not InvTransType2 then InvTransactionType:=InvTransactionType::Regular;
            end;
        }
        field(151; "e-Commerce Operator"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(152; "Reverse Charge"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(153; "Ship Email"; Text[70])
        {
            DataClassification = ToBeClassified;
        }
        field(154; "Ship Phone No"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(155; "Currency Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(156; "Seller Country"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(157; "Dispatch Country"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(158; "Buyer Country"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(159; "Ship Country"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(160; "Supplier Refund Option"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(161; "Cess Non Advol Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(162; "State Cess Value"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(163; "Total Discount Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(164; "Total Value In FCNR"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(165; "EwayBill Cancel Code"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Cancelled the order';
            OptionMembers = "Cancelled the order";
        }
        field(166; "EwayBill Cancel Remark"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(167; "Location GST Reg No"; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(168; Transporter; Code[15])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Shipping Agent".Code;

            trigger OnValidate()
            var
                TransporterMethod: Record "Shipping Agent";
            begin
                TransporterMethod.RESET;
                IF TransporterMethod.GET(Transporter)THEN BEGIN
                    "Transporter Name":=TransporterMethod.Name;
                    "Transporter Id":=TransporterMethod."GST Registration No.";
                END
                ELSE
                BEGIN
                    "Transporter Name":='';
                    "Transporter Id":='';
                END;
            end;
        }
        field(169; "IGST On Intra"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(200; "EwayBill BarCode Image"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(201; "EwayBill QrCode Image"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(202; "EwayBillQrCode Url"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(203; "EwayBillBarCode Url"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(204; IsPartA; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(205; InvTransactionType; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Regular,Bill to-Ship to,Bill From-Dispatch From,Combination of 2 and 3';
            OptionMembers = Regular, "Bill to-Ship to", "Bill From-Dispatch From", "Combination of 2 and 3";
        // trigger OnValidate()
        // var
        //     InvTransType: Boolean;
        //     InvTransCustType: Boolean;
        // begin
        //     InvTransType := false;
        //     InvTransCustType := false;
        //     if "Seller Location Code" <> "Dispatch Location Code" then
        //         InvTransType := true;
        //     if ("Buyer GST Registration No." <> "Ship GST Registration No.") or ("Buyer State" <> "Ship State") or ("Buyer Pin Code" <> "Ship Pin Code") or ("Buyer Trade Name" <> "Ship Trade Name") then
        //         InvTransCustType := true;
        //     if InvTransType and InvTransCustType then
        //         InvTransactionType := Invtransactiontype::"Combination of 3 and 4"
        //     else
        //         if InvTransCustType then
        //             InvTransactionType := Invtransactiontype::"Combination of 2 and 3"
        //         else
        //             InvTransactionType := Invtransactiontype::Regular;
        // end;
        }
        field(206; EwbSupplyType; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Inward,Outward';
            OptionMembers = , Inward, Outward;
        }
        field(207; EwbSubSupplyType; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Supply,Import,Export,Job Work,For Own Use,Job work Returns,Sales Return,Others,SKD/CKD/Lots,Line Sales,Recipient  Not Known,Exhibition or Fairs';
            OptionMembers = , Supply, Import, Export, "Job Work", "For Own Use", "Job work Returns", "Sales Return", Others, "SKD/CKD/Lots", "Line Sales", "Recipient  Not Known", "Exhibition or Fairs";
        }
        field(208; EwbDocumentType; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Tax Invoice,Bill of Supply,Bill of Entry,Delivery Challan,Credit Note,Others';
            OptionMembers = , "Tax Invoice", "Bill of Supply", "Bill of Entry", "Delivery Challan", "Credit Note", Others;
        }
        field(209; IsB2CEinvoice; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Driver Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Driver Mobile"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "IsOnlyEWBInvoice"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "IsDeliveryChallan"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; EwbSubSupplyDesc; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry Type", "Document Type", "Document No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
    }
    trigger OnDelete()
    var
        EInvoiceLineEntries: Record "EInvoice Line";
    begin
        TestField("ACK No.", '');
        if "ACK No." <> '' then TestField(EInvCancelled, true);
        EInvoiceLineEntries.Reset;
        EInvoiceLineEntries.SetRange("Entry Type", "Entry Type");
        EInvoiceLineEntries.SetRange("Document Type", "Document Type");
        EInvoiceLineEntries.SetRange("Document No.", "Document No.");
        EInvoiceLineEntries.DeleteAll;
    end;
    var SaleInheader_rec: Record "Sales Invoice Header";
    Location: Record Location;
    Customer: Record Customer;
    ShiptoAddress: Record "Ship-to Address";
    PostCode: Record "Post Code";
    State: Record State;
    Vendor: Record Vendor;
}
