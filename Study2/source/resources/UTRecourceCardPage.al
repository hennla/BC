pageextension 50126 "UT Recource Card" extends "Resource Card"
{
    layout
    {
        addlast(Content)
        {
            group("Instructor Info")
            {
                Caption = 'Інструктор';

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

}
