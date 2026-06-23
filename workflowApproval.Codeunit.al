codeunit 50003 workflowApproval
{
    trigger OnRun()
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', true, true)]
    local procedure CreateeventLibrary()
    begin
        CodworkflowEventhandling.AddEventToLibrary(RunWorkflowOnSendIndentForApprovalCode, Database::"Indent Header", IndentDocSendForApprovalEventDescTxt, 0, false);
        CodworkflowEventhandling.AddEventToLibrary(RunWorkflowOnCancelIndentApprovalRequestCode, Database::"Indent Header", IndentApprReqCancelledEventDescTxt, 0, false);
        CodworkflowEventhandling.AddEventToLibrary(RunWorkflowOnAfterReleaseIndentCode, Database::"Indent Header", IndentReleasedEventDescTxt, 0, false);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventPredecessorsToLibrary', '', true, true)]
    local procedure addeventprocessor(EventFunctionName: Code[128])
    begin
        case EventFunctionName of RunWorkflowOnAfterPostIndentCode: CodworkflowEventhandling.AddEventPredecessor(RunWorkflowOnAfterPostIndentCode, RunWorkflowOnAfterReleaseIndentCode);
        RunWorkflowOnCancelIndentApprovalRequestCode: CodworkflowEventhandling.AddEventPredecessor(RunWorkflowOnCancelIndentApprovalRequestCode, RunWorkflowOnSendIndentForApprovalCode);
        CodworkflowEventhandling.RunWorkflowOnApproveApprovalRequestCode: begin
            CodworkflowEventhandling.AddEventPredecessor(CodworkflowEventhandling.RunWorkflowOnApproveApprovalRequestCode, RunWorkflowOnSendIndentForApprovalCode);
        end;
        CodworkflowEventhandling.RunWorkflowOnRejectApprovalRequestCode: begin
            CodworkflowEventhandling.AddEventPredecessor(CodworkflowEventhandling.RunWorkflowOnRejectApprovalRequestCode, RunWorkflowOnSendIndentForApprovalCode);
        end;
        CodworkflowEventhandling.RunWorkflowOnDelegateApprovalRequestCode: begin
            CodworkflowEventhandling.AddEventPredecessor(CodworkflowEventhandling.RunWorkflowOnDelegateApprovalRequestCode, RunWorkflowOnSendIndentForApprovalCode);
        end;
        end;
    end;
    procedure RunWorkflowOnSendIndentForApprovalCode(): Code[128]var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnSendIndentForApproval'));
    end;
    procedure RunWorkflowOnCancelIndentApprovalRequestCode(): Code[128]var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnCancelIndentApprovalRequest'));
    end;
    procedure RunWorkflowOnAfterReleaseIndentCode(): Code[128]var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterReleaseIndent'));
    end;
    procedure RunWorkflowOnAfterPostIndentCode(): Code[128]var
        myInt: Integer;
    begin
        EXIT(UPPERCASE('RunWorkflowOnAfterPostIndent'));
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"workflow Approval Mgmt", 'OnsendIndentDocforApproval', '', true, true)]
    local procedure onsendIndentdocforapproval(var IndentHdr: Record "Indent Header")
    begin
        WorkflowMangement.HandleEvent(RunWorkflowOnSendIndentForApprovalCode(), IndentHdr);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"workflow Approval Mgmt", 'OnCancelIndentDocforApproval', '', true, true)]
    local procedure OncancelIndentDocforApproval(var IndentHdr: Record "Indent Header")
    begin
        WorkflowMangement.HandleEvent(RunWorkflowOnCancelIndentApprovalRequestCode(), IndentHdr);
    end;
    var myInt: Integer;
    CodworkflowEventhandling: Codeunit "Workflow Event Handling";
    IndentDocSendForApprovalEventDescTxt: Label 'Approval of a Indent Doc is Requested.';
    IndentApprReqCancelledEventDescTxt: Label 'Approval request for Indent Doc is Canceled.';
    IndentReleasedEventDescTxt: Label 'An Indent Doc is Released.';
    WorkflowMangement: Codeunit "Workflow Management";
}
