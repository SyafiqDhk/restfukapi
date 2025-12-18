from flask import Flask, jsonify, request

app = Flask(__name__)

# Data dummy (sebagai database sementara)
mahasiswa = [
    {"id": 1, "nama": "Andi", "jurusan": "Informatika"},
    {"id": 2, "nama": "Budi", "jurusan": "Sistem Informasi"}
]

# =====================
# READ (GET)
# =====================
@app.route('/mahasiswa', methods=['GET'])
def get_mahasiswa():
    return jsonify(mahasiswa)

@app.route('/mahasiswa/<int:id>', methods=['GET'])
def get_mahasiswa_by_id(id):
    for mhs in mahasiswa:
        if mhs["id"] == id:
            return jsonify(mhs)
    return jsonify({"message": "Data tidak ditemukan"}), 404

# =====================
# CREATE (POST)
# =====================
@app.route('/mahasiswa', methods=['POST'])
def tambah_mahasiswa():
    data = request.json
    mahasiswa_baru = {
        "id": len(mahasiswa) + 1,
        "nama": data["nama"],
        "jurusan": data["jurusan"]
    }
    mahasiswa.append(mahasiswa_baru)
    return jsonify(mahasiswa_baru), 201

# =====================
# UPDATE (PUT)
# =====================
@app.route('/mahasiswa/<int:id>', methods=['PUT'])
def update_mahasiswa(id):
    data = request.json
    for mhs in mahasiswa:
        if mhs["id"] == id:
            mhs["nama"] = data["nama"]
            mhs["jurusan"] = data["jurusan"]
            return jsonify(mhs)
    return jsonify({"message": "Data tidak ditemukan"}), 404

# =====================
# DELETE (DELETE)
# =====================
@app.route('/mahasiswa/<int:id>', methods=['DELETE'])
def hapus_mahasiswa(id):
    for mhs in mahasiswa:
        if mhs["id"] == id:
            mahasiswa.remove(mhs)
            return jsonify({"message": "Data berhasil dihapus"})
    return jsonify({"message": "Data tidak ditemukan"}), 404

# =====================
# RUN SERVER
# =====================
if __name__ == '__main__':
    app.run(
        host="0.0.0.0",
        port=5000,
        debug=True
        )
