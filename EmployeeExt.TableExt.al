tableextension 50025 EmployeeExt extends Employee
{
    fields
    {
        field(50000; "Adhar No."; Code[20])
        {
            Caption = 'Adhar No.';
            DataClassification = ToBeClassified;
        }
        field(50001; "PAN NO."; Code[20])
        {
            Caption = 'PAN NO.';
            DataClassification = ToBeClassified;
        }
        field(50002; "FATHER Name"; Text[100])
        {
            Caption = 'FATHER Name';
            DataClassification = ToBeClassified;
        }
        field(50003; "DOB"; Date)
        {
            Caption = 'DOB';
            DataClassification = ToBeClassified;
        }
    }
}
