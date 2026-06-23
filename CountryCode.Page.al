page 50067 CountryCode
{
    ApplicationArea = All;
    Caption = 'CountryCode';
    PageType = List;
    SourceTable = "Country Code";
    UsageCategory = Lists;
    Editable = true;

    // AutoSplitKey = true;
    // DelayedInsert = true;
    // MultipleNewLines = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
            }
        }
    }
}
