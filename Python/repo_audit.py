import os
from datetime import datetime, timezone

def audit_repo(root="."):
    summary = {}
    for entry in sorted(os.listdir(root)):
        if entry.startswith("."):
            continue
        full_path = os.path.join(root, entry)
        if os.path.isdir(full_path):
            files = [f for f in os.listdir(full_path) if not f.startswith(".")]
            summary[entry] = sorted(files)

    print(f"Repository Audit ({datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')})")
    print("-" * 45)
    for folder, files in summary.items():
        print(f"{folder}/ ({len(files)} files): {', '.join(files) if files else 'empty'}")

if __name__ == "__main__":
    audit_repo()
