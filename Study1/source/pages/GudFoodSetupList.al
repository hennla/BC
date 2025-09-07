page 50131 "Gudfood Setup Init"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Gudfood Setup";

    layout
    {
        area(Content)
        {
            group(Info)
            {
                field("Last Item No."; Rec."Last Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last Order No."; Rec."Last Order No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(InitSetup)
            {
                Caption = 'Init setup';
                Image = Import;
                ToolTip = 'Init setup';

                trigger OnAction()
                begin
                    Rec.InitSetup();
                end;
            }
        }
    }
}