## Part 1
1. Берем официальный nginx образ
</br>![pull](images/image1.png)</br>
2. Проверяем образы Docker
</br>![images](images/image2.png)</br>
3. Запускаем образ
</br>![docker run](images/image3.png)</br>
4. Проверяем контейнер
</br>![docker ps](images/image4.png)</br>
5. Найдем информацию из вывода inpect </br>
Вывод команды обширен.
</br>![Inspect](images/image5.png)</br>
- IPAddress: 172.17.0.2
- Size: 81.9kB (virtual 165MB)
- Ports: 80/tcp: null</br>
6. Остановим контейнер
</br> ![Stop](images/image6.png)</br>
7. Проверим отсутствие запущенного контейнера
</br>![Ps](images/image7.png)</br>
8. Пробросим порты
</br>![Docker -p](images/image8.png)</br>
9. Откроем с помощью браузера страницу на хосте
</br>![LocalHost](images/image9.png)</br>
10. Перезагружаем
</br>![docker restart](images/image10.png)</br>
11. Проверяем запуск через логи
</br>![Logs](images/image11.png)</br>

## Part 2
1. Открываем конфигурационный файл
</br>![Exec](images/image12.png)</br>
2. Создаем собственныйю
3. Копируем его в докер
</br>![docker cp](images/image13.png)</br>
4. Перезагружаем 
</br>![Reload](images/image14.png)</br>
5. Открываем status
</br>![localhost](images/image15.png)</br>
6. Экспортируем контейнер в архив
</br>![docker export](images/image16.png)</br>
7. Останавливаем и пробуем удалить образ
</br>![rmi](images/image17.png)</br>
8. Удаляем остановленный контейнер
</br>![rm](images/image18.png)</br>
9. Импортируем контейнер из созданного ранее архива
</br>![import](images/image19.png)</br>
10. Запускаем импортированный контейнер
</br>![start](images/image20.png)</br>
11. Проверяем доступность статуса
</br>![localhost](images/image21.png)</br>

## Part 3
1. Напишем "мини-сервер" на C и FastCGI
<br>![fast](images/image22.png)<br>
2. Запустим его на порту 8080
</br>![spawn-fcgi](images/image23.png)</br>
3. Напишем nginx.conf который будет проксировать все запросы с порта 81 на localhost:8080
</br>![Nginx](images/image24.png)</br>
4. Запустим nginx с нашей конфигурацией
</br>![nginx -c](images/image25.png)</br>
5. Проверим работоспособность
<br>![localhost:81](images/image26.png)<br>


## Part 4
1. Создаем Dockerfile
</br>![dockerfile](images/image27.png)</br>
2. Собираем Dockerfile
</br>![build](images/image28.png)</br>
3. Проверяем образы
</br>![images](images/image29.png)</br>
4. Запускаем контейнер
</br>![run](images/image30.png)</br>
5. Проверяем доступность
</br>![localhost](images/image31.png)</br>
6. Проверяем status
</br>![status](images/image32.png)</br>

## Part 5
1. Cканируем образ через dockle
</br>![dockle](images/image34.png)</br>
2. Исправляем и проверяем отсутствие ошибок и предупреждений
</br>![dockle](images/image33.png)</br>

## Part 6
1. Пишем docker-compose
</br>![docker-compose](images/image34.png)</br>
2. Запускаем
</br>![alt text](images/image35.png)</br>
3. Проверяем
</br>![localhost](images/image36.png)</br>