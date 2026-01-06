from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "Welcome to the Internal Audit Dashboard - Version 1"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=1025)   # ya port=1001 agar tumhe wo chahiye
