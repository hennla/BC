table 50100 "UT Course"
{
    DataClassification = CustomerContent;
    Caption = 'Cource';
    LookupPageId = "UT Course List";
    //DrillDownPageId = "UT Courses List";
    fields
    {
        field(10; "Code"; Code[20])
        {
            Caption = 'Код лекції';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(20; "Course Type"; Enum "UT Cource type")
        {
            Caption = 'Тип напрямку';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(30; "Name"; text[50])
        {
            Caption = 'Назва лекції';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(40; "Instructor Code"; Code[20])
        {
            Caption = 'Код лектора';
            TableRelation = Resource."No.";
        }
        field(50; "Instructor Name"; text[100])
        {
            Caption = 'Ім''я лектора';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field("Instructor Code")));
            Editable = false;
        }
        field(60; "Instructor Level"; Integer)
        {
            Caption = 'Рівень інструктора';
            FieldClass = FlowField;
            CalcFormula = lookup("Resource"."Instructor Level" where("No." = field("Instructor Code")));
            Editable = false;
        }

        field(70; "No. of Courses"; Integer)
        {
            Caption = 'Кількість курсів';
            FieldClass = FlowField;
            CalcFormula = lookup("Resource"."No. of Courses" where("No." = field("Instructor Code")));
            Editable = false;
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}