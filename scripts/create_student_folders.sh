#!/bin/bash

# Kriteria e: Mengendali ralat jika fail input tiada (Handle errors gracefully)
BASE_DIR="$HOME/linux_assignment"
LIST_FILE="$BASE_DIR/student_list.txt"
SUBMISSION_DIR="$BASE_DIR/student_submissions"
LOG_FILE="$BASE_DIR/logs/folder_creation.log" # Kriteria d: Lokasi log spesifik

mkdir -p "$SUBMISSION_DIR"
mkdir -p "$BASE_DIR/logs"

if [ ! -f "$LIST_FILE" ]; then
    echo "========================================="
    echo "ERROR: Input file '$LIST_FILE' is missing!"
    echo "Please ensure the file exists before running."
    echo "========================================="
    exit 1
fi

# Variabel pembilang untuk Kriteria c
total_students=0
groups_created=()

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting student submission folder generation..." >> "$LOG_FILE"

# Membaca fail list dan melangkau baris header pertama
tail -n +2 "$LIST_FILE" | while IFS=',' read -r no matric name class group
do
    # Kriteria a: Abaikan baris kosong atau rosak (Skip empty/malformed lines)
    if [ -z "$matric" ] || [ -z "$group" ] || [ -z "$name" ]; then
        continue
    fi

    # Membersihkan sebarang whitespace/jarak sebelum dan selepas nama kumpulan
    group=$(echo "$group" | xargs)
    
    # Kriteria b: Tukar jarak kepada underscore (contoh: "Group 1" -> "Group_1")
    # Memandangkan data kita hanya mengandungi nombor kumpulan, kita bentukkan format "Group_X"
    if [[ "$group" =~ ^[0-9]+$ ]]; then
        GROUP_FOLDER="Group_${group}"
    else
        GROUP_FOLDER=$(echo "$group" | tr ' ' '_')
    fi

    TARGET_DIR="$SUBMISSION_DIR/$GROUP_FOLDER/$matric"
    
    # Bina folder jika belum wujud
    if [ ! -d "$TARGET_DIR" ]; then
        mkdir -p "$TARGET_DIR"
        # Kriteria d: Rekod aktiviti beserta timestamp ke dalam log file
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] Created folder: $TARGET_DIR" >> "$LOG_FILE"
    fi

    # Simpan maklumat pelajar ke dalam fail info teks
    echo "Student name: $name" > "$TARGET_DIR/student_info.txt"
    echo "Matric number: $matric" >> "$TARGET_DIR/student_info.txt"
    echo "Class: $class" >> "$TARGET_DIR/student_info.txt"
    echo "Group: $GROUP_FOLDER" >> "$TARGET_DIR/student_info.txt"

    # Naikkan jumlah pengiraan pelajar
    ((total_students++))

    # Simpan nama kumpulan ke dalam senarai secara unik untuk dikira nanti
    if [[ ! " ${groups_created[@]} " =~ " ${GROUP_FOLDER} " ]]; then
        groups_created+=("$GROUP_FOLDER")
    fi

    # Eksport pembolehubah supaya boleh dibaca di luar loop (subshell fix)
    echo "$total_students" > /tmp/total_stud.tmp
    echo "${groups_created[@]}" >> /tmp/groups_list.tmp

done

# Ambil semula data pengiraan daripada fail sementara
total_students=$(cat /tmp/total_stud.tmp 2>/dev/null || echo 0)
unique_groups=($(cat /tmp/groups_list.tmp 2>/dev/null | tr ' ' '\n' | sort -u))
total_groups=${#unique_groups[@]}

# Kriteria c: Paparkan summary / rumusan di akhir proses
echo "========================================="
echo "       FOLDER CREATION SUMMARY           "
echo "========================================="
echo "i.   Total students processed : $total_students"
echo "ii.  Number of groups created : $total_groups"
echo "iii. List of all groups created:"
for g in "${unique_groups[@]}"; do
    echo "     - $g"
done
echo "========================================="
echo "Log file successfully updated at: $LOG_FILE"
echo "========================================="

# Buang fail pengiraan sementara
rm -f /tmp/total_stud.tmp /tmp/groups_list.tmp
