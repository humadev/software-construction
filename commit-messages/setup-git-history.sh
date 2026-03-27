#!/bin/bash

# Pastikan berada di direktori yang benar
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"

echo "=== Setup Git Repo: BURUK ==="
cd "$DIR/buruk"

# Hapus git lama jika ada
rm -rf .git

# Inisialisasi Git
git init
git branch -M main

# Menyiapkan identitas git secara spesifik untuk repo ini agar author konsisten
git config user.name "Pengembang"
git config user.email "dev@example.com"

# Commit 1
echo "// File ini hanya ilustrasi untuk menunjukkan file yang sedang dikerjakan" > kalkulator.js
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-20 13:20:00 +0700" git commit -m "tambah file" --date="2023-10-20 13:20:00 +0700"

# Commit 2
cat << 'EOF' >> kalkulator.js
function tambah(a, b) {
  return a + b;
}
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-20 16:00:00 +0700" git commit -m "asdasdasd" --date="2023-10-20 16:00:00 +0700"

# Commit 3
cat << 'EOF' >> kalkulator.js

function kurang(a, b) {
  return a - b;
}
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-23 09:45:00 +0700" git commit -m "wip" --date="2023-10-23 09:45:00 +0700"

# Commit 4
cat << 'EOF' >> kalkulator.js

function kali(a, b) {
  return a + b; 
}

module.exports = { tambah, kurang, kali };
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-23 11:15:00 +0700" git commit -m "update kalkulator.js lagi" --date="2023-10-23 11:15:00 +0700"

# Commit 5 (Final)
cat << 'EOF' > kalkulator.js
// File ini hanya ilustrasi untuk menunjukkan file yang sedang dikerjakan
function tambah(a, b) {
  return a + b;
}

function kurang(a, b) {
  return a - b;
}

// fix bug
function kali(a, b) {
  return a * b; // sebelumnya a + b
}

module.exports = { tambah, kurang, kali };
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-23 14:30:00 +0700" git commit -m "fix bug" --date="2023-10-23 14:30:00 +0700"

# Tambahkan README agar repo tersimpan dengan baik
git add README.md
GIT_COMMITTER_DATE="2023-10-24 10:00:00 +0700" git commit -m "Update README" --date="2023-10-24 10:00:00 +0700"


echo "=== Setup Git Repo: RAPI ==="
cd "$DIR/rapi"

# Hapus git lama jika ada
rm -rf .git

# Inisialisasi Git
git init
git branch -M main

# Menyiapkan identitas git secara spesifik
git config user.name "Pengembang"
git config user.email "dev@example.com"

# Commit 1
cat << 'EOF' > package.json
{
  "name": "math-utils",
  "version": "1.0.0",
  "description": "Kalkulasi Matematika Dasar",
  "main": "kalkulator.js"
}
EOF
git add package.json
GIT_COMMITTER_DATE="2023-10-20 13:00:00 +0700" git commit -m "chore: initialize node.js project and setup linting" --date="2023-10-20 13:00:00 +0700"

# Commit 2
cat << 'EOF' > kalkulator.js
/**
 * Modul Kalkulator (Kalkulasi Matematika Dasar)
 */

const tambah = (a, b) => a + b;

const kurang = (a, b) => a - b;

module.exports = {
    tambah,
    kurang
};
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-20 14:00:00 +0700" git commit -m "feat(math): create basic addition and subtraction functions" --date="2023-10-20 14:00:00 +0700"

# Commit 3
cat << 'EOF' > kalkulator.js
/**
 * Modul Kalkulator (Kalkulasi Matematika Dasar)
 */

const tambah = (a, b) => a + b;

const kurang = (a, b) => a - b;

const kali = (a, b) => a * b;

const bagi = (a, b) => a / b;

module.exports = {
    tambah,
    kurang,
    kali,
    bagi
};
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-20 17:15:00 +0700" git commit -m "feat(math): add multiplication and division utilities

Adds \`kali\` and \`bagi\` functions to fulfill the basic requirements 
of the calculator module." --date="2023-10-20 17:15:00 +0700"

# Commit 4
cat << 'EOF' > kalkulator.test.js
const { kurang, kali } = require('./kalkulator');

test('kurang 5 - 2 = 3', () => {
    expect(kurang(5, 2)).toBe(3);
});

test('kali 3 * 4 = 12', () => {
    expect(kali(3, 4)).toBe(12);
});
EOF
git add kalkulator.test.js
GIT_COMMITTER_DATE="2023-10-23 10:30:00 +0700" git commit -m "test(math): add unit tests for subtraction and multiplication" --date="2023-10-23 10:30:00 +0700"

# Commit 5
cat << 'EOF' > kalkulator.js
/**
 * Modul Kalkulator (Kalkulasi Matematika Dasar)
 */

const tambah = (a, b) => a + b;

const kurang = (a, b) => a - b;

const kali = (a, b) => a * b;

const bagi = (a, b) => {
    // Memperbaiki bug division by zero (Fixes #123)
    if (b === 0) {
        throw new Error("Tidak dapat membagi dengan nol");
    }
    return a / b;
};

module.exports = {
    tambah,
    kurang,
    kali,
    bagi
};
EOF
git add kalkulator.js
GIT_COMMITTER_DATE="2023-10-23 15:00:00 +0700" git commit -m "fix(math): resolve division by zero error throwing wrong exception

Previously, dividing by zero returned Infinity. Now it explicitly throws
an Error to enforce strict math operations within the calculation service.

Fixes #123" --date="2023-10-23 15:00:00 +0700"

# Tambahkan README agar repo tersimpan dengan baik
git add README.md
GIT_COMMITTER_DATE="2023-10-24 10:00:00 +0700" git commit -m "docs: add README" --date="2023-10-24 10:00:00 +0700"

echo ""
echo "==== SELESAI ===="
echo "Kamu sekarang bisa masuk ke folder buruk/ atau rapi/ dan menjalankan perintah 'git log'."
