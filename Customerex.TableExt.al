tableextension 50032 Customerex extends Customer
{
    fields
    {
        field(50000; "Opening Orignal Amount"; Decimal)
        {
            AutoFormatExpression = Rec."Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Detailed Cust. Ledg. Entry".Amount where("Customer No."=field("No."), "Entry Type"=filter("Initial Entry"), "Posting Date"=field("Date Filter"), "Currency Code"=field("Currency Filter")));
            Caption = 'Opening Orignal Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "Closing Oringnal Amount"; Decimal)
        {
            Caption = 'Closing Oringnal Amount';
            DataClassification = ToBeClassified;
        }
        field(50002; "Total Sale Qty"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line".Quantity where("Sell-to Customer No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "Total Sale Return Qty"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line".Quantity where("Sell-to Customer No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Total Sale Amount USD"; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line".Amount where("Sell-to Customer No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "Total Sale Return AMount USD"; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line".Amount where("Sell-to Customer No."=field("No."), "Posting Date"=field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "Bank Name"; Text[100])
        {
        }
        field(50007; "Bank Account No."; Text[100])
        {
        }
        field(50008; "IFSC Code"; Code[50])
        {
        }
        field(50009; "MSME"; Boolean)
        {
        }
        field(50010; "NOTIFY PARTY 1"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(50011; "NOTIFY PARTY 2"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(50012; "REQUIRED DOCUMENTS 1"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50013; "REQUIRED DOCUMENTS 2"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50014; "REQUIRED DOCUMENTS 3"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50015; "REQUIRED DOCUMENTS 4"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50016; "REQUIRED DOCUMENTS 5"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50017; "REQUIRED DOCUMENTS 6"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50018; "REQUIRED DOCUMENTS 7"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50019; "REQUIRED DOCUMENTS 8"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50020; "REQUIRED DOCUMENTS 9"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50021; "REQUIRED DOCUMENTS 10"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50022; "TERMS & CONDITIONS 1"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50023; "TERMS & CONDITIONS 2"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50025; "TERMS & CONDITIONS 3"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50026; "TERMS & CONDITIONS 4"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50027; "TERMS & CONDITIONS 5"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50028; "TERMS & CONDITIONS 7"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50029; "TERMS & CONDITIONS 8"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50030; "TERMS & CONDITIONS 9"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50031; "TERMS & CONDITIONS 10"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        field(50033; "Contract Person"; Text[250])
        {
            DataClassification = ToBeClassified;
        // TableRelation = Customer;
        }
        modify("Assessee Code")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            if "Assessee Code" = '' then TestField(Blocked, Blocked::All);
        end;
        }
        modify("Country/Region Code")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            if "Country/Region Code" = '' then TestField(Blocked, Blocked::All);
        end;
        }
        modify("Customer Posting Group")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            if "Customer Posting Group" = '' then TestField(Blocked, Blocked::All);
        end;
        }
        modify("Gen. Bus. Posting Group")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            if "Gen. Bus. Posting Group" = '' then TestField(Blocked, Blocked::All);
        end;
        }
        modify("GST Customer Type")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            if "GST Customer Type" = "GST Customer Type"::" " then TestField(Blocked, Blocked::All);
        end;
        }
        modify("State Code")
        {
        trigger OnAfterValidate()
        var
            myInt: Integer;
        begin
            if "State Code" = '' then TestField(Blocked, Blocked::All);
        end;
        }
        modify(Blocked)
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
            if "GST Customer Type" <> "GST Customer Type"::Export then TestField("State Code");
            TestField("Gen. Bus. Posting Group");
            TestField("Customer Posting Group");
            TestField("GST Customer Type");
            TestField("GST Customer Type");
        end;
        }
    }
}
