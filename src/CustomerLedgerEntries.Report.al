report 90700 "Customer Ledger Entries"
{
    Caption = 'Customer Ledger Entries';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultRenderingLayout = ExcelLayout;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.", "Customer Posting Group";
            PrintOnlyIfDetail = true;

            column(CustomerNo; "No.") { IncludeCaption = true; }
            column(CustomerName; Name) { IncludeCaption = true; }

            dataitem(CustLedgerEntry; "Cust. Ledger Entry")
            {
                DataItemLink = "Customer No." = field("No.");
                DataItemTableView = sorting("Customer No.", "Posting Date");
                RequestFilterFields = "Posting Date", "Document Type";

                column(EntryNo; "Entry No.") { IncludeCaption = true; }
                column(PostingDate; "Posting Date") { IncludeCaption = true; }
                column(DocumentType; "Document Type") { IncludeCaption = true; }
                column(DocumentNo; "Document No.") { IncludeCaption = true; }
                column(Description; Description) { IncludeCaption = true; }
                column(CurrencyCode; "Currency Code") { IncludeCaption = true; }
                column(Amount; Amount) { IncludeCaption = true; }
                column(RemainingAmount; "Remaining Amount") { IncludeCaption = true; }
                column(Open; Open) { IncludeCaption = true; }
            }
        }
    }

    rendering
    {
        layout(ExcelLayout)
        {
            Type = Excel;
            LayoutFile = 'src/layouts/CustomerLedgerEntries.xlsx';
        }
    }
}
