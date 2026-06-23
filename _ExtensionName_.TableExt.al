tableextension 50095 "ExtensionName" extends "User Setup" //OriginalId
{
    fields
    {
        field(50002; "Vendor select"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Customer Select"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Item Permison"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "No Series"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "Purchase Receive"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Purchase Invoice"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50009; "Location Code"; Code[50])
        {
            //TableRelation = Location.Code;
            DataClassification = ToBeClassified;
        }
        // field(50010; "Location Filter"; Boolean)
        // {
        //     DataClassification = ToBeClassified;
        // }
        field(50011; "Type of User"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Sales,Finance,Admin,Accounts,EA,Dispatch,Audit,Purchase';
            OptionMembers = " ", Sales, Finance, Admin, Accounts, EA, Dispatch, Audit, Purchase;
        }
        field(50012; ReopenOrder; Boolean)
        {
        }
        field(50013; SkipQuality; Boolean)
        {
        }
        field(50014; SkipError; Boolean)
        {
        }
        field(50015; "Sales Ship"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; "Sales Invoice"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; "Pre Inward Gate Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; "Chart of Account"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; "Posted Inward Gate Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50020; "Pre Outward Gate Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50021; "Posted Outward Gate Entry"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; "Daily Buy item Page contraol"; Boolean)
        {
            Caption = 'Daily Buy Page Contral';
            DataClassification = ToBeClassified;
        }
        field(50023; "Increment%"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50024; "Export Hide"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50025; "Domestic Hide"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "Gl Setup"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "User Setu"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "Vendor GST"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}
