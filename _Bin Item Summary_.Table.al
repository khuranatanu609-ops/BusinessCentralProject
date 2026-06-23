table 50013 "Bin Item Summary"
{
    DataClassification = ToBeClassified;
    Permissions = tabledata "Bin Item Summary"=RIMD;

    fields
    {
        field(50001; "Item No."; Code[20])
        {
        }
        field(50002; "Item Description"; Text[100])
        {
        }
        field(50003; "Location Code"; Code[10])
        {
        }
        field(50004; "Bin Code"; Code[20])
        {
        }
        field(50005; "BIN Quantity"; Decimal)
        {
        }
        field(50007; "Stock Quantity"; Decimal)
        {
        }
        field(50008; "Item Category"; Code[20])
        {
        }
    }
    keys
    {
        key(PK; "Item No.", "Location Code", "Bin Code")
        {
            Clustered = true;
        }
    }
}
