Table 50040 "Search Master Data"
{
    Caption = 'Search Master Data';
    DataClassification = ToBeClassified;
    Permissions = tabledata "Search Master Data"=RIMD;

    fields
    {
        field(3; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Customer,Vendor,Item,Shipping Address,Transpoter,ILE,Address Book,Employyee,Bank,Narration';
            OptionMembers = " ", Customer, Vendor, Item, "Shipping Address", Transpoter, ILE, "Address Book", Employyee, Bank, Narration;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Phone No."; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "E-Mail ID"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Customer Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Company Name`"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "No."; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnLookup()
            begin
                if Type = Type::Customer then begin
                    Clear(CustomerList);
                    Customer_Rec.SetRange("No.", "No.");
                    if Customer_Rec.FindFirst then begin
                        CustomerList.SetTableview(Customer_Rec);
                        CustomerList.Run;
                    end;
                end
                else if Type = Type::Vendor then begin
                        Clear(VendorCard);
                        Vendor_Rec.SetRange("No.", "No.");
                        if Vendor_Rec.FindFirst then begin
                            VendorCard.SetTableview(Vendor_Rec);
                            VendorCard.Run;
                        end;
                    end
                    else if Type = Type::Item then begin
                            Clear(ItemCard);
                            ItemRec.SetRange("No.", "No.");
                            if ItemRec.FindFirst then begin
                                ItemCard.SetTableview(ItemRec);
                                ItemCard.Run;
                            end;
                        end
                        else if Type = Type::"Address Book" then begin
                            // Clear(AddressBookCard);
                            // AddressBook_Rec.SetRange("No.", "No.");
                            // if AddressBook_Rec.FindFirst then begin
                            //     AddressBookCard.SetTableview(AddressBook_Rec);
                            //     AddressBookCard.Run;
                            // end;
                            end
                            else if Type = Type::Bank then begin
                                    Clear(BankAccountCard);
                                    BankAccount.SetRange("No.", "No.");
                                    if BankAccount.FindFirst then begin
                                        BankAccountCard.SetTableview(BankAccount);
                                        BankAccountCard.Run;
                                    end;
                                    Clear(CustomerBankAccountCard);
                                    CustomerBankAccount.SetRange(Code, "No.");
                                    if CustomerBankAccount.FindFirst then begin
                                        CustomerBankAccountCard.SetTableview(CustomerBankAccount);
                                        CustomerBankAccountCard.Run;
                                    end;
                                    Clear(VendorBankAccountCard);
                                    VendorBankAccount.SetRange(Code, "No.");
                                    if VendorBankAccount.FindFirst then begin
                                        VendorBankAccountCard.SetTableview(VendorBankAccount);
                                        VendorBankAccountCard.Run;
                                    end;
                                end
                                else if Type = Type::ILE then begin
                                        Clear(ITEMledgerpage);
                                        ITEMLedgerEntry.SetRange("Document No.", "No.");
                                        if ITEMLedgerEntry.FindFirst then begin
                                            ITEMledgerpage.SetTableview(ITEMLedgerEntry);
                                            ITEMledgerpage.Run;
                                        end;
                                    end
                                    else if Type = Type::Employyee then begin
                                        // Clear(EmployeeMasterCard);
                                        // EmployeeMaster_Rec.SetRange(Code, "No.");
                                        // if EmployeeMaster_Rec.FindFirst then begin
                                        //     EmployeeMasterCard.SetTableview(EmployeeMaster_Rec);
                                        //     EmployeeMasterCard.Run;
                                        // end;
                                        end
                                        else if Type = Type::"Shipping Address" then begin
                                                Clear(ShiptoAddress);
                                                ShiptoAddress_Rec.SetRange(Code, "No.");
                                                if ShiptoAddress_Rec.FindFirst then begin
                                                    ShiptoAddress.SetTableview(ShiptoAddress_Rec);
                                                    ShiptoAddress.Run;
                                                end;
                                            end
                                            else if Type = Type::Transpoter then begin
                                                // Clear(TransporterDetail);
                                                // TransporterDetails_Rec.SetRange("Transporter List", "No.");
                                                // if TransporterDetails_Rec.FindFirst then begin
                                                //     TransporterDetail.SetTableview(TransporterDetails_Rec);
                                                //     TransporterDetail.Run;
                                                // end;
                                                end
                                                else if Type = Type::Narration then begin
                                                    /* Clear(PostedNarrations);
                                                         PostedNarration.SetRange("Document No.", "No.");
                                                         if PostedNarration.FindFirst then begin
                                                             PostedNarrations.SetTableview(PostedNarration);
                                                             PostedNarrations.Run;
                                                         end;
                                                         */
                                                    end;
            end;
        }
    }
    keys
    {
        key(Key1; Type, "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Line No.")
        {
        }
    }
    fieldgroups
    {
    }
    var DocumentFind: Record "Search Master Data";
    Customer_Rec: Record Customer;
    Vendor_Rec: Record Vendor;
    ItemRec: Record Item;
    Contact_Rec: Record Contact;
    // Driver_Rec: Record Driver;
    // AddressBook_Rec: Record "Address Book";
    // EmployeeMaster_Rec: Record "Employee Master";
    // TransporterDetails_Rec: Record "Transporter Details";
    ShiptoAddress_Rec: Record "Ship-to Address";
    BankAccount: Record "Bank Account";
    CustomerBankAccount: Record "Customer Bank Account";
    VendorBankAccount: Record "Vendor Bank Account";
    ITEMLedgerEntry: Record "Item Ledger Entry";
    ITEMledgerpage: Page "Item Ledger Entries";
    PostedNarration: Record "Posted Narration";
    LineNo: Integer;
    CustomerList: Page "Customer Card";
    VendorCard: Page "Vendor Card";
    ItemCard: Page "Item Card";
    // DriverCard: Page "Driver Card";
    // AddressBookCard: Page "Address Book Card";
    // EmployeeMasterCard: Page "Employee Master Card1";
    // TransporterDetail: Page "Transporter Detail";
    ShiptoAddress: Page "Ship-to Address";
    BankAccountCard: Page "Bank Account Card";
    CustomerBankAccountCard: Page "Customer Bank Account Card";
    VendorBankAccountCard: Page "Vendor Bank Account Card";
    //PostedNarrations: Page "Posted Narrations";
    procedure FindRec(Select_Type: Option "Mobile No.", "E-Mail ID", Name, Company, "Land Line No.", Narrations, All; Insert_Value: Text)
    begin
        DocumentFind.Reset;
        DocumentFind.DeleteAll;
        DocumentFind.Reset;
        LineNo:=1000;
        //PHONE NO.
        if(Select_Type = Select_type::"Mobile No.") or (Select_Type = Select_type::"Land Line No.")then begin
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey("Phone No.");
            Customer_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            // Customer_Rec.Reset;
            // Customer_Rec.SetCurrentkey("Mobile No.");
            // Customer_Rec.SetFilter("Mobile No.", '@*' + Insert_Value + '*');
            // if Customer_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Customer;
            //         "Phone No." := Customer_Rec."Mobile No.";
            //         "E-Mail ID" := Customer_Rec."E-Mail";
            //         "Customer Name" := Customer_Rec.Contact;
            //         "Company Name`" := Customer_Rec.Name;
            //         "No." := Customer_Rec."No.";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Customer_Rec.Next = 0;
            //MK
            // AddressBookMobile(Insert_Value);
            // AddressBookWhatsappMobile(Insert_Value);
            // AddressBookPhoneNo(Insert_Value);
            //MK
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey("Phone No.");
            Vendor_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            //LP
            ItemRec.Reset;
            ItemRec.SetCurrentkey("No.");
            ItemRec.SetFilter("No.", '@*' + Insert_Value + '*');
            if ItemRec.FindFirst then repeat Init;
                    Type:=Type::Item;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ItemRec.Description;
                    "Company Name`":=ItemRec."Description 2";
                    "No.":=ItemRec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ItemRec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("Mobile Phone No.");
            Contact_Rec.SetFilter("Mobile Phone No.", '@*' + Insert_Value + '*');
            if Contact_Rec.FindFirst then repeat Init;
                    //Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Mobile Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey("Phone No.");
            ShiptoAddress_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            // Driver_Rec.Reset;
            // Driver_Rec.SetCurrentkey("Mobile No");
            // Driver_Rec.SetFilter("Mobile No", '@*' + Insert_Value + '*');
            // if Driver_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Driver;
            //         "Phone No." := Driver_Rec."Mobile No";
            //         "E-Mail ID" := Driver_Rec.Email;
            //         "Customer Name" := Driver_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := Driver_Rec."Driver Id";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Driver_Rec.Next = 0;
            ITEMLedgerEntry.Reset;
            ITEMLedgerEntry.SetCurrentkey("Document No.");
            ITEMLedgerEntry.SetFilter("Document No.", '@*' + Insert_Value + '*');
            if ITEMLedgerEntry.FindFirst then repeat Init;
                    Type:=Type::ILE;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ITEMLedgerEntry.Description;
                    "Company Name`":=ITEMLedgerEntry."Vendor Name";
                    "No.":=ITEMLedgerEntry."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ITEMLedgerEntry.Next = 0;
            // TransporterDetails_Rec.Reset;
            // TransporterDetails_Rec.SetCurrentkey("Mobile No.");
            // TransporterDetails_Rec.SetFilter("Mobile No.", '@*' + Insert_Value + '*');
            // if TransporterDetails_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Transpoter;
            //         "Phone No." := TransporterDetails_Rec."Mobile No.";
            //         "E-Mail ID" := '';
            //         "Customer Name" := TransporterDetails_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := TransporterDetails_Rec."Transporter List";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until TransporterDetails_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Phone No");
            // EmployeeMaster_Rec.SetFilter("Phone No", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Phone No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Mobile No");
            // EmployeeMaster_Rec.SetFilter("Mobile No", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Company Mobile No.");
            // EmployeeMaster_Rec.SetFilter("Company Mobile No.", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Compan_s Mobile No.";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey("Phone No.");
            BankAccount.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name;
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey("Phone No.");
            CustomerBankAccount.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name;
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey("Phone No.");
            VendorBankAccount.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name;
                    "Company Name`":='';
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
        end;
        //E-MailID
        if Select_Type = Select_type::"E-Mail ID" then begin
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey("E-Mail");
            Customer_Rec.SetRange("E-Mail", Insert_Value);
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            //MK
            //AddressBookEmail(Insert_Value);
            //MK
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey("E-Mail");
            Vendor_Rec.SetRange("E-Mail", Insert_Value);
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            ITEMLedgerEntry.Reset;
            ITEMLedgerEntry.SetCurrentkey(Description);
            ITEMLedgerEntry.SetFilter(Description, '@*' + Insert_Value + '*');
            if ITEMLedgerEntry.FindFirst then repeat Init;
                    Type:=Type::ILE;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ITEMLedgerEntry.Description;
                    "Company Name`":=ITEMLedgerEntry."Vendor Name";
                    "No.":=ITEMLedgerEntry."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ITEMLedgerEntry.Next = 0;
            // Vendor_Rec.Reset;
            // Vendor_Rec.SetCurrentkey("E-Mail CC");
            // Vendor_Rec.SetRange("E-Mail CC", Insert_Value);
            // if Vendor_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Vendor;
            //         "Phone No." := Vendor_Rec."Phone No.";
            //         "E-Mail ID" := Vendor_Rec."E-Mail CC";
            //         "Customer Name" := Vendor_Rec.Contact;
            //         "Company Name`" := Vendor_Rec.Name;
            //         "No." := Vendor_Rec."No.";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Vendor_Rec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("E-Mail");
            Contact_Rec.SetRange("E-Mail", Insert_Value);
            if Contact_Rec.FindFirst then repeat Init;
                    //   Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("E-Mail 2");
            Contact_Rec.SetRange("E-Mail 2", Insert_Value);
            if Contact_Rec.FindFirst then repeat Init;
                    //  Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail 2";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey("E-Mail");
            ShiptoAddress_Rec.SetRange("E-Mail", Insert_Value);
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            // Driver_Rec.Reset;
            // Driver_Rec.SetCurrentkey(Email);
            // Driver_Rec.SetRange(Email, Insert_Value);
            // if Driver_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Driver;
            //         "Phone No." := Driver_Rec."Mobile No";
            //         "E-Mail ID" := Driver_Rec.Email;
            //         "Customer Name" := Driver_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := Driver_Rec."Driver Id";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Driver_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Email Id 1");
            // EmployeeMaster_Rec.SetRange("Email Id 1", Insert_Value);
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Phone No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Email Id 2");
            // EmployeeMaster_Rec.SetRange("Email Id 2", Insert_Value);
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 2";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey("E-Mail");
            BankAccount.SetRange("E-Mail", Insert_Value);
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name;
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey("E-Mail");
            CustomerBankAccount.SetRange("E-Mail", Insert_Value);
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name;
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey("E-Mail");
            VendorBankAccount.SetRange("E-Mail", Insert_Value);
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name;
                    "Company Name`":='';
                    "No.":=VendorBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
        end;
        //Name
        if(Select_Type = Select_type::Name) or (Select_Type = Select_type::Company)then begin
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey(Contact);
            Customer_Rec.SetFilter(Contact, '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            //MK
            // AddressBookName(Insert_Value);
            //MK
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey(Name);
            Customer_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey("Name 2");
            Customer_Rec.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec."Name 2";
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey(Contact);
            Vendor_Rec.SetFilter(Contact, '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey(Name);
            Vendor_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey("Name 2");
            Vendor_Rec.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec."Name 2";
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            //LP
            ItemRec.Reset;
            ItemRec.SetCurrentkey(Description);
            ItemRec.SetFilter(Description, '@*' + Insert_Value + '*');
            if ItemRec.FindFirst then repeat Init;
                    Type:=Type::Item;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ItemRec.Description;
                    "Company Name`":=ItemRec."Description 2";
                    "No.":=ItemRec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ItemRec.Next = 0;
            ItemRec.Reset;
            ItemRec.SetCurrentkey("Description 2");
            ItemRec.SetFilter("Description 2", '@*' + Insert_Value + '*');
            if ItemRec.FindFirst then repeat Init;
                    Type:=Type::Item;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ItemRec.Description;
                    "Company Name`":=ItemRec."Description 2";
                    "No.":=ItemRec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ItemRec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey(Contact);
            ShiptoAddress_Rec.SetFilter(Contact, '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey(Name);
            ShiptoAddress_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey("Name 2");
            ShiptoAddress_Rec.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec."Name 2";
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            ITEMLedgerEntry.Reset;
            ITEMLedgerEntry.SetCurrentkey("Vendor Name");
            ITEMLedgerEntry.SetFilter("Vendor Name", '@*' + Insert_Value + '*');
            if ITEMLedgerEntry.FindFirst then repeat Init;
                    Type:=Type::ILE;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ITEMLedgerEntry.Description;
                    "Company Name`":=ITEMLedgerEntry."Vendor Name";
                    "No.":=ITEMLedgerEntry."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ITEMLedgerEntry.Next = 0;
            ITEMLedgerEntry.Reset;
            ITEMLedgerEntry.SetCurrentkey(Description);
            ITEMLedgerEntry.SetFilter(Description, '@*' + Insert_Value + '*');
            if ITEMLedgerEntry.FindFirst then repeat Init;
                    Type:=Type::ILE;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ITEMLedgerEntry.Description;
                    "Company Name`":=ITEMLedgerEntry."Vendor Name";
                    "No.":=ITEMLedgerEntry."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ITEMLedgerEntry.Next = 0;
            // EmployeeMaster_Rec.SetCurrentkey("First Name");
            // EmployeeMaster_Rec.SetFilter("First Name", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Last Name");
            // EmployeeMaster_Rec.SetFilter("Last Name", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Company Name");
            // EmployeeMaster_Rec.SetFilter("Company Name", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey(Name);
            BankAccount.SetFilter(Name, '@*' + Insert_Value + '*');
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name + ' ' + BankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey("Name 2");
            BankAccount.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name + ' ' + BankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey(Name);
            CustomerBankAccount.SetFilter(Name, '@*' + Insert_Value + '*');
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name + ' ' + CustomerBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey(Name);
            VendorBankAccount.SetFilter(Name, '@*' + Insert_Value + '*');
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name + ' ' + VendorBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=VendorBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey("Name 2");
            CustomerBankAccount.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name + ' ' + CustomerBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey("Name 2");
            VendorBankAccount.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name + ' ' + VendorBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=VendorBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
        end;
        if Select_Type = Select_type::Narrations then begin
            PostedNarration.Reset;
            PostedNarration.SetCurrentkey(Narration);
            PostedNarration.SetFilter(Narration, '@*' + Insert_Value + '*');
            if PostedNarration.FindFirst then repeat Init;
                    Type:=Type::Narration;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=PostedNarration.Narration;
                    ;
                    "Company Name`":='';
                    "No.":=PostedNarration."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until PostedNarration.Next = 0;
        end;
        //ALL
        if Select_Type = Select_type::All then begin
            //MK
            // AddressBookEmail(Insert_Value);
            // AddressBookMobile(Insert_Value);
            // AddressBookName(Insert_Value);
            // AddressBookPhoneNo(Insert_Value);
            // AddressBookWhatsappMobile(Insert_Value);
            //MK
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey("Phone No.");
            Customer_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            // Customer_Rec.Reset;
            // Customer_Rec.SetCurrentkey("Mobile No.");
            // Customer_Rec.SetFilter("Mobile No.", '@*' + Insert_Value + '*');
            // if Customer_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Customer;
            //         "Phone No." := Customer_Rec."Mobile No.";
            //         "E-Mail ID" := Customer_Rec."E-Mail";
            //         "Customer Name" := Customer_Rec.Contact;
            //         "Company Name`" := Customer_Rec.Name;
            //         "No." := Customer_Rec."No.";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Customer_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey("Phone No.");
            Vendor_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            ItemRec.Reset;
            ItemRec.SetCurrentkey(Description);
            ItemRec.SetFilter(Description, '@*' + Insert_Value + '*');
            if ItemRec.FindFirst then repeat Init;
                    Type:=Type::Item;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ItemRec.Description;
                    "Company Name`":=ItemRec."Description 2";
                    "No.":=ItemRec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ItemRec.Next = 0;
            ItemRec.Reset;
            ItemRec.SetCurrentkey("No.");
            ItemRec.SetFilter("No.", '@*' + Insert_Value + '*');
            if ItemRec.FindFirst then repeat Init;
                    Type:=Type::Item;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ItemRec.Description;
                    "Company Name`":=ItemRec."Description 2";
                    "No.":=ItemRec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ItemRec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("Phone No.");
            Contact_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if Contact_Rec.FindFirst then repeat Init;
                    //  Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("Mobile Phone No.");
            Contact_Rec.SetFilter("Mobile Phone No.", '@*' + Insert_Value + '*');
            if Contact_Rec.FindFirst then repeat Init;
                    //  Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Mobile Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey("Phone No.");
            ShiptoAddress_Rec.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            ITEMLedgerEntry.Reset;
            ITEMLedgerEntry.SetCurrentkey("Document No.");
            ITEMLedgerEntry.SetFilter("Document No.", '@*' + Insert_Value + '*');
            if ITEMLedgerEntry.FindFirst then repeat Init;
                    Type:=Type::ILE;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=ITEMLedgerEntry.Description;
                    "Company Name`":=ITEMLedgerEntry."Vendor Name";
                    "No.":=ITEMLedgerEntry."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ITEMLedgerEntry.Next = 0;
            // Driver_Rec.Reset;
            // Driver_Rec.SetCurrentkey("Phone No");
            // Driver_Rec.SetFilter("Phone No", '@*' + Insert_Value + '*');
            // if Driver_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Driver;
            //         "Phone No." := Driver_Rec."Phone No";
            //         "E-Mail ID" := Driver_Rec.Email;
            //         "Customer Name" := Driver_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := Driver_Rec."Driver Id";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Driver_Rec.Next = 0;
            // TransporterDetails_Rec.Reset;
            // TransporterDetails_Rec.SetCurrentkey("Mobile No.");
            // TransporterDetails_Rec.SetFilter("Mobile No.", '@*' + Insert_Value + '*');
            // if TransporterDetails_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Transpoter;
            //         "Phone No." := TransporterDetails_Rec."Mobile No.";
            //         "E-Mail ID" := '';
            //         "Customer Name" := TransporterDetails_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := TransporterDetails_Rec."Transporter List";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until TransporterDetails_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Phone No");
            // EmployeeMaster_Rec.SetFilter("Phone No", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Phone No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Mobile No");
            // EmployeeMaster_Rec.SetFilter("Mobile No", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Company Mobile No.");
            // EmployeeMaster_Rec.SetFilter("Company Mobile No.", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Compan_s Mobile No.";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey("Phone No.");
            BankAccount.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name;
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey("Phone No.");
            CustomerBankAccount.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name;
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey("Phone No.");
            VendorBankAccount.SetFilter("Phone No.", '@*' + Insert_Value + '*');
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name;
                    "Company Name`":='';
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey("E-Mail");
            Customer_Rec.SetRange("E-Mail", Insert_Value);
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey("E-Mail");
            Vendor_Rec.SetRange("E-Mail", Insert_Value);
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            // Vendor_Rec.Reset;
            // Vendor_Rec.SetCurrentkey("E-Mail CC");
            // Vendor_Rec.SetRange("E-Mail CC", Insert_Value);
            // if Vendor_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Vendor;
            //         "Phone No." := Vendor_Rec."Phone No.";
            //         "E-Mail ID" := Vendor_Rec."E-Mail CC";
            //         "Customer Name" := Vendor_Rec.Contact;
            //         "Company Name`" := Vendor_Rec.Name;
            //         "No." := Vendor_Rec."No.";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Vendor_Rec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("E-Mail");
            Contact_Rec.SetRange("E-Mail", Insert_Value);
            if Contact_Rec.FindFirst then repeat Init;
                    // Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            Contact_Rec.Reset;
            Contact_Rec.SetCurrentkey("E-Mail 2");
            Contact_Rec.SetRange("E-Mail 2", Insert_Value);
            if Contact_Rec.FindFirst then repeat Init;
                    // Type := Type::Contact;
                    "Phone No.":=Contact_Rec."Phone No.";
                    "E-Mail ID":=Contact_Rec."E-Mail 2";
                    "Customer Name":=Contact_Rec.Name;
                    "Company Name`":='';
                    "No.":=Contact_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Contact_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey("E-Mail");
            ShiptoAddress_Rec.SetRange("E-Mail", Insert_Value);
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            // Driver_Rec.Reset;
            // Driver_Rec.SetCurrentkey(Email);
            // Driver_Rec.SetRange(Email, Insert_Value);
            // if Driver_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Driver;
            //         "Phone No." := Driver_Rec."Mobile No";
            //         "E-Mail ID" := Driver_Rec.Email;
            //         "Customer Name" := Driver_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := Driver_Rec."Driver Id";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Driver_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Email Id 1");
            // EmployeeMaster_Rec.SetRange("Email Id 1", Insert_Value);
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Phone No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Email Id 2");
            // EmployeeMaster_Rec.SetRange("Email Id 2", Insert_Value);
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 2";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey("E-Mail");
            BankAccount.SetRange("E-Mail", Insert_Value);
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name;
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey("E-Mail");
            CustomerBankAccount.SetRange("E-Mail", Insert_Value);
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name;
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey("E-Mail");
            VendorBankAccount.SetRange("E-Mail", Insert_Value);
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name;
                    "Company Name`":='';
                    "No.":=VendorBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey(Contact);
            Customer_Rec.SetFilter(Contact, '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey(Name);
            Customer_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec.Name;
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            Customer_Rec.Reset;
            Customer_Rec.SetCurrentkey("Name 2");
            Customer_Rec.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if Customer_Rec.FindFirst then repeat Init;
                    Type:=Type::Customer;
                    "Phone No.":=Customer_Rec."Phone No.";
                    "E-Mail ID":=Customer_Rec."E-Mail";
                    "Customer Name":=Customer_Rec.Contact;
                    "Company Name`":=Customer_Rec."Name 2";
                    "No.":=Customer_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Customer_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey(Contact);
            Vendor_Rec.SetFilter(Contact, '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey(Name);
            Vendor_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec.Name;
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            Vendor_Rec.Reset;
            Vendor_Rec.SetCurrentkey("Name 2");
            Vendor_Rec.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if Vendor_Rec.FindFirst then repeat Init;
                    Type:=Type::Vendor;
                    "Phone No.":=Vendor_Rec."Phone No.";
                    "E-Mail ID":=Vendor_Rec."E-Mail";
                    "Customer Name":=Vendor_Rec.Contact;
                    "Company Name`":=Vendor_Rec."Name 2";
                    "No.":=Vendor_Rec."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until Vendor_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey(Contact);
            ShiptoAddress_Rec.SetFilter(Contact, '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey(Name);
            ShiptoAddress_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec.Name;
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            ShiptoAddress_Rec.Reset;
            ShiptoAddress_Rec.SetCurrentkey("Name 2");
            ShiptoAddress_Rec.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if ShiptoAddress_Rec.FindFirst then repeat Init;
                    Type:=Type::"Shipping Address";
                    "Phone No.":=ShiptoAddress_Rec."Phone No.";
                    "E-Mail ID":=ShiptoAddress_Rec."E-Mail";
                    "Customer Name":=ShiptoAddress_Rec."Name 2";
                    "Company Name`":='';
                    "No.":=ShiptoAddress_Rec.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until ShiptoAddress_Rec.Next = 0;
            // Driver_Rec.Reset;
            // Driver_Rec.SetCurrentkey(Name);
            // Driver_Rec.SetFilter(Name, '@*' + Insert_Value + '*');
            // if Driver_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Driver;
            //         "Phone No." := Driver_Rec."Mobile No";
            //         "E-Mail ID" := Driver_Rec.Email;
            //         "Customer Name" := Driver_Rec.Name;
            //         "Company Name`" := '';
            //         "No." := Driver_Rec."Driver Id";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Driver_Rec.Next = 0;
            // Driver_Rec.Reset;
            // Driver_Rec.SetCurrentkey(Name2);
            // Driver_Rec.SetFilter(Name2, '@*' + Insert_Value + '*');
            // if Driver_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Driver;
            //         "Phone No." := Driver_Rec."Mobile No";
            //         "E-Mail ID" := Driver_Rec.Email;
            //         "Customer Name" := Driver_Rec.Name2;
            //         "Company Name`" := '';
            //         "No." := Driver_Rec."Driver Id";
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until Driver_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("First Name");
            // EmployeeMaster_Rec.SetFilter("First Name", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Last Name");
            // EmployeeMaster_Rec.SetFilter("Last Name", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            // EmployeeMaster_Rec.Reset;
            // EmployeeMaster_Rec.SetCurrentkey("Company Name");
            // EmployeeMaster_Rec.SetFilter("Company Name", '@*' + Insert_Value + '*');
            // if EmployeeMaster_Rec.FindFirst then
            //     repeat
            //         Init;
            //         Type := Type::Employyee;
            //         "Phone No." := EmployeeMaster_Rec."Mobile No";
            //         "E-Mail ID" := EmployeeMaster_Rec."Email Id 1";
            //         "Customer Name" := EmployeeMaster_Rec."First Name" + ' ' + EmployeeMaster_Rec."Last Name";
            //         "Company Name`" := EmployeeMaster_Rec."Company Name";
            //         "No." := EmployeeMaster_Rec.Code;
            //         "Line No." := LineNo;
            //         LineNo += 1000;
            //         Insert;
            //     until EmployeeMaster_Rec.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey(Name);
            BankAccount.SetFilter(Name, '@*' + Insert_Value + '*');
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name + ' ' + BankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            BankAccount.Reset;
            BankAccount.SetCurrentkey("Name 2");
            BankAccount.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if BankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=BankAccount."Phone No.";
                    "E-Mail ID":=BankAccount."E-Mail";
                    "Customer Name":=BankAccount.Name + ' ' + BankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=BankAccount."No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until BankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey(Name);
            CustomerBankAccount.SetFilter(Name, '@*' + Insert_Value + '*');
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name + ' ' + CustomerBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey(Name);
            VendorBankAccount.SetFilter(Name, '@*' + Insert_Value + '*');
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name + ' ' + VendorBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=VendorBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
            CustomerBankAccount.Reset;
            CustomerBankAccount.SetCurrentkey("Name 2");
            CustomerBankAccount.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if CustomerBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=CustomerBankAccount."Phone No.";
                    "E-Mail ID":=CustomerBankAccount."E-Mail";
                    "Customer Name":=CustomerBankAccount.Name + ' ' + CustomerBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=CustomerBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until CustomerBankAccount.Next = 0;
            VendorBankAccount.Reset;
            VendorBankAccount.SetCurrentkey("Name 2");
            VendorBankAccount.SetFilter("Name 2", '@*' + Insert_Value + '*');
            if VendorBankAccount.FindFirst then repeat Init;
                    Type:=Type::Bank;
                    "Phone No.":=VendorBankAccount."Phone No.";
                    "E-Mail ID":=VendorBankAccount."E-Mail";
                    "Customer Name":=VendorBankAccount.Name + ' ' + VendorBankAccount."Name 2";
                    "Company Name`":='';
                    "No.":=VendorBankAccount.Code;
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until VendorBankAccount.Next = 0;
            PostedNarration.Reset;
            PostedNarration.SetCurrentkey(Narration);
            PostedNarration.SetFilter(Narration, '@*' + Insert_Value + '*');
            if PostedNarration.FindFirst then repeat Init;
                    Type:=Type::Narration;
                    "Phone No.":='';
                    "E-Mail ID":='';
                    "Customer Name":=PostedNarration.Narration;
                    ;
                    "Company Name`":='';
                    "No.":=PostedNarration."Document No.";
                    "Line No.":=LineNo;
                    LineNo+=1000;
                    Insert;
                until PostedNarration.Next = 0;
        end;
    end;
    // local procedure AddressBookMobile(Insert_ValuePARA: Text)
    // begin
    //     AddressBook_Rec.Reset;
    //     AddressBook_Rec.SetCurrentkey("Mobile No.");
    //     AddressBook_Rec.SetFilter(Type, '%1|%2', AddressBook_Rec.Type::Customer, AddressBook_Rec.Type::Vendor);
    //     AddressBook_Rec.SetFilter("Mobile No.", '@*' + Insert_ValuePARA + '*');
    //     if AddressBook_Rec.FindFirst then
    //         repeat
    //             Init;
    //             Type := Type::"Address Book";
    //             "Phone No." := AddressBook_Rec."Mobile No.";
    //             "E-Mail ID" := AddressBook_Rec."E-Mail 1";
    //             "Customer Name" := AddressBook_Rec.Name;
    //             if Customer_Rec.Get(AddressBook_Rec."Company No.") then
    //                 "Company Name`" := Customer_Rec.Name
    //             else
    //                 if Vendor_Rec.Get(AddressBook_Rec."Company No.") then
    //                     "Company Name`" := Vendor_Rec.Name;
    //             "No." := AddressBook_Rec."No.";
    //             "Line No." := LineNo;
    //             LineNo += 1000;
    //             Insert;
    //         until AddressBook_Rec.Next = 0;
    // end;
    // local procedure AddressBookWhatsappMobile(Insert_ValuePARA: Text)
    // begin
    //     AddressBook_Rec.Reset;
    //     AddressBook_Rec.SetCurrentkey("WhatsApp Mob No.");
    //     AddressBook_Rec.SetFilter(Type, '%1|%2', AddressBook_Rec.Type::Customer, AddressBook_Rec.Type::Vendor);
    //     AddressBook_Rec.SetFilter("WhatsApp Mob No.", '@*' + Insert_ValuePARA + '*');
    //     if AddressBook_Rec.FindFirst then
    //         repeat
    //             Init;
    //             Type := Type::"Address Book";
    //             "Phone No." := AddressBook_Rec."WhatsApp Mob No.";
    //             "E-Mail ID" := AddressBook_Rec."E-Mail 1";
    //             "Customer Name" := AddressBook_Rec.Name;
    //             if Customer_Rec.Get(AddressBook_Rec."Company No.") then
    //                 "Company Name`" := Customer_Rec.Name
    //             else
    //                 if Vendor_Rec.Get(AddressBook_Rec."Company No.") then
    //                     "Company Name`" := Vendor_Rec.Name;
    //             "No." := AddressBook_Rec."No.";
    //             "Line No." := LineNo;
    //             LineNo += 1000;
    //             Insert;
    //         until AddressBook_Rec.Next = 0;
    // end;
    // local procedure AddressBookPhoneNo(Insert_ValuePARA: Text)
    // begin
    //     AddressBook_Rec.Reset;
    //     AddressBook_Rec.SetCurrentkey("Phone No.");
    //     AddressBook_Rec.SetFilter(Type, '%1|%2', AddressBook_Rec.Type::Customer, AddressBook_Rec.Type::Vendor);
    //     AddressBook_Rec.SetFilter("Phone No.", '@*' + Insert_ValuePARA + '*');
    //     if AddressBook_Rec.FindFirst then
    //         repeat
    //             Init;
    //             Type := Type::"Address Book";
    //             "Phone No." := AddressBook_Rec."Phone No.";
    //             "E-Mail ID" := AddressBook_Rec."E-Mail 1";
    //             "Customer Name" := AddressBook_Rec.Name;
    //             if Customer_Rec.Get(AddressBook_Rec."Company No.") then
    //                 "Company Name`" := Customer_Rec.Name
    //             else
    //                 if Vendor_Rec.Get(AddressBook_Rec."Company No.") then
    //                     "Company Name`" := Vendor_Rec.Name;
    //             "No." := AddressBook_Rec."No.";
    //             "Line No." := LineNo;
    //             LineNo += 1000;
    //             Insert;
    //         until AddressBook_Rec.Next = 0;
    // end;
    // local procedure AddressBookEmail(Insert_ValuePARA: Text)
    // begin
    //     AddressBook_Rec.Reset;
    //     AddressBook_Rec.SetCurrentkey("E-Mail 1");
    //     AddressBook_Rec.SetFilter(Type, '%1|%2', AddressBook_Rec.Type::Customer, AddressBook_Rec.Type::Vendor);
    //     AddressBook_Rec.SetFilter("E-Mail 1", '@*' + Insert_ValuePARA + '*');
    //     if AddressBook_Rec.FindFirst then
    //         repeat
    //             Init;
    //             Type := Type::"Address Book";
    //             if AddressBook_Rec."Mobile No." <> '' then
    //                 "Phone No." := AddressBook_Rec."Mobile No."
    //             else
    //                 "Phone No." := AddressBook_Rec."WhatsApp Mob No.";
    //             "E-Mail ID" := AddressBook_Rec."E-Mail 1";
    //             "Customer Name" := AddressBook_Rec.Name;
    //             if Customer_Rec.Get(AddressBook_Rec."Company No.") then
    //                 "Company Name`" := Customer_Rec.Name
    //             else
    //                 if Vendor_Rec.Get(AddressBook_Rec."Company No.") then
    //                     "Company Name`" := Vendor_Rec.Name;
    //             "No." := AddressBook_Rec."No.";
    //             "Line No." := LineNo;
    //             LineNo += 1000;
    //             Insert;
    //         until AddressBook_Rec.Next = 0;
    //     AddressBook_Rec.Reset;
    //     AddressBook_Rec.SetCurrentkey("E-Mail 2");
    //     AddressBook_Rec.SetFilter(Type, '%1|%2', AddressBook_Rec.Type::Customer, AddressBook_Rec.Type::Vendor);
    //     AddressBook_Rec.SetFilter("E-Mail 2", '@*' + Insert_ValuePARA + '*');
    //     if AddressBook_Rec.FindFirst then
    //         repeat
    //             Init;
    //             Type := Type::"Address Book";
    //             if AddressBook_Rec."Mobile No." <> '' then
    //                 "Phone No." := AddressBook_Rec."Mobile No."
    //             else
    //                 "Phone No." := AddressBook_Rec."WhatsApp Mob No.";
    //             "E-Mail ID" := AddressBook_Rec."E-Mail 2";
    //             "Customer Name" := AddressBook_Rec.Name;
    //             if Customer_Rec.Get(AddressBook_Rec."Company No.") then
    //                 "Company Name`" := Customer_Rec.Name
    //             else
    //                 if Vendor_Rec.Get(AddressBook_Rec."Company No.") then
    //                     "Company Name`" := Vendor_Rec.Name;
    //             "No." := AddressBook_Rec."No.";
    //             "Line No." := LineNo;
    //             LineNo += 1000;
    //             Insert;
    //         until AddressBook_Rec.Next = 0;
    // end;
    // local procedure AddressBookName(Insert_ValuePARA: Text)
    // begin
    //     AddressBook_Rec.Reset;
    //     AddressBook_Rec.SetCurrentkey(Name);
    //     AddressBook_Rec.SetFilter(Type, '%1|%2', AddressBook_Rec.Type::Customer, AddressBook_Rec.Type::Vendor);
    //     AddressBook_Rec.SetFilter(Name, '@*' + Insert_ValuePARA + '*');
    //     if AddressBook_Rec.FindFirst then
    //         repeat
    //             Init;
    //             Type := Type::"Address Book";
    //             if AddressBook_Rec."Mobile No." <> '' then
    //                 "Phone No." := AddressBook_Rec."Mobile No."
    //             else
    //                 "Phone No." := AddressBook_Rec."WhatsApp Mob No.";
    //             "E-Mail ID" := AddressBook_Rec."E-Mail 1";
    //             "Customer Name" := AddressBook_Rec.Name;
    //             if Customer_Rec.Get(AddressBook_Rec."Company No.") then
    //                 "Company Name`" := Customer_Rec.Name
    //             else
    //                 if Vendor_Rec.Get(AddressBook_Rec."Company No.") then
    //                     "Company Name`" := Vendor_Rec.Name;
    //             "No." := AddressBook_Rec."No.";
    //             "Line No." := LineNo;
    //             LineNo += 1000;
    //             Insert;
    //         until AddressBook_Rec.Next = 0;
    // end;
    procedure LookupCard()
    begin
        if Type = Type::Customer then begin
            Customer_Rec.Reset;
            Clear(CustomerList);
            Customer_Rec.SetRange("No.", "No.");
            CustomerList.SetTableview(Customer_Rec);
            CustomerList.Run;
        end
        else if Type = Type::Vendor then begin
                Vendor_Rec.Reset;
                Clear(VendorCard);
                Vendor_Rec.SetRange("No.", "No.");
                VendorCard.SetTableview(Vendor_Rec);
                VendorCard.Run;
            end
            else if Type = Type::Item then begin
                    ItemRec.Reset();
                    Clear(ItemCard);
                    ItemRec.SetRange("No.", "No.");
                    if ItemRec.FindFirst then begin
                        ItemCard.SetTableview(ItemRec);
                        ItemCard.Run;
                    end;
                end
                else if Type = Type::"Address Book" then begin
                    // AddressBook_Rec.Reset;
                    // Clear(AddressBookCard);
                    // AddressBook_Rec.SetRange("No.", "No.");
                    // AddressBookCard.SetTableview(AddressBook_Rec);
                    // AddressBookCard.Run;
                    end
                    else if Type = Type::Bank then begin
                            Clear(BankAccountCard);
                            BankAccount.SetRange("No.", "No.");
                            if BankAccount.FindFirst then begin
                                BankAccountCard.SetTableview(BankAccount);
                                BankAccountCard.Run;
                            end;
                            Clear(CustomerBankAccountCard);
                            CustomerBankAccount.SetRange(Code, "No.");
                            if CustomerBankAccount.FindFirst then begin
                                CustomerBankAccountCard.SetTableview(CustomerBankAccount);
                                CustomerBankAccountCard.Run;
                            end;
                            Clear(VendorBankAccountCard);
                            VendorBankAccount.SetRange(Code, "No.");
                            if VendorBankAccount.FindFirst then begin
                                VendorBankAccountCard.SetTableview(VendorBankAccount);
                                VendorBankAccountCard.Run;
                            end;
                        end
                        else if Type = Type::ILE then begin
                                Clear(ITEMledgerpage);
                                ITEMLedgerEntry.SetRange("Document No.", "No.");
                                if ITEMLedgerEntry.FindFirst then begin
                                    ITEMledgerpage.SetTableview(ITEMLedgerEntry);
                                    ITEMledgerpage.Run;
                                end;
                            end
                            else if Type = Type::Employyee then begin
                                // Clear(EmployeeMasterCard);
                                // EmployeeMaster_Rec.SetRange(Code, "No.");
                                // if EmployeeMaster_Rec.FindFirst then begin
                                //     EmployeeMasterCard.SetTableview(EmployeeMaster_Rec);
                                //     EmployeeMasterCard.Run;
                                // end;
                                end
                                else if Type = Type::"Shipping Address" then begin
                                        Clear(ShiptoAddress);
                                        ShiptoAddress_Rec.SetRange(Code, "No.");
                                        if ShiptoAddress_Rec.FindFirst then begin
                                            ShiptoAddress.SetTableview(ShiptoAddress_Rec);
                                            ShiptoAddress.Run;
                                        end;
                                    end
                                    else if Type = Type::Transpoter then begin
                                        // Clear(TransporterDetail);
                                        // TransporterDetails_Rec.SetRange("Transporter List", "No.");
                                        // if TransporterDetails_Rec.FindFirst then begin
                                        //     TransporterDetail.SetTableview(TransporterDetails_Rec);
                                        //     TransporterDetail.Run;
                                        // end;
                                        end
                                        else if Type = Type::Narration then begin
                                            /*
                                                 Clear(PostedNarrations);
                                                 PostedNarration.SetRange("Document No.", "No.");
                                                 if PostedNarration.FindFirst then begin
                                                     PostedNarrations.SetTableview(PostedNarration);
                                                     PostedNarrations.Run;
                                                 end;
                                                 */
                                            end;
    end;
}
