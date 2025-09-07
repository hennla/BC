table 50111 "Gudfood Order Line"
{
    DataClassification = CustomerContent;
    Caption = 'Gudfood Order Line';

    fields
    {
        field(10; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Gudfood Order Header";
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(30; "Sell-to Customer No."; Code[20])
        {
            Caption = 'Sell-to Customer No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Gudfood Order Header"."Sell-to Customer No." where("No." = field("Order No.")));
            Editable = false;
        }
        field(40; "Date Created"; Date)
        {
            Caption = 'Date Created';
            FieldClass = FlowField;
            CalcFormula = lookup("Gudfood Order Header"."Date Created" where("No." = field("Order No.")));
            Editable = false;
        }
        field(50; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = "Gudfood Item";
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                GudfoodItem: Record "Gudfood Item";
            begin
                if GudfoodItem.Get("Item No.") then begin
                    Description := GudfoodItem.Description;
                    "Item Type" := GudfoodItem.Type;
                    "Unit Price" := GudfoodItem."Unit Price";
                end else begin
                    Description := '';
                    "Item Type" := "Item Type"::Salat;
                    "Unit Price" := 0;
                end;
            end;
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
            MinValue = 0;

            trigger OnValidate()
            begin
                Amount := Quantity * "Unit Price";
            end;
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
        /* field(110; "Posted"; Boolean)
        {
            Caption = 'Posted';
            DataClassification = CustomerContent;
            Editable = false;
        } */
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

    procedure GetNextLineNo(): Integer
    var
        OrderLine: Record "Gudfood Order Line";
    begin
        OrderLine.SetRange("Order No.", "Order No.");
        if OrderLine.FindLast() then
            exit(OrderLine."Line No." + 10000);

        exit(10000);
    end;

}