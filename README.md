<img width="712" height="1295" alt="image" src="https://github.com/user-attachments/assets/26306fce-f16b-40ea-b5e4-e80b66f9c197" />

<img width="668" height="1253" alt="image" src="https://github.com/user-attachments/assets/9c191077-6c3c-4ea4-b55a-3700a6a69c9a" />

<img width="709" height="1277" alt="image" src="https://github.com/user-attachments/assets/1e7ace69-e640-4cc4-8c9f-559a3d671b17" />

<img width="704" height="1253" alt="image" src="https://github.com/user-attachments/assets/02eb33ea-294d-4bc9-af70-7128a5e160f2" />

<img width="689" height="1245" alt="image" src="https://github.com/user-attachments/assets/71f499fa-52f9-4ae9-af35-e5161c1a8710" />


Файл БД SQLite хранится в песочнице приложения: на Android по пути /data/data/[package_name]/databases/app.db, на iOS в папке Documents/app.db. Для веб-реализации используется эмуляция хранения в памяти.
Таблица notes содержит поля: id (первичный ключ), title, body, created_at, updated_at (в Unix-миллисекундах) и is_favorite. Созданы индексы idx_notes_created_at для сортировки и idx_notes_favorite для фильтрации.
CRUD реализован через класс DBHelper: создание через insert(), чтение через query() с сортировкой по дате, обновление через update() по ID, удаление через delete(). Все операции используют преобразование модели Note в Map через toMap()/fromMap() для совместимости с SQLite.
Выводы и решения проблем:
Решение проблемы MissingPluginException для веб-режима
Реализация платформо-зависимой логики хранения данных
Важность отделения бизнес-логики от UI слоя
