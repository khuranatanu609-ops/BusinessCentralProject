tableextension 50000 PurchasePaybleSetup extends "Purchases & Payables Setup"
{
    fields
    {
        field(50000; "Sauda No."; Code[20])
        {
            Caption = 'Sauda No.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50001; "Indent No.Series"; Code[10])
        {
            Caption = 'Indent No.Series';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50002; "PR No.Series"; Code[10])
        {
            Caption = 'PR No.Series';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50020; "Auction-Exampted Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50021; "Purchase Bardana Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50022; "Brockage Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50023; "Cess-Exampted Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50024; "Commission Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50025; "Discount Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50026; "Frieght  Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50027; "Labour-Exampted Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50028; "Marketing-Fee Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
            Caption = 'SHORTAGE & KATAUTI (RICE)';
        }
        field(50029; "Packing & Forwarding Charge Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50030; "Cash Discount Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50031; "Round Off Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50032; "Ocean Freight Account"; Code[10])
        {
            TableRelation = "G/L Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50033; "Book Nos."; Code[20])
        {
            Caption = 'Book Nos.';
            TableRelation = "No. Series";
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
