tableextension 50009 "Comp INfo Ext" extends "Company Information"
{
    fields
    {
        field(50001; "CIN No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Fssai No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "IEC No."; Code[15])
        {
            DataClassification = ToBeClassified;
        }
        field(50004; Destination; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "IFSC Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "ICS No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Policy No."; Code[100])
        {
            DataClassification = ToBeClassified;
        }
    }
}
