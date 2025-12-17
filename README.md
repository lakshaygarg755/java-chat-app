# Java Multi-User Chat Application

[![Made with Java](https://forthebadge.com/images/badges/made-with-java.svg)](https://forthebadge.com)
[![Built with Love](https://forthebadge.com/images/badges/built-with-love.svg)](https://forthebadge.com)

A real-time, multi-user chat application built with Java that supports both GUI and console modes. Features include user authentication, multiple chat rooms, private messaging, and persistent data storage with MySQL.

## 📋 Table of Contents
- [Features](#features)
- [Technologies Used](#technologies-used)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Running the Application](#running-the-application)
- [Usage Guide](#usage-guide)
- [Project Structure](#project-structure)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

### Core Functionality
- **Multi-User Support**: Multiple clients can connect and chat simultaneously
- **User Authentication**: Secure login/signup with password encryption
- **Chat Rooms**: Create, join, and manage multiple chat rooms
- **Private Messaging**: Send direct messages using `@username` syntax
- **Dual Interface**: Choose between GUI mode or console mode
- **Real-time Communication**: Socket-based client-server architecture
- **Persistent Storage**: MySQL database for user data and chat history
- **Error Logging**: Automatic error tracking to log files

### Advanced Features
- **Secret Rooms**: Create invisible chat rooms (feature, not a bug!)
- **Online User List**: View all active users with `sv_showusers` command
- **Session Management**: Proper logout and exit commands
- **Modern GUI**: Clean Swing-based interface with custom styling

## 🛠 Technologies Used

| Technology | Purpose |
|------------|---------|
| **Java 8+** | Core programming language |
| **Java Swing** | GUI framework |
| **Java Sockets** | Network communication |
| **MySQL 8.0** | Database management |
| **JDBC** | Database connectivity |
| **Multi-threading** | Concurrent client handling |

## 🏗 Architecture

```
┌─────────────┐         ┌─────────────┐
│   Client    │◄───────►│   Server    │
│   (GUI/CLI) │  Socket │ (Multi-     │
│             │  Conn.  │  threaded)  │
└─────────────┘         └──────┬──────┘
                               │
                               ▼
                        ┌─────────────┐
                        │   MySQL DB  │
                        │   (Users &  │
                        │    Rooms)   │
                        └─────────────┘
```

### Component Overview
- **Server**: Handles client connections, message routing, room management
- **Client**: Provides user interface (GUI/Console) and server communication
- **Database**: Stores user credentials (encrypted), chat rooms, and configurations
- **Threading Model**: One thread per client connection for concurrent handling

## 📦 Prerequisites

Before running this application, ensure you have:

- **Java Development Kit (JDK) 8 or higher**
  ```bash
  java -version  # Should show 1.8 or higher
  ```

- **MySQL Server 8.0+**
  ```bash
  mysql --version
  ```

- **Git** (for cloning the repository)
  ```bash
  git --version
  ```

## 🚀 Installation & Setup

### 1. Clone the Repository
```bash
git clone <https://github.com/lakshaygarg755/java-chat-app>
cd java-chat-app
```

### 2. Configure MySQL Database

Start your MySQL server and create a user:
```sql
CREATE USER 'chatroom'@'localhost' IDENTIFIED BY 'password';
GRANT ALL PRIVILEGES ON *.* TO 'chatroom'@'localhost';
FLUSH PRIVILEGES;
```

> **Note**: The application will automatically create the required database and tables on first run.

### 3. Compile the Project

Make the compile script executable and run it:
```bash
chmod +x compile.sh
./compile.sh
```

This will:
- Compile all Java source files
- Copy resource files (images, icons) to the `bin` directory
- Include MySQL connector in classpath

## ▶️ Running the Application

### Option 1: Using Shell Scripts

**Start the Server** (Terminal 1):
```bash
./run_server.sh 8080 localhost your_db_user your_db_password
```

**Start the Client** (Terminal 2):
```bash
./run_client.sh localhost 8080
```

### Option 2: Using Direct Commands

**Server**:
```bash
java -cp "bin:lib/mysql-connector-java-8.0.17.jar" \
  com.chatroom.server.ServerExec 8080 localhost root password
```

**Client (GUI Mode)**:
```bash
java -cp "bin:lib/mysql-connector-java-8.0.17.jar" \
  com.chatroom.client.ClientExec localhost 8080
```

**Client (Console Mode)**:
```bash
java -cp "bin:lib/mysql-connector-java-8.0.17.jar" \
  com.chatroom.client.ClientExec localhost 8080 --console
```

> **⚠️ Port Note**: Avoid using port 5000 on macOS as it's used by AirPlay/ControlCenter. Use 8080, 9000, or another available port.

## 📖 Usage Guide

### First Time Setup
1. Start the server with valid MySQL credentials
2. Launch the client - you'll see the login screen
3. Click **SIGN UP** to create a new account
4. Enter username and password (password is encrypted before storage)

### Chat Commands

| Command | Description | Example |
|---------|-------------|---------|
| `@username message` | Send private message | `@john Hey there!` |
| `sv_showusers` | List online users | `sv_showusers` |
| `sv_logout` | Logout from session | `sv_logout` |
| `sv_exit` | Exit chat room | `sv_exit` |

### Creating a Secret Room
1. Create a new room with empty name or spaces
2. Share the "empty name" secret with trusted users  
3. Room won't appear in public room list

## 📁 Project Structure

```
java-chat-app/
├── src/
│   └── com/chatroom/
│       ├── client/          # Client logic and GUI
│       ├── server/          # Server and connection handling
│       ├── ui/              # Swing GUI components
│       ├── models/          # Data models
│       ├── configuration/   # App configuration
│       ├── Database/        # DB setup and queries
│       └── others/          # Utilities (logging, etc.)
├── res/                     # Resources (images, icons)
├── lib/                     # External libraries (MySQL connector)
├── bin/                     # Compiled classes (generated)
├── compile.sh               # Compilation script
├── run_server.sh            # Server startup script
├── run_client.sh            # Client startup script
├── README.md                # This file
└── LICENSE                  # License information
```

## 🤝 Contributing

Contributions are welcome! To contribute:

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/amazing-feature`
3. **Commit** your changes: `git commit -m 'Add amazing feature'`
4. **Push** to the branch: `git push origin feature/amazing-feature`
5. **Open** a Pull Request

### Contribution Guidelines
- Follow Java coding conventions
- Add comments for complex logic
- Test thoroughly before submitting PR
- Update README if adding new features

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🐛 Bug Reports & Feature Requests

Found a bug or have a feature idea?
- **Bug Reports**: [Open an issue](https://github.com/yourusername/java-chat-app/issues/new?labels=bug)
- **Feature Requests**: [Open an issue](https://github.com/yourusername/java-chat-app/issues/new?labels=enhancement)

## 👨‍💻 Author

**Lakshay**
- GitHub: [@lakshaygarg755](https://github.com/lakshaygarg755)
- LinkedIn: [Lakshay Garg](https://linkedin.com/in/igarglakshay)

---

**Note**: This is an educational project demonstrating socket programming, multi-threading, and client-server architecture in Java.
