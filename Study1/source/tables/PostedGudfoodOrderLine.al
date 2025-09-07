table 50121 "Posted Gudfood Order Line"
{
    DataClassification = CustomerContent;
    Caption = 'Posted Gudfood Order Line';

    fields
    {
        field(10; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Posted Gudfood Order Header";
            DataClassification = CustomerContent;
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(30; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Gudfood Order Header"."Sell-to Customer No." where("No." = field("Order No.")));
            Editable = false;
        }
        field(40; "Date Created"; Date)
        {
            Caption = 'Date Created';
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Gudfood Order Header"."Date Created" where("No." = field("Order No.")));
            Editable = false;
        }
        field(50; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = "Gudfood Item";
            DataClassification = CustomerContent;
        }
        field(60; "Item Type"; Enum "Gudfood Item Type")
        {
            Caption = 'Item Type';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(70; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(80; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(90; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(100; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(110; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Order No.", "Line No.")
        {
            Clustered = true;
        }
    }
}