page 50110 "Gudfood Order List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Gudfood Order Header";
    CardPageId = "Gudfood Order";
    Caption = 'Gudfood Orders';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Orders)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                }
                field("Total Qty."; Rec."Total Qty.")
                {
                    ApplicationArea = All;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(NewOrder)
            {
                Caption = 'New Order';
                Image = New;
                ApplicationArea = All;

                trigger OnAction()
                var
                    GudfoodOrder: Record "Gudfood Order Header";
                begin
                    GudfoodOrder.Init();
                    GudfoodOrder.Insert(true);
                    Page.Run(Page::"Gudfood Order", GudfoodOrder);
                end;
            }
        }
    }
}