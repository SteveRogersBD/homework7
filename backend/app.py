import os
import mysql.connector
from flask import Flask, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

# Keep the MySQL password in the local MYSQL_PASSWORD environment variable.
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password=os.getenv("MYSQL_PASSWORD", "YOUR_PASSWORD"),
    database="campus_events_db",
)
print("Connected to MySQL!")
