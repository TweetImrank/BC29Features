pageextension 90701 CustomerListExt extends "Customer List"
{
    actions
    {
        addlast(Processing)
        {
            action(GetCustomer)
            {
                //Tooltip is inherited from the page definition
                ApplicationArea = All;
                RunObject = Page "Samplepage";
            }
        }
        addlast(Category_Category7)
        {
            actionref(GetCustomer_Promoted; GetCustomer)
            {
            }
        }
    }
}