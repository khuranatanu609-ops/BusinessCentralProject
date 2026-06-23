codeunit 50006 MultiSelectFilter
{
    // procedure AddQuotes(inString: Text): Text
    // begin
    //     inString := ReplaceString(inString, '"', '""');
    //     if DelChr(inString, '=', ' &[()*@<>=.!?') = inString then
    //         exit(inString);
    //     exit('"' + inString + '"');
    // end;
    // procedure ReplaceString(String: Text; FindWhat: Text; ReplaceWith: Text): Text
    // var
    //     NewString: Text;
    // begin
    //     while STRPOS(String, FindWhat) > 0 do begin
    //         NewString := NewString + DELSTR(String, STRPOS(String, FindWhat)) + ReplaceWith;
    //         String := COPYSTR(String, STRPOS(String, FindWhat) + STRLEN(FindWhat));
    //     end;
    //     NewString := NewString + String;
    //     exit(NewString);
    // end;
    // // procedure GetSelectionFilter(var TempRecRef: RecordRef; SelectionFieldID: Integer): Text
    // // var
    // //     RecRef: RecordRef;
    // //     FieldRef: FieldRef;
    // //     FirstRecRef: Text;
    // //     LastRecRef: Text;
    // //     SelectionFilter: Text;
    // //     SavePos: Text;
    // //     TempRecRefCount: Integer;
    // //     More: Boolean;
    // // begin
    // //     if TempRecRef.IsTemporary then begin
    // //         RecRef := TempRecRef.Duplicate;
    // //         RecRef.Reset();
    // //     end else
    // //         RecRef.Open(TempRecRef.Number, false, TempRecRef.CurrentCompany);
    // //     TempRecRefCount := TempRecRef.Count();
    // //     if TempRecRefCount > 0 then begin
    // //         TempRecRef.Ascending(true);
    // //         TempRecRef.Find('-');
    // //         while TempRecRefCount > 0 do begin
    // //             TempRecRefCount := TempRecRefCount - 1;
    // //             RecRef.SetPosition(TempRecRef.GetPosition);
    // //             RecRef.Find;
    // //             FieldRef := RecRef.Field(SelectionFieldID);
    // //             FirstRecRef := Format(FieldRef.Value);
    // //             LastRecRef := FirstRecRef;
    // //             More := TempRecRefCount > 0;
    // //             while More do
    // //                 if RecRef.Next() = 0 then
    // //                     More := false
    // //                 else begin
    // //                     SavePos := TempRecRef.GetPosition;
    // //                     TempRecRef.SetPosition(RecRef.GetPosition);
    // //                     if not TempRecRef.Find then begin
    // //                         More := false;
    // //                         TempRecRef.SetPosition(SavePos);
    // //                     end else begin
    // //                         FieldRef := RecRef.Field(SelectionFieldID);
    // //                         LastRecRef := Format(FieldRef.Value);
    // //                         TempRecRefCount := TempRecRefCount - 1;
    // //                         if TempRecRefCount = 0 then
    // //                             More := false;
    // //                     end;
    // //                 end;
    // //             if SelectionFilter <> '' then
    // //                 SelectionFilter := SelectionFilter + '|';
    // //             if FirstRecRef = LastRecRef then
    // //                 SelectionFilter := SelectionFilter + AddQuotes(FirstRecRef)
    // //             else
    // //                 SelectionFilter := SelectionFilter + AddQuotes(FirstRecRef) + '|' +
    // //                 AddQuotes(LastRecRef);
    // //             if TempRecRefCount > 0 then
    // //                 TempRecRef.Next;
    // //         end;
    // //         exit(SelectionFilter);
    // //     end;
    // // end;
    // procedure GetSelectionFilter(var TempRecRef: RecordRef; SelectionFieldID: Integer): Text
    // var
    //     RecRef: RecordRef;
    //     FieldRef: FieldRef;
    //     FirstRecRef: Text;
    //     LastRecRef: Text;
    //     SelectionFilter: Text;
    //     SavePos: Text;
    //     TempRecRefCount: Integer;
    //     More: Boolean;
    // begin
    //     if TempRecRef.IsTemporary then begin
    //         RecRef := TempRecRef.Duplicate;
    //         RecRef.Reset();
    //     end else
    //         RecRef.Open(TempRecRef.Number, false, TempRecRef.CurrentCompany);
    //     TempRecRefCount := TempRecRef.Count();
    //     if TempRecRefCount > 0 then begin
    //         TempRecRef.Ascending(true);
    //         TempRecRef.Find('-');
    //         while TempRecRefCount > 0 do begin
    //             TempRecRefCount := TempRecRefCount - 1;
    //             RecRef.SetPosition(TempRecRef.GetPosition);
    //             RecRef.Find;
    //             FieldRef := RecRef.Field(SelectionFieldID);
    //             FirstRecRef := Format(FieldRef.Value);
    //             LastRecRef := FirstRecRef;
    //             More := TempRecRefCount > 0;
    //             while More do
    //                 if RecRef.Next() = 0 then
    //                     More := false
    //                 else begin
    //                     SavePos := TempRecRef.GetPosition;
    //                     TempRecRef.SetPosition(RecRef.GetPosition);
    //                     if not TempRecRef.Find then begin
    //                         More := false;
    //                         TempRecRef.SetPosition(SavePos);
    //                     end else begin
    //                         FieldRef := RecRef.Field(SelectionFieldID);
    //                         LastRecRef := Format(FieldRef.Value);
    //                         TempRecRefCount := TempRecRefCount - 1;
    //                         if TempRecRefCount = 0 then
    //                             More := false;
    //                     end;
    //                 end;
    //             if SelectionFilter <> '' then
    //                 SelectionFilter := SelectionFilter + '|';  // <<=== ye important hai pipe lagana
    //             // Jab First aur Last same ho to ek hi value add karo
    //             if FirstRecRef = LastRecRef then
    //                 SelectionFilter := SelectionFilter + AddQuotes(FirstRecRef)
    //             else begin
    //                 // Alag alag honge to dono separately add karenge pipe ke sath
    //                 SelectionFilter := SelectionFilter + AddQuotes(FirstRecRef) + '|' + AddQuotes(LastRecRef);
    //             end;
    //             if TempRecRefCount > 0 then
    //                 TempRecRef.Next;
    //         end;
    //         exit(SelectionFilter);
    //     end;
    // end;
    // procedure GetSelectionFilterForInstitute(var RecInstitute: Record Vendor): Text
    // var
    //     RecRef: RecordRef;
    // begin
    //     RecRef.GetTable(RecInstitute);
    //     exit(GetSelectionFilter(RecRef, RecInstitute.FieldNo("No.")));
    // end;
    procedure AddQuotes(inString: Text): Text begin
        inString:=ReplaceString(inString, '"', '""');
        if DelChr(inString, '=', ' &[()*@<>=.!?') = inString then exit(inString);
        exit('"' + inString + '"');
    end;
    procedure ReplaceString(String: Text; FindWhat: Text; ReplaceWith: Text): Text var
        NewString: Text;
    begin
        while STRPOS(String, FindWhat) > 0 do begin
            NewString:=NewString + DELSTR(String, STRPOS(String, FindWhat)) + ReplaceWith;
            String:=COPYSTR(String, STRPOS(String, FindWhat) + STRLEN(FindWhat));
        end;
        NewString:=NewString + String;
        exit(NewString);
    end;
    procedure GetSelectionFilter(var TempRecRef: RecordRef; SelectionFieldID: Integer): Text var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        FirstRecRef, LastRecRef, SelectionFilter, SavePos: Text;
        TempRecRefCount: Integer;
        More: Boolean;
        FieldValue: Text;
    begin
        if TempRecRef.IsTemporary then begin
            RecRef:=TempRecRef.Duplicate();
            RecRef.Reset();
        end
        else
            RecRef.Open(TempRecRef.Number, false, TempRecRef.CurrentCompany);
        TempRecRefCount:=TempRecRef.Count();
        if TempRecRefCount > 0 then begin
            TempRecRef.Ascending(true);
            TempRecRef.Find('-');
            while TempRecRefCount > 0 do begin
                TempRecRefCount:=TempRecRefCount - 1;
                RecRef.SetPosition(TempRecRef.GetPosition());
                RecRef.Find();
                FieldRef:=RecRef.Field(SelectionFieldID);
                FirstRecRef:=Format(FieldRef.Value);
                LastRecRef:=FirstRecRef;
                More:=TempRecRefCount > 0;
                while More do if RecRef.Next() = 0 then More:=false
                    else
                    begin
                        SavePos:=TempRecRef.GetPosition();
                        TempRecRef.SetPosition(RecRef.GetPosition());
                        if not TempRecRef.Find()then begin
                            More:=false;
                            TempRecRef.SetPosition(SavePos);
                        end
                        else
                        begin
                            FieldRef:=RecRef.Field(SelectionFieldID);
                            LastRecRef:=Format(FieldRef.Value);
                            TempRecRefCount:=TempRecRefCount - 1;
                            if TempRecRefCount = 0 then More:=false;
                        end;
                    end;
                if SelectionFilter <> '' then SelectionFilter:=SelectionFilter + '|';
                if FirstRecRef = LastRecRef then SelectionFilter:=SelectionFilter + AddQuotes(FirstRecRef)
                else
                    SelectionFilter:=SelectionFilter + AddQuotes(FirstRecRef) + '|' + AddQuotes(LastRecRef);
                if TempRecRefCount > 0 then TempRecRef.Next();
            end;
            exit(SelectionFilter);
        end;
    end;
    // procedure GetSelectionFilter(var TempRecRef: RecordRef; SelectionFieldID: Integer): Text
    // var
    //     RecRef: RecordRef;
    //     FieldRef: FieldRef;
    //     SelectionFilter: Text;
    //     FieldValue: Text;
    // begin
    //     if TempRecRef.IsTemporary then begin
    //         RecRef := TempRecRef.Duplicate;
    //         RecRef.Reset();
    //     end else
    //         RecRef.Open(TempRecRef.Number, false, TempRecRef.CurrentCompany);
    //     if TempRecRef.Count() > 0 then begin
    //         TempRecRef.FindSet();
    //         repeat
    //             RecRef.SetPosition(TempRecRef.GetPosition);
    //             RecRef.Find();
    //             FieldRef := RecRef.Field(SelectionFieldID);
    //             FieldValue := Format(FieldRef.Value);
    //             if SelectionFilter <> '' then
    //                 SelectionFilter := SelectionFilter + '|';
    //             SelectionFilter := SelectionFilter + AddQuotes(FieldValue);
    //         until TempRecRef.Next() = 0;
    //     end;
    //     exit(SelectionFilter);
    // end;
    procedure GetSelectionFilterForInstitute(var RecInstitute: Record Vendor): Text var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(RecInstitute);
        exit(GetSelectionFilter(RecRef, RecInstitute.FieldNo("No.")));
    end;
}
