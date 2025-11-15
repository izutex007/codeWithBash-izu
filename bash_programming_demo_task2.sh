#!/bin/bash
# Filename: bash_programming_demo_task1.sh
# ============================================
# HELPER FUNCTION
# ============================================
log() {
  echo -e "\n[LOG] $1"
}

# ============================================
# 1️⃣ SIMPLE ARRAYS
# ============================================
log "Creating a list of programming languages..."

languages=("REACTJS" "HTML" "CSS" "JQUERY")
languageSort=($(printf "%s\n" "${languages[@]}" | sort))

# Loop through the sorted array (index + value)
log "Looping through SORTED language array (index + value):"
for i in "${!languageSort[@]}"; do
  echo "[$i] ${languageSort[$i]}"
done


# Display index and value of the last element
lastIndex=$((${#languageSort[@]} - 1))
log "Looping through SORTED language array to display the index of the last value and the last value itself:"
echo "[$lastIndex] ${languageSort[$lastIndex]}"

# Read new language/tool from user
read -p "Enter a new language/tool for frontend development: " newLang
languages+=("$newLang")
log "Updated languages array:" 
for lang in "${languages[@]}"; do
echo "$lang"
done

echo -e "SETUP\nSUCCESSFULLY\nCOMPLETED!!"
