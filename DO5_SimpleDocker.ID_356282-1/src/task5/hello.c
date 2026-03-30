#include <stdio.h> 
#include <fcgi_stdio.h>
#include <stdlib.h>


int main() {
    while (FCGI_Accept() >=0){
        printf("Content-type: text/html\r\n");
        printf("\r\n");
        printf("<html>\n");
        printf("<head><title>FastCGI Server</title></head>\n");
        printf("<body>");
        printf("<h1>Hello world!</h1>");
        printf("</body>");
        printf("<html>\n");
    }
}