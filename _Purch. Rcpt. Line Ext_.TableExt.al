tableextension 50021 "Purch. Rcpt. Line Ext" extends "Purch. Rcpt. Line"
{
    fields
    {
        field(50001; "Indent No."; Code[20])
        {
            Caption = 'Indent No.';
            DataClassification = ToBeClassified;
        }
        field(50002; "Select For Sauda"; Boolean)
        {
            Caption = 'Select For Sauda';
            DataClassification = ToBeClassified;
        }
        field(50003; "Sauda No."; Code[20])
        {
            Caption = 'Sauda No.';
            DataClassification = ToBeClassified;
        }
        field(50004; "Purchase Tolrence"; decimal)
        {
        }
        field(50005; "Calculate Tolrence"; Boolean)
        {
        }
        field(50006; "Quality Spec"; Code[20])
        {
        }
        field(50007; "Short Qty"; Decimal)
        {
        }
        field(50008; "Excess Qty"; Decimal)
        {
        }
        field(50009; "Unloading Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; "Final Weight"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Approved Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Rejected Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; "Pre Quality Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50015; "Quality To be Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Retuen Order To be Create"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "TR WT"; Decimal)
        {
        }
        field(50020; "Qty After Tolrence"; Decimal)
        {
        }
        field(50021; "Bardana Weight"; Decimal)
        {
            Caption = 'Bardana Weight';
            DataClassification = ToBeClassified;
            DecimalPlaces = 0: 3;
        }
        field(50050; "Post Quality Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50070; "Recive Bag"; Decimal)
        {
        }
        field(50071; "Short Bag"; Decimal)
        {
        }
        field(50072; "Reject Bag"; Decimal)
        {
        }
        field(50073; "Qty in Bag"; Decimal)
        {
            Caption = 'Qty in Bag';
            DataClassification = ToBeClassified;
        }
        field(50074; "Reject Qty"; Decimal)
        {
            Caption = 'Reject Qty';
        }
    }
// trigger OnBeforeInsert()
// var
//     myInt: Integer;
// begin
//     Error('Please Wait');
// end;
}
