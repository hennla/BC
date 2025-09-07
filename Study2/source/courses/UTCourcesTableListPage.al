page 50105 "UT Course List"
{
    Caption = 'UT Courses';
    PageType = List;
    SourceTable = "UT Course";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Courses)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field("Name"; Rec."Name")
                {
                    ApplicationArea = All;
                }
                field("Course Type"; Rec."Course Type")
                {
                    ApplicationArea = All;
                }
                field("Instructor Code"; Rec."Instructor Code")
                {
                    ApplicationArea = All;
                    TableRelation = Resource."No.";
                }
                field("Instructor Name"; Rec."Instructor Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Instructor Level"; Rec."Instructor Level")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No. of Courses"; Rec."No. of Courses")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }
}