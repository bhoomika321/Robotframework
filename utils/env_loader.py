# json loader
import json
def load_json(file_path="config.json"):
    with open(file_path, "r") as f:
        return json.load(f)
 
def get_json_value(file_path, key):
    data = load_json(file_path)
    return data.get(key)
 
#  env loader
import os
def load_env(file_path=".env"):
    """
    Load environment variables from a .env file
    """
    if not os.path.exists(file_path):
        raise FileNotFoundError(f"{file_path} not found")
 
    with open(file_path, "r") as f:
        for line in f:
            # Skip comments and empty lines
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            key, value = line.split("=", 1)
            os.environ[key.strip()] = value.strip()
 
def get_env_variable(key):
    """
    Fetch a variable from environment
    """
    return os.environ.get(key)
 