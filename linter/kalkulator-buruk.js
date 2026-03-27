// File dengan banyak pelanggaran linter

var pesanTidakTerpakai = "Halo Dunia!" // Error: no-var, quotes, semi, no-unused-vars

function tambah(a, b) {
  var hasil = a + b // Error: no-var, semi
  
  // Error: eqeqeq (seharusnya ===)
  if (a == b) {
    console.log("Angka sama") // Error: quotes, semi
  }
  
  return hasil // Error: semi
}

function kurang(a, b) {
    let selisih = a - b; // Error: prefer-const (karena selisih tidak pernah diubah)
    return selisih;
}

module.exports = { tambah, kurang } // Error: semi
