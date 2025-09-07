page 50136 "UT Event Documnet"
{
    ApplicationArea = All;
    Caption = 'UTEventListPage';
    PageType = Document;
    SourceTable = "UT Event";
    UsageCategory = Documents;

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
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                }
                field("Course Code"; Rec."Course Code")
                {
                    ApplicationArea = All;
                }
                field("Course Name"; Rec."Course Name")
                {
                    ApplicationArea = All;
                }
                field("Instructor Code"; Rec."Instructor Code")
                {
                    ApplicationArea = All;
                }
                field("Instructor Name"; Rec."Instructor Name")
                {
                    ApplicationArea = All;
                }
                field("No. of Registered Participants"; Rec."No. of Registered Participants")
                {
                    ApplicationArea = All;
                }
                field("No. of Actual Participants"; Rec."No. of Actual Participants")
                {
                    ApplicationArea = All;
                }
            }


            part(Lines; "UT Event Documnet Subpage")
            {
                SubPageLink = "Event No." = field("No.");
                ApplicationArea = All;
            }
        }
    }
}