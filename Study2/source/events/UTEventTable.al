table 50130 "UT Event"
{
    DataClassification = CustomerContent;
    Caption = 'Event';

    fields
    {
        field(10; "No."; Code[20])
        {
            Caption = 'Номер';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(20; "Event Date"; Date)
        {
            Caption = 'Дата події';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(30; "Course Code"; Code[20])
        {
            Caption = 'Код лекції';
            TableRelation = "UT Course".Code;
        }
        field(40; "Course Name"; text[50])
        {
            Caption = 'Назва лекції';
            FieldClass = FlowField;
            CalcFormula = lookup("UT Course".Name where("Code" = field("Course Code")));
            Editable = false;
        }
        field(50; "Instructor Code"; Code[20])
        {
            Caption = 'Код лектора';
            TableRelation = Resource."No.";
        }
        field(60; "Instructor Name"; text[100])
        {
            Caption = 'Ім''я лектора';
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field("Instructor Code")));
            Editable = false;
        }
        field(70; "No. of Registered Participants"; Integer)
        {
            Caption = 'Кількість зареєстрованих';
            Editable = false;
        }
        field(80; "No. of Actual Participants"; Integer)
        {
            Caption = 'Кількість учасників';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("UT Event Participant"
                                where("Event No." = field("No."),
                                      "Registration Confirmed" = const(true)));
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(EventDate; "Event Date")
        {
            Clustered = false;
        }
    }
}