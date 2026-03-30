#!/bin/bash

logs_gen(){
    path=$2
    date_i_need=$(date +"%d/%b/%Y:" -d "$1 day ago")
    time_zone=$(date +"%z")
    count=$((RANDOM % 901 + 100))
    echo "За день сгенерировано $count записей."
    for ((i=1; i <= count; i++))
    do
        all_sec=$(( 86399 * i / count ))
        h=$(( all_sec / 3600 ))
        m=$(( (all_sec % 3600) / 60 ))
        s=$(( all_sec % 60 ))
        time_formatted=$(printf "%02d:%02d:%02d" $h $m $s)
        ip=$(ip_gen)
        method=$(methods_gen)
        status=$(http_code_gen)
        size=$((RANDOM % 5000 + 100))
        url=$(url_gen)
        agent=$(agents_gen)
        full_url="http://$url"
        if [ $i -eq $count ]; then 
            echo -n "$ip - - [$date_i_need$time_formatted $time_zone] \"$method $url HTTP/1.1\" $status $size \"$full_url\" \"$agent\"" >> $path
        else
            echo "$ip - - [$date_i_need$time_formatted $time_zone] \"$method /api/endpoint HTTP/1.1\" $status $size \"$url\" \"$agent\"" >> $path
        fi
    done
}

ip_gen(){
    echo "$((RANDOM % 255 + 1)).$((RANDOM % 255 + 1)).$((RANDOM % 255 + 1)).$((RANDOM % 255 + 1))"
}

http_code_gen(){
    declare -a codes=(200 201 307 400 401 403 404 500 501 502 503 505)
    index=$((RANDOM % 12))
    echo "${codes[$index]}"

#200 обозначает успешный запрос (OK)
#201 обозначает создание ресурса (Created)
#307 обозначает временное перенаправление (Temporary Redirect)
#400 обозначает неверный запрос (Bad Request)
#401 обозначает ошибку авторизации (Unauthorized)
#403 обозначает доступ запрещен (Forbidden)
#404 обозначает ресурс не найден (Not Found)
#500 обозначает внутренняя ошибка сервера (Internal Server Error)
#501 обозначает не реализовано (Not Implemented)
#502 обозначает ошибка шлюза (Bad Gateway)
#503 обозначает сервис недоступен (Service Unavailable)
#505 обозначает версия HTTP не поддерживается (HTTP Version Not Supported)

}



methods_gen(){
    declare -a meth=(GET POST PUT PATCH DELETE)
    index=$((RANDOM % 5))
    echo "${meth[$index]}" 
}

url_gen(){
    declare -a domains=("example.com" "testik.org" "sampleexample.net" "demo.com" "api.io" "web.dev" "service.com" "appppa.net" "databata.org" "cl.io")
    declare -a subcategories=("start" "login" "logout" "profile" "settings" "dashboard" "api/v1/users" "api/v1/data" "images/upload" "admin" "products" "services" "blog" "news")
    echo "${domains[$((RANDOM % 10))]}/${subcategories[$((RANDOM % 14))]}"
}

agents_gen(){
    declare -a agents=(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36"
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.1 Safari/605.1.15"
        "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.107 Safari/537.36"
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:90.0) Gecko/20100101 Firefox/90.0"
        "Opera/9.80 (Windows NT 6.1; WOW64) Presto/2.12.388 Version/12.18"
        "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1"
        "Mozilla/5.0 (Android 11; Mobile; rv:68.0) Gecko/68.0 Firefox/86.0"
        "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)"
    )
    echo "${agents[$((RANDOM % 8))]}"
}