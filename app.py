from flask import Flask, render_template, request, Response
import subprocess
import os
from flask_talisman import Talisman  # ✅ Security

app = Flask(__name__)

# Apply Flask-Talisman for security headers
talisman = Talisman(app, content_security_policy=None)

TERRAFORM_DIR = "terraform"
print("Terraform dir:", TERRAFORM_DIR, os.path.exists(TERRAFORM_DIR))

current_process = None

def terraform_stream(command, env):
    global current_process

    if current_process and current_process.poll() is None:
        current_process.terminate()
        yield "⚠️ Previous Terraform run terminated to start a new action...\n"

    # Terraform init
    init_proc = subprocess.Popen(
        ["terraform", "init", "-input=false"],
        cwd=TERRAFORM_DIR,
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True
    )
    for line in init_proc.stdout:
        yield line
    init_proc.wait()

    # Terraform apply/destroy
    current_process = subprocess.Popen(
        command,
        cwd=TERRAFORM_DIR,
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        bufsize=1
    )
    for line in current_process.stdout:
        # Mask secrets if any line prints keys
        if "AWS_SECRET_ACCESS_KEY" in line:
            line = line.replace(env.get("AWS_SECRET_ACCESS_KEY", ""), "****")
        yield line
    current_process.wait()
    yield f"\n✅ Terraform finished!\n"
    current_process = None

@app.route("/stream", methods=["POST"])
def stream():
    data = request.form
    env = os.environ.copy()
    env["AWS_ACCESS_KEY_ID"] = data.get("aws_access_key")
    env["AWS_SECRET_ACCESS_KEY"] = data.get("aws_secret_key")
    env["AWS_DEFAULT_REGION"] = data.get("aws_region")

    project_name = data.get("project_name")
    az1 = data.get("az1")
    az2 = data.get("az2")
    action = data.get("action", "apply").lower()

    if action not in ["apply", "destroy"]:
        action = "apply"

    tf_vars = [
        "-var", f"project_name={project_name}",
        "-var", "ami_id=ami-0006460c3ae9e3f07",
        "-var", "instance_type=t2.micro",
        "-var", "db_username=postgres",
        "-var", "db_password=postgres",
        "-var", f"az1={az1}",
        "-var", f"az2={az2}"
    ]
    bucket_name = data.get("bucket_name")
    if bucket_name:
        tf_vars += ["-var", f"bucket_name={bucket_name}"]

    cmd = ["terraform", action, "-auto-approve"] + tf_vars
    print(f"Running Terraform command: {' '.join(cmd)}")

    return Response(terraform_stream(cmd, env), mimetype="text/plain")

@app.route("/", methods=["GET"])
def index():
    return render_template("index.html")

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
