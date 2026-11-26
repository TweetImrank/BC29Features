page 90702 Samplepage
{
    ApplicationArea = All;
    SourceTable = Customer;
    AboutText = 'This is a sample page for the Customer table.';
    AboutTitle = 'Sample Page';
    tooltip = 'This is a sample page for the Customer table.';
    PageType = List;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Name"; Rec."Name")
                {
                }
            }
        }
    }

}