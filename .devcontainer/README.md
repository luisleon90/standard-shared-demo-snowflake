The purpose of this to spin up a devcontainer pre-loaded with the dbt Cloud CLI.  This will allow you to either work locally with vscode and Docker to easily spin up a container with the appropriate requirements or spin up a codespaces environment.

# Requirements

Depending on if you want to set this up locally or within codespaces, the requirements will differ slightly.

## Local

- Install Docker
- Add your dbt Cloud API Key (**not** a service token) to your local machine as an environment variable

## Install Docker

- [Mac](https://docs.docker.com/desktop/install/mac-install/)
- [Windows](https://docs.docker.com/desktop/install/windows-install/)
- [Linux](https://docs.docker.com/desktop/install/linux-install/)

## Environment Variables

### Setting Temporary Environment Variables
For a temporary change that only lasts for the duration of the terminal session, you can use the export command directly in the Terminal. For example, to temporarily add a directory to your PATH, you could use:

```bash
export DBT_CLOUD_API_KEY="your-api-key"
```
This change will only last until you close the Terminal session.

### Setting Permanent Environment Variables
For permanent changes, you will need to edit shell profile files. Depending on the shell you are using (Bash or Zsh, with Zsh being the default shell since macOS Catalina), you would add the export command to either ~/.bash_profile, ~/.bashrc, or ~/.zshrc.

For example, to permanently add the same directory to your PATH in Bash, you would add the following line to ~/.bash_profile or ~/.bashrc:

```bash
export DBT_CLOUD_API_KEY="your-api-key"
```
In Zsh, you would add that line to ~/.zshrc. If these files don't exist, you can create them using a text editor. After editing, for the changes to take effect, you may need to reload the profile with `source ~/.bash_profile` (or the relevant file for your shell) or simply close and reopen the Terminal.

### Linux and Windows:

**Linux**: Similar to macOS, but often involves editing ~/.bashrc or ~/.profile for Bash, or the equivalent configuration file for your shell. Use the export command in these files to set environment variables.

**Windows**: Environment variables can be set through the System Properties window, accessed by right-clicking 'This PC' or 'Computer' on the desktop or in File Explorer, then 'Properties' → 'Advanced system settings' → 'Environment Variables'. You can add or edit user and system variables here.

## Codespaces

- Add a codespace secret

### Secret

Follow the instructions [here](https://docs.github.com/en/codespaces/managing-your-codespaces/managing-your-account-specific-secrets-for-github-codespaces#adding-a-secret)

