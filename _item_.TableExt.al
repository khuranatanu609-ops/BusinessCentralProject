tableextension 50004 "item" extends Item //OriginalId
{
    fields
    {
        field(50000; "Quality To Be Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        } //  //kartik comment because i got this object from featherlite. need was for Quality process.
        // modify("GST Group Code")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         myInt: Integer;
        //     begin
        //         if "GST Group Code" = '' then
        //             TestField(Blocked, true);
        //     end;
        // }
        // modify("Base Unit of Measure")
        // {
        //     trigger OnAfterValidate()
        //     var
        //         myInt: Integer;
        //     begin
        //         if "Base Unit of Measure" = '' then
        //             TestField(Blocked, true);
        //     end;
        // }
        field(50001; "Purchase Tolrence"; Decimal)
        {
        }
        field(50002; "Sale Tolrenece"; Decimal)
        {
        }
        field(50003; "Report Unit of Measure"; Code[10])
        {
            Caption = 'Report Unit of Measure';
            TableRelation = "Unit of Measure";
        }
        field(50004; "Item List"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Sub Categry Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Item Category";

            trigger OnValidate()
            var
                ItemAttributeManagement: Codeunit "Item Attribute Management";
            begin
                if not IsTemporary then ItemAttributeManagement.InheritAttributesFromItemCategory(Rec, "Item Category Code", xRec."Item Category Code");
                UpdateItemCategoryId();
            //  OnAfterValidateItemCategoryCode(Rec, xRec);
            end;
        }
        field(50006; "Packing Qty."; Decimal)
        {
        }
        field(50007; "Brand Name "; Code[20])
        {
            TableRelation = "Brand Name";
        }
        modify(Blocked)
        {
        trigger OnBeforeValidate()
        var
            myInt: Integer;
        begin
        //MJ
        // TestField("Base Unit of Measure");
        // TestField("Gen. Prod. Posting Group");
        // TestField("Inventory Posting Group");
        // // TestField("GST Group Code");
        // // TestField("HSN/SAC Code");
        // TestField("Sales Unit of Measure");
        // TestField(Description);
        // TestField("Item Category Code");
        end;
        }
    }
    trigger OnInsert()
    var
        myInt: Integer;
    begin
        Blocked:=true;
    end;
    trigger OnAfterModify()
    var
        myInt: Integer;
    begin
        //MJ - start
        if Blocked = false then begin
            TestField("Base Unit of Measure");
            TestField("Gen. Prod. Posting Group");
            // TestField("Inventory Posting Group");
            // // TestField("GST Group Code");
            // // TestField("HSN/SAC Code");
            TestField("Sales Unit of Measure");
            TestField(Description);
        // TestField("Item Category Code");
        end;
    //MJ - end
    end;
    trigger OnDelete()
    var
        myInt: Integer;
        UserSetup: Record "User Setup";
    begin
    // if UserSetup.Get(UserId) and not (UserSetup."Delete Permison") then
    //     Error('You Do Not Have Permison');
    end;
    var
//  [IntegrationEvent(false, false)]
// local procedure OnAfterValidateItemCategoryCode(var Item: Record Item; xItem: Record Item)
// begin
// end;
}
