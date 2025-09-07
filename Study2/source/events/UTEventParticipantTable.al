table 50140 "UT Event Participant"
{
    Caption = 'Event Participant';
    DataClassification = CustomerContent;

    fields
    {
        field(10; "Event No."; Code[20])
        {
            Caption = 'Номер події';
            TableRelation = "UT Event";
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(30; "Registration Date"; Date)
        {
            Caption = 'Дата реєстрації';
        }
        field(40; "Participant Contact No."; Code[20])
        {
            Caption = 'Контакт учасника';
            TableRelation = Contact."No." where(Type = const(Person));

            trigger OnValidate()
            var
                ContactRec: Record Contact;
            begin

                if ContactRec.Get("Participant Contact No.") then begin

                    "Participant Name" := ContactRec.Name;
                    "Participant Email" := ContactRec."E-Mail";
                    "Participant Phone" := ContactRec."Phone No."

                end else begin

                    Clear("Participant Name");
                    Clear("Participant Email");
                    Clear("Participant Phone");

                end;

            end;

        }
        field(50; "Participant Name"; Text[100])
        {
            Caption = 'Ім''я учасника';
        }
        field(60; "Participant Email"; Text[100])
        {
            Caption = 'Електронна пошта учасника';
        }
        field(70; "Participant Phone"; Text[30])
        {
            Caption = 'Номер телефону ';
        }
        field(80; "Registration Confirmed"; Boolean)
        {
            Caption = 'Підтвердив реєстрацію';
        }
        field(90; "Checked-in"; Boolean)
        {
            Caption = 'Підтвердив присутність';
        }
    }
    keys
    {
        key(PK; "Event No.")
        {
            Clustered = true;
        }
    }
}
