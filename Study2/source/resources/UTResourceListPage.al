pageextension 50125 "UT Resource List" extends "Resource List"
{
    layout
    {
        addlast(Content)
        {
            field("Instructor Level"; Rec."Instructor Level")
            {
                ApplicationArea = All;
            }

            field("No. of Courses"; Rec."No. of Courses")
            {
                ApplicationArea = All;
            }
        }
    }
}
