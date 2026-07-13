# gpush — push and open a PR link

After a successful `git push`, prints a GitHub "compare / create PR" URL for the current branch.
Does nothing special on `main`/`master`, or when push fails / there's no remote.

## Install (Windows PowerShell)

1. Clone or download this repo (or just copy `gpush.ps1`):

   ```powershell
   git clone https://github.com/Paul-Transportation/.github.git
   ```

2. Open your PowerShell profile:

   ```powershell
   notepad $PROFILE
   ```

   If the file doesn't exist yet:

   ```powershell
   New-Item -Path $PROFILE -ItemType File -Force
   notepad $PROFILE
   ```

3. Add this line (adjust the path to wherever you keep the clone):

   ```powershell
   . "C:\path\to\.github\scripts\gpush.ps1"
   ```

   Or paste the contents of `gpush.ps1` directly into your profile.

4. Reload the profile (or open a new terminal):

   ```powershell
   . $PROFILE
   ```

## Usage

```powershell
gpush                 # same as: git push
gpush -u origin HEAD  # any git push args are forwarded
```

On a feature branch, after a successful push you'll see something like:

```text
-> Create or view a pull request for 'my-branch':
  https://github.com/org/repo/pull/new/my-branch
```

Ctrl+click the URL (or copy it) to open the new-PR page with the org/repo PR template prefilled when available.

## Notes

- Works with HTTPS and SSH `origin` remotes on github.com.
- Skips the PR link when you're on `main` or `master`.
- This is shared team tooling in the org `.github` repo — it is not installed automatically; each person sources it once into their profile.
