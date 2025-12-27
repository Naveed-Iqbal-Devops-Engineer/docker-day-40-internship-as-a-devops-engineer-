from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "Welcome to the Internal Audit Dashboard - Version 1"

if __name__ == '__main__':
<<<<<<< HEAD
    app.run(host='0.0.0.0', port=8000)
=======
<<<<<<< HEAD
    app.run(host='0.0.0.0', port=8000)
=======
    app.run(host='0.0.0.0', port=1001)
>>>>>>> e17586a (updating...)
>>>>>>> 3383d3e (updating......)
