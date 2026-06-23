codeunit 50002 "workflow Approval Mgmt"
{
    trigger OnRun()
    begin
    end;
    [IntegrationEvent(false, false)]
    procedure OnsendindentDocforApproval(var IndentHdr: Record "Indent Header")
    begin
    end;
    [IntegrationEvent(false, false)]
    procedure OnCancelIndentDocforApproval(var IndentHdr: Record "Indent Header")
    begin
    end;
    procedure ISIndentWorkflowEnabled(Var IndentHdr: Record "Indent Header"): Boolean var
        myInt: Integer;
    begin
        exit(WorkflowManagement.CanExecuteWorkflow(IndentHdr, WorkflowEventHandling.RunWorkflowOnSendIndentForApprovalCode));
    end;
    procedure CheckIndentApprovalWorkflowenabled(IndentHdr: Record "Indent Header"): Boolean var
        myInt: Integer;
    begin
        if not ISIndentWorkflowEnabled(IndentHdr)then Error('Approval Worklow is not enabled');
        exit(true);
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', true, true)]
    procedure SetstatusPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    var
        IndentHdr: Record "Indent Header";
    begin
        RecRef.GetTable(Variant);
        case RecRef.Number of database::"Indent Header": begin
            RecRef.SETTABLE(IndentHdr);
            IndentHdr.VALIDATE(IndentHdr.status, IndentHdr.status::"Pending Approval");
            IndentHdr.MODIFY(TRUE);
            Variant:=IndentHdr;
        end;
        end;
        IsHandled:=true;
    end;
    var myInt: Integer;
    Codeworkflowmgmt: Codeunit "Approvals Mgmt.";
    WorkflowManagement: Codeunit "Workflow Management";
    WorkflowEventHandling: Codeunit workflowApproval;
}
