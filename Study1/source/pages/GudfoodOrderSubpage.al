page 50111 "Gudfood Order Subpage"
{
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Gudfood Order Line";
    DelayedInsert = true;
    AutoSplitKey = true;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Item Type"; Rec."Item Type")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // Устанавливаем номер заказа для новой строки
        if Rec."Order No." = '' then
            Rec."Order No." := GetOrderNo();

        // Генерируем Line No. сразу при создании записи
        if Rec."Line No." = 0 then
            Rec."Line No." := Rec.GetNextLineNo();
    end;

    local procedure GetOrderNo(): Code[20]
    var
        OrderHeader: Record "Gudfood Order Header";
    begin
        if OrderHeader.Get(Rec."Order No.") then
            exit(OrderHeader."No.");
        // Логика для случая, когда Order No. не установлен
    end;

}