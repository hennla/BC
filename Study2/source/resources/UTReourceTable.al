tableextension 50120 "UT Resource" extends Resource
{
    fields
    {
        field(100; "Instructor Level"; Integer)
        {
            Caption = 'Рівень інструктора';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(110; "No. of Courses"; Integer)
        {
            Caption = 'Кількість курсів';
            FieldClass = FlowField;
            CalcFormula = count("UT Course"
                                where("Instructor Code" = field("No.")));
        }
    }

    fieldgroups
    {
        addlast(DropDown; "No.", Name, "Instructor Level", "No. of Courses")
        {

        }

    }

}