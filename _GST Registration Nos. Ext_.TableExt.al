TableExtension 50061 "GST Registration Nos. Ext" extends "GST Registration Nos."
{
    fields
    {
        // field(50000; "E-Inv User Name"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50001; "E-Inv User Password"; Text[30])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50002; "E-Inv Client ID"; Text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50003; "E-Inv Client Secret"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50004; "DB Server Name"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50005; "DB Name"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50006; "Company Name2"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50007; "DB User Id"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50008; "DB User PWD"; Text[30])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50021; "E-Inv Qr Code File Path"; Text[150])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(50022; "Round Off Account No"; Code[100])
        // {
        //     DataClassification = ToBeClassified;
        //     TableRelation = "G/L Account";
        // }
        // field(50023; "IsEnableJsonLog"; Boolean)
        // {
        //     DataClassification = ToBeClassified;
        //     TableRelation = "G/L Account";
        // }
        /// <summary>
        /// 
         
        /// </summary>
        field(50003; "PP Trade Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Trade Name';
        }
        field(50006; "PP DB Server Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'DB Server Name';
        }
        field(50007; "PP DB Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'DB Name';
        }
        field(50008; "PP DB User Id"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'DB User Id';
        }
        field(50009; "PP DB User PWD"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'DB User PWD';
        }
        field(50010; "PP Company Name2"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Company Name2';
        }
        field(50011; "PP E-INV User Name"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'E-INV User Name';
        }
        field(50012; "PP E-INV User Password"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'E-INV User Password';
        }
        field(50013; "PP E-INV Client ID"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'E-INV Client ID';
        }
        field(50014; "PP E-INV Client Secret"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'E-INV Client Secret';
        }
        field(50016; "PP E-Inv Qr Code File Path"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'E-Inv Qr Code File Path';
        }
        field(50017; "PP Round Off Account No"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Round Off Account No';
        }
        field(50018; "PP Loading Charges Account No"; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'Loading Charges Account No';
        }
        field(50019; "PP TCS Account No"; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'TCS Account No';
        }
        field(50022; IsEnableJsonLog; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'IsEnableJsonLog';
        }
    }
}
