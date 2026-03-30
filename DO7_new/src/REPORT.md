## Part 1
- Начинаем с создания Dockerfile для каждого сервиса. Так как сервисы database и rabbitmq можно инициализировать непосредственно в docker-compose, dockerfile для того и другого созданы не будут.
- Первый dockerfile создан для session service, для проверки различных способов написания dockerfile использованы 3 способа (каждый dockerfile лежит в дериктории /src/test_docker/). </br>
![docker images](images/1.png) </br>

- Версия 2 и 3 отличаются только тем, что в 3 версии dockerfile зависимости скачиваются в отдельном слое. Для дальнейшего выполнения проекта будет использована 3 версия dockerfile для всех последующих сервисов.</br>
![dockerfile](images/2.png)</br>

- В каждый сервис добавляем Dockerfile и пишем docker-compose.yml. Для сервсисов session service и gateway service проброшены порты 8081 и 8087 соответственно. </br>
![пример доступа к сервису session service c хоста](images/3.png)
</br>

- Запускаем итоговый веб-сервер </br>
![запуск сервера с помощью docker-compose.yml](images/4.png)

</br>

- С помощью Postman запускаем тесты (результат успешный) </br>
![запуск тестов](images/5.png)
![запуск тестов](images/6.png)

</br>

## Part 2
- Инициализируем Vagrant - получим Vagrantfile. Дописываем его так, чтобы при его вызове создавалась виртуальная машина, а не ней разворачивались контейнеры (src/Vagranfile_part2.old). </br>
![пишем vagrantfile](images/7.png)
</br>

- Образ вм - ubuntu 22.04, порты пробрасываются соответственно part 1. Запускаем вм: </br>
![пуск](images/8.png)
</br>

- Ошибок не возникает, provision'ы не запущены, так как это само собой подразумевается. Запускаем start-compose и проверяем запуск контейнеров через ssh: </br>
![проверим работу](images/9.png)
</br>

- Так как порты проброщены в хостовую ос, можем повторно запустить тесты и проверить работоспособность контейнеров на вм, созданной с помощью vagrant. 
</br> ![тесты](images/10.png) 
</br>

- Удаляем вм с помощью vagrant destroy

## Part 3

- Пишем новый Vagrantfile для 3 вм: manager01, worker01, worker02. Там же инициализируем docker swarm и добавляет worker'ов к узлу менеджеров.</br>
![node ls](images/11.png) </br>

- Добавляем образы на docker hub c помощью небольших изменений docker-compose.yml </br>
![docker hub](images/12.png) </br>

- Поднимаем машины с помощью docker swarm </br>
![deploy](images/13.png)
![docker swarm ps](images/14.png) </br>

- Создаем nginx контейнер, с помощью монтируемого конфигурационного файла проксируем запросы с 80 порта на api/v1/gateway и api/v1. Порты 8081 и 8087 закрываем </br>
![nginx](images/15.png) </br>

- Делаем тесты (для их успешного проведения потребовался проброс портов (ssh тоннель)) </br>
![testiki](images/16.png)

</br>

- Смотрим, по каким нодам распределились сервисы </br>
![nod](images/17.png)
</br>

- Запустим отдельным стеком Portainer и посмотрим распределение </br>
![portainer](images/19.png)
![portainer](images/18.png)

</br>