name_gener(){
    local letters=$1
    local actual_date=$(date +"%d%m%y")
    local name="$letters"
    local target_length=$((RANDOM % 7 + 4))
    while [ ${#name} -lt $target_length ]; do
        local random_index=$((RANDOM % ${#letters}))
    	local random_char="${letters:$random_index:1}"
        local name="${name}${random_char}"
    done
    local final_name="${name}_${actual_date}"
    echo "$final_name"
}

file_name_gener(){
    local name_ext=$1
    local actual_date=$(date +"%d%m%y")
    local name_part="${name_ext%.*}"
    local ext_part="${name_ext#*.}"
    local target_length=$((RANDOM % 7 + 4))
    local name="$name_part"
    while [ ${#name} -lt $target_length ]; do
        name="${name}${name_part: -1}"
    done
    local extension="$ext_part"
    while [ ${#extension} -lt 3 ]; do
        extension="${extension}${ext_part: -1}"
    done
    echo "${name}_${actual_date}.${extension}"
}