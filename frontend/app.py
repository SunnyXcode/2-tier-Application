from flask import Flask, render_template, request
import requests

app = Flask(__name__)

# Use actual backend private IP at runtime (injected via frontend.sh or Terraform)
BACKEND_URL = "http://<BACKEND_PRIVATE_IP>:5000/submit"

@app.route('/', methods=['GET', 'POST'])
def form():
    if request.method == 'POST':
        name = request.form['name']
        email = request.form['email']

        try:
            response = requests.post(BACKEND_URL, json={'name': name, 'email': email})
            return f"✅ {response.json().get('message', 'Submitted!')}"
        except Exception as e:
            return f"❌ Error: {str(e)}"

    return '''
        <form method="POST">
            Name: <input type="text" name="name"><br>
            Email: <input type="text" name="email"><br>
            <input type="submit">
        </form>
    '''

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)

