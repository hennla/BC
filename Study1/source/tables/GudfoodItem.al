table 50100 "Gudfood Item"
{
    DataClassification = CustomerContent;
    Caption = 'Gudfood Item';
    LookupPageId = "Gudfood Item List";
    DrillDownPageId = "Gudfood Item List";

    fields
    {
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(20; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
        field(30; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(40; Type; Enum "Gudfood Item Type")
        {
            Caption = 'Type';
            DataClassification = CustomerContent;
        }
        field(50; "Shelf Life"; Date)
        {
            Caption = 'Shelf Life';
            DataClassification = CustomerContent;
        }
        field(60; "Qty. Ordered"; Decimal)
        {
            Caption = 'Qty. Ordered';
            FieldClass = FlowField;
            CalcFormula = sum("Posted Gudfood Order Line".Quantity where("Item No." = field("No.")));
            Editable = false;
        }
        field(70; "Qty. in Order"; Decimal)
        {
            Caption = 'Qty. in Order';
            FieldClass = FlowField;
            CalcFormula = sum("Gudfood Order Line".Quantity where("Item No." = field("No.")));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        GudfoodSetup: Record "Gudfood Setup";
    begin

        if "No." = '' then
            "No." := GudfoodSetup.GetNextItemNo();
    end;

}