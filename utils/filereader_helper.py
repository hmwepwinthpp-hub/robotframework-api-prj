import json
import csv
import os
from robot.api.deco import keyword

class filereader_helper:

    def __init__(self):
        """Automatically use testdata folder relative to this file"""
        current_dir = os.path.dirname(os.path.abspath(__file__))
        self.base_path = os.path.join(current_dir, "..", "test_data")
    def _get_full_path(self, file_name):
        return os.path.join(self.base_path, file_name)
    
    @keyword("Read Json File")
    def read_json_file(self, file_name):
        file_path = self._get_full_path(file_name)
        with open(file_path, 'r', encoding='utf-8') as file:
            return json.load(file)
        
    @keyword("Get Json Value")
    def get_json_value(self, file_name, key):
        file_path = self._get_full_path(file_name)
        with open(file_path, 'r', encoding='utf-8') as file:
            data = json.load(file)
        return data.get(key)

    def read_csv_file(self, file_name):
        file_path = self._get_full_path(file_name)
        rows = []
        with open(file_path, 'r') as file:
            reader = csv.reader(file)
            for row in reader:
                rows.append(row)
        return rows
    
    @keyword("Read CSV As Dict")
    def read_csv_as_dict(self, file_name):
        file_path = self._get_full_path(file_name)
        rows = []
        with open(file_path, 'r') as file:
            reader = csv.DictReader(file)
            for row in reader:
                rows.append(row)
        return rows