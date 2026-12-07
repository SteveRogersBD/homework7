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


@app.route("/api/events", methods=["GET"])
def get_events():
    cursor = db.cursor(dictionary=True)
    cursor.execute(
        """
        SELECT
            e.event_id AS event_id,
            e.event_name AS event_name,
            DATE_FORMAT(e.event_date, '%Y-%m-%d') AS event_date,
            c.name AS category_name
        FROM events AS e
        JOIN categories AS c
            ON e.category_id = c.category_id
        ORDER BY e.event_date, e.event_id
        """
    )
    events = cursor.fetchall()
    cursor.close()
    return jsonify(events)


if __name__ == "__main__":
    app.run(debug=True)
