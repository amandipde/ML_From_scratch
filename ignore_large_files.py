
import os

# GitHub file size limits
MAX_SIZE_MB = 50  # Change to 100 for hard-limit files only
MAX_SIZE_BYTES = MAX_SIZE_MB * 1024 * 1024

# Directories to skip
SKIP_DIRS = {".git", ".venv", "venv", "__pycache__"}

def find_large_files(root_dir="."):
    large_files = []

    for current_dir, dirs, files in os.walk(root_dir):
        # Avoid scanning Git internals and virtual environments
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]

        for filename in files:
            filepath = os.path.join(current_dir, filename)

            try:
                size = os.path.getsize(filepath)

                if size > MAX_SIZE_BYTES:
                    relative_path = os.path.relpath(filepath, root_dir)
                    large_files.append((relative_path, size))

            except OSError:
                continue

    return large_files


def update_gitignore(large_files, gitignore_path=".gitignore"):
    # Read existing .gitignore entries
    if os.path.exists(gitignore_path):
        with open(gitignore_path, "r") as f:
            existing_entries = set(line.strip() for line in f)
    else:
        existing_entries = set()

    new_entries = []

    for filepath, size in large_files:
        # Git ignore paths use forward slashes
        filepath = filepath.replace(os.sep, "/")

        if filepath not in existing_entries:
            new_entries.append(filepath)

    if new_entries:
        with open(gitignore_path, "a") as f:
            if os.path.exists(gitignore_path) and os.path.getsize(gitignore_path) > 0:
                f.write("\n")

            f.write("# Files larger than GitHub recommended size\n")

            for filepath in new_entries:
                f.write(filepath + "\n")

        print(f"\nAdded {len(new_entries)} files to .gitignore:")
        for filepath in new_entries:
            print(f"  {filepath}")
    else:
        print("\nNo new entries needed in .gitignore.")


if __name__ == "__main__":
    large_files = find_large_files(".")

    print(f"\nFiles larger than {MAX_SIZE_MB} MB:\n")

    for filepath, size in large_files:
        print(f"{filepath} ({size / (1024 * 1024):.2f} MB)")

    update_gitignore(large_files)

