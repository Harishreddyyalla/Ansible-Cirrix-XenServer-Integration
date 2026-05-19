import csv
import json
import os

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

csv_file = os.path.join(BASE_DIR, "../data/vm_data.csv")
json_file = os.path.join(BASE_DIR, "../data/vm_data.json")

vms = []

with open(csv_file, newline='') as f:

    reader = csv.DictReader(f)

    for row in reader:

        disks = []

        if row['extra_disks']:

            for disk in row['extra_disks'].split('|'):

                name, size = disk.split(':')

                disks.append({
                    "name": name.strip(),
                    "size": int(size)
                })

        nics = []

        if row['nics']:

            for nic in row['nics'].split('|'):

                nics.append({
                    "network": nic.strip()
                })

        tags = []

        if row['tags']:

            tags = [x.strip() for x in row['tags'].split(';')]

        vm = {

            "vm_name": row['vm_name'],
            "template": row['template'],
            "home_server": row['home_server'],

            "cpu_sockets": int(row['cpu_sockets']),
            "cores_per_socket": int(row['cores_per_socket']),

            "memory_mb": int(row['memory_mb']),
            "power_state": row['power_state'],

            "sr": row['sr'],
            "os_disk_name": row['os_disk_name'],

            "description": row['description'],
            "tags": tags,

            "extra_disks": disks,
            "nics": nics
        }

        vms.append(vm)

with open(json_file, "w") as f:
    json.dump(vms, f, indent=2)

print(f"\nJSON generated successfully:\n{json_file}\n")
