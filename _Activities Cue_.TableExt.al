tableextension 50041 "Activities Cue" extends "Activities Cue"
{
    fields
    {
        field(50000; "TotalSaleAmtYTD"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "TotalSaleAmtYTDLastYear"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; COESales; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; FOODSales; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; GASales; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; MPSales; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50006; RICESales; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; TotalBranchSale; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; COEPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50009; FOODPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50010; GAPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50011; MPPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; RICEPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; TotalBranchPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50014; TotalSaleGST; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50015; TotalPurchasseGST; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50016; ExportSale; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50017; DomesticSale; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50018; ExportPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50019; DomesticPurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50020; SaleThisMonth; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50021; NotDue; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50022; UpcomeingDue; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50023; NotDuePurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50024; UpcomeingDuePurchase; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50025; PurchseThisMonth; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50026; OverDueSaleInvocie; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50027; "TotalPurchaseAmtYTD"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50028; "TotalPurchaseAmtYTDLastYear"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50029; PurchaseThisMonth; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50030; OverDuePurchaseInvocie; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50031; SaleLastMonth; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50032; PurchaseLastMonth; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50033; "Pending Sales Orders"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type"=filter(Order), "Sell-to Customer No."=filter(<>''), "Short Close"=filter(false)));
            FieldClass = FlowField;
        }
        field(50034; "Completed Sales Orders"; Integer)
        {
            CalcFormula = count("Purch. Inv. Header");
            FieldClass = FlowField;
        }
        field(50035; "Shipped Not Invoiced"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type"=filter(Order), "Shipped Not Invoiced"=filter(true)));
            FieldClass = FlowField;
        }
        field(50036; "Completely Shipped Not Invoiced"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type"=filter(Order), "Shipped Not Invoiced"=filter(true), "Completely Shipped"=filter(true)));
            FieldClass = FlowField;
        }
        field(50037; "Short CLose"; Integer)
        {
            CalcFormula = count("Sales Invoice Header");
            FieldClass = FlowField;
        }
        field(50038; "Export Sales Orders"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type"=filter(Order), "Customer Posting Group"=filter('EXPORT')));
            // CalcFormula = count("Sales Header"."Document Type" = const(order),"Sales Header"."Customer Posting Group" = filter('EXPORT'));
            FieldClass = FlowField;
        }
    }
}
