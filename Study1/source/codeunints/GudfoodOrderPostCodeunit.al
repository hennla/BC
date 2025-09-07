codeunit 50100 "Gudfood Order Post"
{
    procedure Run(var GudfoodOrderHeader: Record "Gudfood Order Header")
    var
        GudfoodOrderLine: Record "Gudfood Order Line";
        PostedGudfoodOrderHeader: Record "Posted Gudfood Order Header";
        PostedGudfoodOrderLine: Record "Posted Gudfood Order Line";
        PostingDate: Date;
    begin
        PostingDate := WorkDate(); // Используем текущую дату или можно брать из настройек

        // Создаем проведенный заголовок
        PostedGudfoodOrderHeader.Init();
        PostedGudfoodOrderHeader.TransferFields(GudfoodOrderHeader);
        PostedGudfoodOrderHeader."Posting Date" := PostingDate;
        PostedGudfoodOrderHeader.Insert(true);

        // Переносим строки
        GudfoodOrderLine.SetRange("Order No.", GudfoodOrderHeader."No.");
        if GudfoodOrderLine.FindSet() then
            repeat
                PostedGudfoodOrderLine.Init();
                PostedGudfoodOrderLine.TransferFields(GudfoodOrderLine);
                PostedGudfoodOrderLine."Posting Date" := PostingDate;
                PostedGudfoodOrderLine.Insert(true);
            until GudfoodOrderLine.Next() = 0;

        // Удаляем исходный заказ
        GudfoodOrderLine.DeleteAll();
        GudfoodOrderHeader.Delete();
    end;
}