codeunit 50001 "Workflow Response Codeunit"
{
    trigger OnRun()
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnAddWorkflowResponsePredecessorsToLibrary', '', true, true)]
    local procedure AddResponseProcessors(ResponseFunctionName: Code[128])
    begin
        case ResponseFunctionName of CodeWorkflowResponseHandling.SetStatusToPendingApprovalCode: begin
            CodeWorkflowResponseHandling.AddResponsePredecessor(CodeWorkflowResponseHandling.SetStatusToPendingApprovalCode, WorkflowEventHandling.RunWorkflowOnSendIndentForApprovalCode);
        end;
        CodeWorkflowResponseHandling.CreateApprovalRequestsCode: begin
            CodeWorkflowResponseHandling.AddResponsePredecessor(CodeWorkflowResponseHandling.CreateApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnSendIndentForApprovalCode);
        end;
        CodeWorkflowResponseHandling.SendApprovalRequestForApprovalCode: begin
            CodeWorkflowResponseHandling.AddResponsePredecessor(CodeWorkflowResponseHandling.SendApprovalRequestForApprovalCode, WorkflowEventHandling.RunWorkflowOnSendIndentForApprovalCode);
        end;
        CodeWorkflowResponseHandling.PostDocumentAsyncCode: begin
            CodeWorkflowResponseHandling.AddResponsePredecessor(CodeWorkflowResponseHandling.PostDocumentAsyncCode, WorkflowEventHandling.RunWorkflowOnAfterReleaseIndentCode);
        end;
        CodeWorkflowResponseHandling.PostDocumentCode: begin
            CodeWorkflowResponseHandling.AddResponsePredecessor(CodeWorkflowResponseHandling.PostDocumentCode, WorkflowEventHandling.RunWorkflowOnAfterReleaseIndentCode);
        end;
        CodeWorkflowResponseHandling.CancelAllApprovalRequestsCode: begin
            CodeWorkflowResponseHandling.AddResponsePredecessor(CodeWorkflowResponseHandling.CancelAllApprovalRequestsCode, WorkflowEventHandling.RunWorkflowOnCancelIndentApprovalRequestCode);
        end;
        end;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', true, true)]
    local procedure releaseDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        IndentHdr: Record "Indent Header";
    begin
        case RecRef.Number of database::"Indent Header": begin
            RecRef.SetTable(IndentHdr);
            if IndentHdr.Status = IndentHdr.status::"Pending Approval" then begin
                IndentHdr.Status:=IndentHdr.Status::Released;
                IndentHdr.Modify();
                Commit();
            end;
        end;
        end;
        Handled:=true;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', true, true)]
    local procedure openDocument(RecRef: RecordRef; var Handled: Boolean)
    var
        IndentHdr: Record "Indent Header";
    begin
        case RecRef.Number of Database::"Indent Header": begin
            RecRef.SetTable(IndentHdr);
            if IndentHdr.Status = IndentHdr.Status::"Pending Approval" then begin
                IndentHdr.Status:=IndentHdr.Status::Open;
                IndentHdr.Modify();
                Commit();
            end;
        end;
        end;
        handled:=true;
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterPopulateApprovalEntryArgument', '', true, true)]
    local procedure OnAfterPopulateApprovalEntryArgument1(WorkflowStepInstance: Record "Workflow Step Instance"; var ApprovalEntryArgument: Record "Approval Entry"; var IsHandled: Boolean; var RecRef: RecordRef);
    var
        IndentHdr: Record "Indent Header";
    begin
        case RecRef.Number of DATABASE::"Indent Header": begin
            RecRef.SetTable(IndentHdr);
            ApprovalEntryArgument."Document No.":=Format(IndentHdr."Indent No.");
        end;
        end;
    end;
    var CodeWorkflowResponseHandling: Codeunit "Workflow Response Handling";
    WorkflowEventHandling: Codeunit workflowApproval;
}
