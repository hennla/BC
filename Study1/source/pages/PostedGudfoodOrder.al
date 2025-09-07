page 50121 "Posted Gudfood Order"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = History;
    SourceTable = "Posted Gudfood Order Header";
    Editable = false;
	DeleteAllowed = false;
	
    layout
    {
        area(Content)
        {
            group(General)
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
                field("Posting Date"; Rec."Posting Date")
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

            part(Lines; "Posted Gudfood Order Subpage")
            {
                SubPageLink = "Order No." = field("No.");
                ApplicationArea = All;
            }
        }
    }
}