pageextension 50125 "Page Menu Extension" extends "Business Manager Role Center"
{
    actions
    {
        addafter(Action41)
        {
            group(Gudfood)
            {

                Caption = 'Gudfood';
                //Image = Warehouse;
                action(OpenItems)
                {
                    Caption = 'Items';
                    //Image = List;
                    RunObject = page "Gudfood Item List";
                    ApplicationArea = All;
                }
                action(OpenOrders)
                {
                    Caption = 'Orders';
                    //Image = List;
                    RunObject = page "Gudfood Order List";
                    ApplicationArea = All;
                }
                action(OpenPostedOrders)
                {
                    Caption = 'Posted Orders';
                    //Image = List;
                    RunObject = page "Posted Gudfood Order List";
                    ApplicationArea = All;
                }
            }
        }

    }
}

