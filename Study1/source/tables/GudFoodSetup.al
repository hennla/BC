table 50130 "Gudfood Setup"
{
    DataClassification = CustomerContent;
    Caption = 'Gudfood Setup';

    fields
    {
        field(10; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = CustomerContent;
        }
        field(20; "Last Item No."; Integer)
        {
            Caption = 'Last Item No.';
            DataClassification = CustomerContent;
        }
        field(30; "Last Order No."; Integer)
        {
            Caption = 'Last Order No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }

    procedure InitSetup()
    begin
        if not Get() then begin
            Init();
            "Primary Key" := 'GUD';
            "Last Item No." := 0;
            "Last Order No." := 0;
            Insert(false); // Важно: без параметра true!
        end;
    end;

    procedure GetNextItemNo(): Code[20]
    var
        Item: Record "Gudfood Item";
        NewNo: Code[20];
        Attempts: Integer;
    begin
        //InitSetup(); // Гарантируем существование записи

        repeat
            Attempts += 1;
            if Attempts > 100 then
                Error('Item number generation failed after 100 attempts');

            // Блокируем и находим текущую запись
            LockTable();
            if not Get('GUD') then
                Error('Setup record not found');

            // Генерируем новый номер
            "Last Item No." += 1;
            NewNo := 'GF' + PadStr(Format("Last Item No."), 4, '0');

            // Проверяем уникальность
            if not Item.Get(NewNo) then begin
                Modify(false); // Важно: без параметра true!
                exit(NewNo);
            end;
        until false;
    end;

    procedure GetNextOrderNo(): Code[20]
    var
        Order: Record "Gudfood Order Header";
        NewNo: Code[20];
        Attempts: Integer;
    begin
        //InitSetup(); // Гарантируем существование записи

        repeat
            Attempts += 1;
            if Attempts > 100 then
                Error('Order number generation failed after 100 attempts');

            // Блокируем и находим текущую запись
            LockTable();
            if not Get('GUD') then
                Error('Setup record not found');

            // Генерируем новый номер
            "Last Order No." += 1;
            NewNo := 'ORD' + PadStr(Format("Last Order No."), 4, '0');

            // Проверяем уникальность
            if not Order.Get(NewNo) then begin
                Modify(false); // Важно: без параметра true!
                exit(NewNo);
            end;
        until false;
    end;
}