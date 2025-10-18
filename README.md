# shexec

![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)
![Shell](https://img.shields.io/badge/Shell-Bash-blue.svg)

**shexec** is a Bash script runner that enables consistent and self-documented CLIs. It reads metadata from the header of each script to validate required and optional arguments and automatically generate help messages, maintaining a uniform interface across all scripts.

---

## 🚀 Key Features

* Automatic validation of required and optional arguments
* Auto-generated help (`--help`) from structured comments
* Maintains **consistent CLI interfaces** for Bash scripts
* Simplifies script maintenance and documentation
* Ideal for automation, administrative scripts, and DevOps tooling

---

## 💡 How It Works

Each child script should start with a structured header:

```bash
#!/usr/bin/env shexec
## desc: Description of the script
## arg: --name (required) User name
## arg: --shout (optional) Display message in uppercase
```

shexec reads these metadata lines and provides:

* Automatic argument validation
* Formatted help output for users
* Execution of the script with passed arguments

---

## 🧩 Usage Example

#### Child Script: `hello.sh`

```bash
#!/usr/bin/env shexec
## desc: Displays a personalized greeting
## arg: --name (required) User name
## arg: --shout (optional) Display message in uppercase

if [[ "${SHOUT:-false}" == "true" ]]; then
    echo "HELLO, ${NAME^^}!"
else
    echo "Hello, $NAME!"
fi
```

#### Running the Script

```bash
./hello.sh --name John
```

Output:

```
Hello, John!
```

#### Auto-Generated Help

```bash
./hello.sh --help
```

Output:

```
Description: Displays a personalized greeting

Arguments:
  --name   (required) User name
  --shout  (optional) Display message in uppercase
```

---

## ⚙️ Installation

Quick install with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/silascarvalhodev/shexec/master/install.sh | sh
```

Manual installation:

```bash
git clone https://github.com/silascarvalhodev/shexec.git
cd shexec
sudo cp bin/shexec /usr/local/bin/
sudo chmod +x /usr/local/bin/shexec
```

---

## 📄 License

This project is distributed under the **MIT License**. See [LICENSE](LICENSE) for details.

---

## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch: `git checkout -b my-feature`
3. Make clear and descriptive commits
4. Open a Pull Request to the `master` branch

---

## 🌐 Keywords

`bash`, `cli`, `automation`, `argument-parser`, `shell`, `shexec`, `scripts`

---

### ✅ Summary

**shexec** is a solution for standardizing and automating Bash scripts, maintaining **consistent interfaces**, argument validation, and auto-generated help, making script maintenance and collaboration easier.