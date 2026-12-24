from flask_cors import CORS
from dotenv import load_dotenv
load_dotenv()

from flask import Flask, request, jsonify
import mysql.connector
import os

app = Flask(__name__)
CORS(app)

def get_db_connection():
    return mysql.connector.connect(
        host=os.environ["DB_HOST"],
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        database=os.environ["DB_NAME"]
    )

@app.route("/api/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy"})

@app.route("/api/employees", methods=["GET"])
def get_employees():
    db = get_db_connection()
    cursor = db.cursor(dictionary=True)

    cursor.execute(
        "SELECT id, name, department FROM employees"
    )

    result = cursor.fetchall()

    cursor.close()
    db.close()

    return jsonify(result)

@app.route("/api/employees", methods=["POST"])
def add_employee():
    data = request.get_json()

    name = data.get("name")
    department = data.get("department")

    if not name or not department:
        return jsonify({"error": "Required fields missing"}), 400

    db = get_db_connection()
    cursor = db.cursor()

    cursor.execute(
        "INSERT INTO employees (name, department) VALUES (%s, %s)",
        (name, department)
    )

    db.commit()

    cursor.close()
    db.close()

    return jsonify({"message": "Employee added successfully"}), 201
@app.route("/api/employees/<int:employee_id>", methods=["DELETE"])
def delete_employee(employee_id):
    db = get_db_connection()
    cursor = db.cursor()

    cursor.execute(
        "DELETE FROM employees WHERE id = %s",
        (employee_id,)
    )

    db.commit()
    deleted = cursor.rowcount

    cursor.close()
    db.close()

    if deleted == 0:
        return jsonify({"error": "Employee not found"}), 404

    return jsonify({"message": "Employee deleted successfully"})

@app.route("/api/employees/<int:employee_id>", methods=["PUT"])
def update_employee(employee_id):
    data = request.get_json()

    name = data.get("name")
    department = data.get("department")

    if not name or not department:
        return jsonify({"error": "Required fields missing"}), 400

    db = get_db_connection()
    cursor = db.cursor()

    cursor.execute(
        "UPDATE employees SET name = %s, department = %s WHERE id = %s",
        (name, department, employee_id)
    )

    db.commit()
    updated = cursor.rowcount

    cursor.close()
    db.close()

    if updated == 0:
        return jsonify({"error": "Employee not found or no changes made"}), 404

    return jsonify({"message": "Employee updated successfully"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
