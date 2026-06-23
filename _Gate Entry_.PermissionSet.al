permissionset 50005 "Gate Entry"
{
    Assignable = true;
    Permissions = tabledata "Gate Entry Item Line"=RIMD,
        tabledata "Gate Entry Header"=RIMD,
        tabledata "Item Unit of Measure"=RIMD,
        tabledata Item=RIMD;
}
