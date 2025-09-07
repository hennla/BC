xmlport 50100 "Gudfood Items Import"
{
    Direction = Import;
    Format = VariableText;
    FieldSeparator = ',';
    TextEncoding = UTF8;

    schema
    {
        textelement(Root)
        {
            tableelement(GudfoodItem; "Gudfood Item")
            {
                XmlName = 'GudfoodItem';
                fieldelement(No; GudfoodItem."No.")
                {
                    // Поле будет заполнено автоматически при вставке
                    MinOccurs = Zero;
                }
                fieldelement(Description; GudfoodItem.Description) { }
                fieldelement(UnitPrice; GudfoodItem."Unit Price") { }
                fieldelement(Type; GudfoodItem.Type) { }
                fieldelement(ShelfLife; GudfoodItem."Shelf Life") { }

                trigger OnBeforeInsertRecord()
                var
                    GudfoodSetup: Record "Gudfood Setup";
                begin
                    // Генерируем новый номер, если он не указан в файле
                    if GudfoodItem."No." = '' then
                        GudfoodItem."No." := GudfoodSetup.GetNextItemNo();

                    // Проверяем, не существует ли уже товар с таким номером
                    if GudfoodItem.Get(GudfoodItem."No.") then
                        currXMLport.Skip();
                end;

                trigger OnAfterInsertRecord()
                begin
                    // Дополнительная обработка после вставки
                    GudfoodItem.Modify();
                end;
            }
        }
    }

    trigger OnPreXmlPort()
    begin
        // Инициализация, если требуется
    end;
}