name_gener() {
    local letters=$1
    local actual_date=$(date +"%d%m%y")
    local base_name=""
    base_name="$letters"
    local target_length=$((RANDOM % 10 + 5))
    while [ ${#base_name} -lt $target_length ]; do
        local random_index=$((RANDOM % ${#letters}))
        local random_char="${letters:$random_index:1}"
        base_name="${base_name}${random_char}"
    done
    
    echo "${base_name}_${actual_date}"
}

file_name_gener() {
    local name_ext=$1
    local actual_date=$(date +"%d%m%y")
    local name_part="${name_ext%.*}"
    local ext_part="${name_ext#*.}"
    local base_name="$name_part"
    local target_name_length=$((RANDOM % 10 + 5))
    while [ ${#base_name} -lt $target_name_length ]; do
        local random_index=$((RANDOM % ${#name_part}))
        local random_char="${name_part:$random_index:1}"
        base_name="${base_name}${random_char}"
    done
    
    local extension="$ext_part"
    local target_ext_length=3
    while [ ${#extension} -lt $target_ext_length ] && [ ${#extension} -lt 7 ]; do
        local random_index=$((RANDOM % ${#ext_part}))
        local random_char="${ext_part:$random_index:1}"
        extension="${extension}${random_char}"
    done
    extension="${extension:0:3}"
    
    echo "${base_name}_${actual_date}.${extension}"
}