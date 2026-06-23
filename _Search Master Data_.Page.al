Page 60000 "Search Master Data"
{
    ApplicationArea = Basic;
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "Search Master Data";
    SourceTableView = sorting("Line No.")order(descending);
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group("Input Value")
            {
                field("Select Type"; SalectType)
                {
                    ApplicationArea = Basic;

                    trigger OnValidate()
                    begin
                        InsertValue:='';
                    end;
                }
                field(Value; InsertValue)
                {
                    ApplicationArea = Basic;
                    Caption = 'Search';

                    trigger OnValidate()
                    begin
                        if SalectType = Salecttype::"E-Mail ID" then begin
                            if InsertValue <> '' then begin
                                if StrPos(InsertValue, '@') > 0 then begin
                                end
                                else
                                    Error('Emai Id is wrong');
                            end;
                            if StrPos(InsertValue, ' ') > 0 then Error('Please remove space');
                            if InsertValue <> '' then begin
                                if StrPos(InsertValue, '.') > 0 then begin
                                end
                                else
                                    Error('Email Id is wrong');
                            end;
                        end;
                        if SalectType = Salecttype::"Mobile No." then begin
                            if StrLen(InsertValue) > 10 then Error('Mobile No. is wrong');
                        end;
                        Rec.FindRec(SalectType, InsertValue);
                    end;
                }
            }
            repeater(Group)
            {
                Editable = false;

                field(Type; Rec.Type)
                {
                    ApplicationArea = Basic;
                    StyleExpr = ColrCode;

                    trigger OnAssistEdit()
                    begin
                        Rec.LookupCard end;
                }
                field(No; Rec."No.")
                {
                    ApplicationArea = Basic;
                    Editable = false;
                    StyleExpr = ColrCode;
                }
                field(PhoneNo; Rec."Phone No.")
                {
                    ApplicationArea = Basic;
                    StyleExpr = ColrCode;
                }
                field(EMailID; Rec."E-Mail ID")
                {
                    ApplicationArea = Basic;
                    StyleExpr = ColrCode;

                    trigger OnAssistEdit()
                    begin
                        Rec.LookupCard end;
                }
                field("< Name>"; Rec."Customer Name")
                {
                    ApplicationArea = Basic;
                    Caption = 'Name';
                    StyleExpr = ColrCode;
                }
                field(CompanyName; Rec."Company Name`")
                {
                    ApplicationArea = Basic;
                    StyleExpr = ColrCode;

                    trigger OnAssistEdit()
                    begin
                    // AddressBook.Reset;
                    // AddressBook.SetRange("No.", "No.");
                    // if AddressBook.FindFirst then begin
                    //     Customer_Rec.Reset;
                    //     Clear(CustomerList);
                    //     Customer_Rec.SetRange("No.", AddressBook."Company No.");
                    //     CustomerList.SetTableview(Customer_Rec);
                    //     CustomerList.Run;
                    // end;
                    end;
                }
            // field("Posting Date"; Rec."Posting Date")
            // {
            //     ApplicationArea = Basic;
            //     Caption = 'Posting';
            //     StyleExpr = ColrCode;
            // }
            /* field(Station; Station)
                {
                    ApplicationArea = Basic;
                    Caption = 'Station';
                    Editable = false;
                } */
            }
            group("Ledger Entries")
            {
                Caption = 'Ledger Entries';
                ShowCaption = true;

                part(CustomerLedgerPart; "Customer Ledger Entries")
                {
                    ApplicationArea = All;
                    SubPageLink = "Customer No."=FIELD("No.");
                    Visible = ShowCustomerLedger;
                }
                part(VendorLedgerPart; "Vendor Ledger Entries")
                {
                    ApplicationArea = All;
                    SubPageLink = "Vendor No."=FIELD("No.");
                    Visible = ShowVendorLedger;
                }
                part(ItemLedgerPart; "Item Ledger Entries")
                {
                    ApplicationArea = All;
                    SubPageLink = "Item No."=field("No.");
                    Visible = ShowItemLeder;
                }
                part(BankLedgerPart; "Bank Account Ledger Entries")
                {
                    ApplicationArea = All;
                    SubPageLink = "Bank Account No."=field("No.");
                    Visible = ShowBankAcc;
                }
            }
        }
    // area(FactBoxes)
    // {
    //     part(Factbox; "Search Master FactBox")
    //     {
    //         ApplicationArea = All;
    //         SubPageLink = "Line No." = field("Line No.");
    //         Visible = true;
    //     }
    // }
    }
    actions
    {
        area(creation)
        {
            action(Card)
            {
                ApplicationArea = Basic;
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.LookupCard end;
            }
            action(Navigate)
            {
                ApplicationArea = Basic;
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                Scope = Repeater;

                trigger OnAction()
                begin
                    Navigate.SetDoc(0D, Rec."No.");
                    Navigate.Run;
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        ColrCode:='None';
        if Rec.Type = Rec.Type::Customer then ColrCode:='Unfavorable'
        else if Rec.Type = Rec.Type::Vendor then ColrCode:='Favorable'
            else if Rec.Type = Rec.Type::"Address Book" then ColrCode:='Strong'
                else
                    ColrCode:='None';
    end;
    trigger OnAfterGetCurrRecord()
    begin
        if Rec.Type = Rec.Type::Customer then begin
            ShowCustomerLedger:=true;
            ShowVendorLedger:=false;
            ShowItemLeder:=false;
            ShowBankAcc:=false;
        end
        else if Rec.Type = Rec.Type::Vendor then begin
                ShowCustomerLedger:=false;
                ShowVendorLedger:=true;
                ShowItemLeder:=false;
                ShowBankAcc:=false;
            end
            else if Rec.Type = Rec.Type::Item then begin
                    ShowCustomerLedger:=false;
                    ShowVendorLedger:=false;
                    ShowItemLeder:=true;
                    ShowBankAcc:=false;
                end
                else if Rec.Type = Rec.Type::Bank then begin
                        ShowCustomerLedger:=false;
                        ShowVendorLedger:=false;
                        ShowItemLeder:=false;
                        ShowBankAcc:=true;
                    end
                    else
                    begin
                        ShowCustomerLedger:=false;
                        ShowVendorLedger:=false;
                    end;
    end;
    trigger OnOpenPage()
    begin
        Rec.SetCurrentkey(Type);
        if Rec.FindLast then;
        UsedData.Reset;
        UsedData.DeleteAll;
        SalectType:=Salecttype::All;
        ColrCode:='None';
        if Rec.Type = Rec.Type::Customer then ColrCode:='Unfavorable'
        else if Rec.Type = Rec.Type::Vendor then ColrCode:='Favorable'
            else
                ColrCode:='None';
    end;
    var ShowCustomerLedger: Boolean;
    ShowVendorLedger: Boolean;
    ShowItemLeder: Boolean;
    ShowBankAcc: Boolean;
    SalectType: Option "Mobile No.", "E-Mail ID", Name, Company, "Land Line No.", Narrations, All;
    InsertValue: Text;
    UsedData: Record "Search Master Data";
    ColrCode: Text;
    Navigate: Page Navigate;
    Customer_Rec: Record Customer;
    CustomerList: Page "Customer Card";
    //  AddressBook: Record "Address Book";
    Eventdate: Date;
}
