# PyEnv — Python Environment Management

## Quick Setup

### Install pyenv + virtualenv
```zsh
brew install pyenv pyenv-virtualenv
```

### Add to `.zshrc`
```zsh
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"
```

### Create a virtual environment
```zsh
pyenv virtualenv [PythonVersion] [EnvironmentName]
# Example:
pyenv virtualenv 3.11.6 myproject
```

### Set local environment for a project folder
```zsh
pyenv local [EnvironmentName]
# Example:
pyenv local mavlink
```

## Related
- [[Dev/Useful Commands]]
