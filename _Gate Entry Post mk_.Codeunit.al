codeunit 50005 "Gate Entry Post mk"
{
    TableNo = "Gate Entry Header";
    Permissions = tabledata "Outward Gate Entry ItemLine"=RIMD,
        tabledata "Loading Details"=RIMD,
        tabledata "Posted Gate Entry Header"=RIMD,
        tabledata "Posted Gate Entry Line"=RIMD;

    trigger OnRun()
    begin
        OnBeforePostGateEntry(Rec);
        GateEntryHeader:=Rec;
        Rec.TestField("Posting Date");
        Rec.TestField("Document Date");
        if Rec."Entry Type" = Rec."Entry Type"::Outward then;
        //Rec.TestField("Invoice No.");
        //Start MJ 230824
        // if (Rec."Invoice No." = '') and (Rec."Shipment No." = '') then
        //         Error('You must fill in either the Invoice No. or Shipment No. before posting.');
        // //END MJ comment for Outword gate entry post
        GateEntryLine.Reset();
        GateEntryLine.SetRange("Entry Type", Rec."Entry Type");
        GateEntryLine.SetRange("Gate Entry No.", Rec."No.");
        if not GateEntryLine.FindFirst()then Error(NothingToPostErr);
        if GateEntryLine.FindSet()then repeat //Message(GateEntryLine.GetFilters);
                if GateEntryLine."Source Type" <> GateEntryLine."Source Type"::" " then GateEntryLine.TestField("Source No.");
                if GateEntryLine."Source Type" = GateEntryLine."Source Type"::" " then GateEntryLine.TestField(Description);
                OutwardGateEntryItemLine.Reset();
                OutwardGateEntryItemLine.SetRange("Document Line No.", GateEntryLine."Line No.");
                OutwardGateEntryItemLine.SetRange("Entry Type", OutwardGateEntryItemLine."Entry Type"::Outward);
                OutwardGateEntryItemLine.SetRange("Gate Entry No.", GateEntryLine."Gate Entry No.");
                OutwardGateEntryItemLine.SetRange("SO Document No.", GateEntryLine."Source No.");
                if OutwardGateEntryItemLine.FindFirst()then repeat LoadingDetails.Reset();
                        LoadingDetails.SetRange("Document Line No.", OutwardGateEntryItemLine."Line No.");
                        LoadingDetails.SetRange("Entry Type", LoadingDetails."Entry Type"::Outward);
                        LoadingDetails.SetRange("Gate Entry No.", OutwardGateEntryItemLine."Gate Entry No.");
                        // LoadingDetails.SetRange("Line No.", OutwardGateEntryItemLine."Line No.");
                        if LoadingDetails.FindFirst()then begin
                            if(LoadingDetails."first Weight" = 0) or (LoadingDetails."Second Weight" = 0) or (LoadingDetails."Location Code" = '')then Error('Please Check Loading Details' + LoadingDetails.GetFilters)end;
                    // end else begin
                    //     LoadingDetails.TestField("first Weight");
                    //     LoadingDetails.TestField("Second Weight");
                    //     LoadingDetails.TestField("Location Code");
                    // end;
                    // begin
                    //     
                    // end;
                    until OutwardGateEntryItemLine.Next() = 0;
            until GateEntryLine.Next() = 0;
        if GuiAllowed then Window.Open('#1###########################\\' + PostingLinesLbl);
        if GuiAllowed then Window.Update(1, StrSubstNo(GateEntryNoLbl, GateEntryLbl, Rec."No."));
        if Rec."Posting No. Series" = '' then begin
            Record:=Rec;
            PostingNoSeries.GetPostingNoSeriesCode(Record);
            Rec:=Record;
            Rec.Modify();
        end;
        if Rec."Posting No." = '' then begin
            Rec."Posting No.":=NoSeriesMgt.GetNextNo(Rec."Posting No. Series", Rec."Posting Date", true);
            ModifyHeader:=true;
        end;
        if ModifyHeader then Rec.Modify();
        GateEntryLine.LockTable();
        PostedGateEntryHeader.Init();
        PostedGateEntryHeader.TransferFields(GateEntryHeader);
        PostedGateEntryHeader."No.":=Rec."Posting No.";
        PostedGateEntryHeader."No. Series":=Rec."Posting No. Series";
        PostedGateEntryHeader."Gate Entry No.":=Rec."No.";
        // PostedGateEntryHeader.Posted := true //MJ COMMENT 16/11/23 
        if GuiAllowed then Window.Update(1, StrSubstNo(GateEntryUpdateLbl, Rec."No.", PostedGateEntryHeader."No."));
        PostedGateEntryHeader.Insert();
        GateEntryHandler.CopyCommentLines(Rec."Entry Type", Rec."Entry Type", Rec."No.", PostedGateEntryHeader."No.");
        GateEntryLine.Reset();
        GateEntryLine.SetRange("Entry Type", Rec."Entry Type");
        GateEntryLine.SetRange("Gate Entry No.", Rec."No.");
        LineCount:=0;
        if GateEntryLine.FindSet()then repeat LineCount+=1;
                if GuiAllowed then Window.Update(2, LineCount);
                PostedGateEntryLine.Init();
                PostedGateEntryLine.TransferFields(GateEntryLine);
                PostedGateEntryLine."Entry Type":=PostedGateEntryHeader."Entry Type";
                PostedGateEntryLine."Gate Entry No.":=PostedGateEntryHeader."No.";
                PostedGateEntryLine.Insert();
            until GateEntryLine.Next() = 0;
        OnAfterPostGateEntry(PostedGateEntryHeader); //Kartik
        PAGE.Run(PAGE::"Posted Inward Gate Entry", PostedGateEntryHeader);
        Rec.Delete();
        GateEntryLine.DeleteAll();
        if GuiAllowed then Window.Close();
        Rec:=GateEntryHeader;
    end;
    var LoadingDetails: Record "Loading Details";
    OutwardGateEntryItemLine: Record "Outward Gate Entry ItemLine";
    GateEntryHeader: Record "Gate Entry Header";
    GateEntryLine: Record "Gate Entry Line";
    PostedGateEntryHeader: Record "Posted Gate Entry Header";
    PostedGateEntryLine: Record "Posted Gate Entry Line";
    PostingNoSeries: Record "Posting No. Series";
    NoSeriesMgt: Codeunit "No. Series";
    GateEntryHandler: Codeunit "Gate Entry Handler";
    Record: Variant;
    Window: Dialog;
    ModifyHeader: Boolean;
    LineCount: Integer;
    NothingToPostErr: Label 'There is nothing to post.';
    PostingLinesLbl: Label 'Posting Lines #2######\', Comment = '#2 = Open Dialog Window';
    GateEntryLbl: Label 'Gate Entry.';
    GateEntryNoLbl: Label '%1 %2', Comment = '%1 = Gate Entry Caption,%2 = Gate Entry No.';
    GateEntryUpdateLbl: Label 'Gate Entry %1 -> Posted Gate Entry %2.', Comment = '%1 = No., %2 =  PostedGateEntryHeader.No.';
    [IntegrationEvent(false, false)]
    local procedure OnAfterPostGateEntry(var PGEH: Record "Posted Gate Entry Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    local procedure OnBeforePostGateEntry(var GateEntryHeader: Record "Gate Entry Header")
    begin
    end;
}
