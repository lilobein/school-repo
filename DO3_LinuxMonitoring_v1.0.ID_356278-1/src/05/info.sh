#!/bin/bash


info (){

path=$1

if [ -d $path ]; then 
    NUM_FOLD=$(find $path -type d| wc -l)
    echo "Total number of folders (including all nested ones) = $NUM_FOLD" 
    top_5_largest $path

    NUM_FILES=$(find $path -type f| wc -l)
    echo "Total number of files = $NUM_FILES" 

    number_of $path
    top_10_largest_files $path
    top_10_executable_files $path
else 
echo "The directory doesn't exist"
fi	

	
}

top_5_largest(){
    echo "1 - $(du -h $1 | sort -hr | head -6 | awk 'NR==2{print $2"/, " $1}')"
    echo "2 - $(du -h $1 | sort -hr | head -6 | awk 'NR==3{print $2"/, " $1}')"
    echo "3 - $(du -h $1 | sort -hr | head -6 | awk 'NR==4{print $2"/, " $1}')"
    echo "4 - $(du -h $1 | sort -hr | head -6 | awk 'NR==5{print $2"/, " $1}')"
    echo "5 - $(du -h $1 | sort -hr | head -6 | awk 'NR==6{print $2"/, " $1}')"

}

number_of(){
    echo "Number of:"
    echo "Configuration files (with the .conf extension) = $(find $1 -name "*.conf" | wc -l)"
    echo "Text files = $(find $1 -name "*.txt" | wc -l)"
    echo "Executable files = $(($(find $1 -name "*.exe" | wc -l) + $(find $1 -name "*.dll" | wc -l)))"
    echo "Log files (with the extension .log) = $(find $1 -name "*.log" | wc -l)" 
    echo "Archive files = $(($(find $1 -name "*.tar" | wc -l) + $(find $1 -name "*.gz" | wc -l) + $(find $1 -name "*.zip" | wc -l)))"
    echo "Symbolic links = $(find $1 -type f -links +0 | wc -l)"
}

top_10_largest_files(){
    echo "TOP 10 files of maximum size arranged in descending order (path, size and type): "
    top_10=$(find "$1" -type f -exec ls -s {} \; | sort -nr | head -10)
    file_p=$(echo "$top_10" | awk 'NR==1{print $2}')
    echo "1 - $(echo "$top_10" | awk 'NR==1{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==2{print $2}')
    echo "2 - $(echo "$top_10" | awk 'NR==2{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==3{print $2}')
    echo "3 - $(echo "$top_10" | awk 'NR==3{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==3{print $2}')
    echo "3 - $(echo "$top_10" | awk 'NR==3{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==4{print $2}')
    echo "4 - $(echo "$top_10" | awk 'NR==4{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==5{print $2}')
    echo "5 - $(echo "$top_10" | awk 'NR==5{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==6{print $2}')
    echo "6 - $(echo "$top_10" | awk 'NR==6{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==7{print $2}')
    echo "7 - $(echo "$top_10" | awk 'NR==7{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==8{print $2}')
    echo "8 - $(echo "$top_10" | awk 'NR==8{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==9{print $2}')
    echo "9 - $(echo "$top_10" | awk 'NR==9{print $2 ", " $1 "K"}'), ${file_p##*.}"
    file_p=$(echo "$top_10" | awk 'NR==10{print $2}')
    echo "10 - $(echo "$top_10" | awk 'NR==10{print $2 ", " $1 "K"}'), ${file_p##*.}"
}

top_10_executable_files(){
    echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
    top_10=$(find "$1" -type f -executable -exec ls -s {} \; | sort -nr | head -10)
    file_p=$(echo "$top_10" | awk 'NR==1{print $2}')
    echo "1 - $(echo "$top_10" | awk 'NR==1{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
    file_p=$(echo "$top_10" | awk 'NR==2{print $2}')
    echo "2 - $(echo "$top_10" | awk 'NR==2{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
    file_p=$(echo "$top_10" | awk 'NR==3{print $2}')
    echo "3 - $(echo "$top_10" | awk 'NR==3{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
    file_p=$(echo "$top_10" | awk 'NR==4{print $2}')
    echo "4 - $(echo "$top_10" | awk 'NR==4{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)" 
    file_p=$(echo "$top_10" | awk 'NR==5{print $2}')
    echo "5 - $(echo "$top_10" | awk 'NR==5{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
    file_p=$(echo "$top_10" | awk 'NR==6{print $2}')
    echo "6 - $(echo "$top_10" | awk 'NR==6{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)" 
    file_p=$(echo "$top_10" | awk 'NR==7{print $2}')
    echo "7 - $(echo "$top_10" | awk 'NR==7{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)" 
    file_p=$(echo "$top_10" | awk 'NR==8{print $2}')
    echo "8 - $(echo "$top_10" | awk 'NR==8{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
    file_p=$(echo "$top_10" | awk 'NR==9{print $2}')
    echo "9 - $(echo "$top_10" | awk 'NR==9{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
    file_p=$(echo "$top_10" | awk 'NR==10{print $2}')
    echo "10 - $(echo "$top_10" | awk 'NR==10{print $2 ", " $1 "K"}'), $(md5sum "$file_p" 2>/dev/null | cut -d' ' -f1)"
}

