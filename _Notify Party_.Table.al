table 50018 "Notify Party"
{
    Caption = 'Notify Party';
    DataClassification = ToBeClassified;
    LookupPageId = "Notify list";
    Permissions = tabledata "Notify Party"=RIMD;

    fields
    {
        field(1; "Code "; Code[20])
        {
            Caption = 'Name ';
            TableRelation = Customer."No.";

            trigger OnValidate()
            var
                customerRec: Record Customer;
            begin
                if customerRec.get(rec."Code ")then rec.Validate("Customer Name", customerRec.Name);
                rec.Validate(Address, customerRec.Address);
                rec.Validate(Country, customerRec.County);
                rec.Validate("PIN Code", customerRec."Post Code");
                rec.Validate(Phone, customerRec."Phone No.");
                rec.Validate(Email, customerRec."E-Mail");
            end;
        }
        field(2; Address; Text[200])
        {
            Caption = 'Address';
        }
        field(3; Country; Code[10])
        {
            Caption = 'Country';
        }
        field(4; "PIN Code"; Code[20])
        {
            Caption = 'PIN Code';
        }
        field(5; Phone; Code[10])
        {
            Caption = 'Phone';
        }
        field(6; Email; Text[100])
        {
            Caption = 'Email';
        }
        field(7; "Line No."; Integer)
        {
            AutoIncrement = true;
        }
        field(8; "Customer Name"; Text[100])
        {
        }
    }
    keys
    {
        key(PK; "Line No.", "Code ")
        {
            Clustered = true;
        }
    }
}
