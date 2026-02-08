# Auto-Generate User Service Files
# Run this in PowerShell from: C:\Users\HP\Desktop\EverythingMart\services\user-service\

Write-Host "=== Creating User Service Files ===" -ForegroundColor Green
Write-Host ""

# Ensure we're in the right directory
$targetPath = "C:\Users\HP\Desktop\EverythingMart\services\user-service"

if (-not (Test-Path $targetPath)) {
    Write-Host "Creating user-service directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $targetPath -Force | Out-Null
}

Set-Location $targetPath

# Create directory structure
Write-Host "Creating directory structure..." -ForegroundColor Cyan
$directories = @(
    "src\main\java\com\everythingmart\user\controller",
    "src\main\java\com\everythingmart\user\service",
    "src\main\java\com\everythingmart\user\repository",
    "src\main\java\com\everythingmart\user\model",
    "src\main\java\com\everythingmart\user\exception",
    "src\main\resources",
    "src\test\java\com\everythingmart\user"
)

foreach ($dir in $directories) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}

# FILE 1: pom.xml
Write-Host "Creating pom.xml..." -ForegroundColor Cyan
@'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 
         https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    
    <parent>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-parent</artifactId>
        <version>3.2.2</version>
        <relativePath/>
    </parent>
    
    <groupId>com.everythingmart</groupId>
    <artifactId>user-service</artifactId>
    <version>1.0.0</version>
    <name>User Service</name>
    <description>User management microservice for EverythingMart</description>
    
    <properties>
        <java.version>21</java.version>
        <maven.compiler.source>21</maven.compiler.source>
        <maven.compiler.target>21</maven.compiler.target>
    </properties>
    
    <dependencies>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-web</artifactId>
        </dependency>
        
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-data-jpa</artifactId>
        </dependency>
        
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-validation</artifactId>
        </dependency>
        
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-actuator</artifactId>
        </dependency>
        
        <dependency>
            <groupId>com.h2database</groupId>
            <artifactId>h2</artifactId>
            <scope>runtime</scope>
        </dependency>
        
        <dependency>
            <groupId>org.springdoc</groupId>
            <artifactId>springdoc-openapi-starter-webmvc-ui</artifactId>
            <version>2.3.0</version>
        </dependency>
        
        <dependency>
            <groupId>org.projectlombok</groupId>
            <artifactId>lombok</artifactId>
            <optional>true</optional>
        </dependency>
        
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-test</artifactId>
            <scope>test</scope>
        </dependency>
    </dependencies>
    
    <build>
        <plugins>
            <plugin>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-maven-plugin</artifactId>
            </plugin>
            
            <plugin>
                <groupId>org.jacoco</groupId>
                <artifactId>jacoco-maven-plugin</artifactId>
                <version>0.8.11</version>
                <executions>
                    <execution>
                        <goals>
                            <goal>prepare-agent</goal>
                        </goals>
                    </execution>
                    <execution>
                        <id>report</id>
                        <phase>test</phase>
                        <goals>
                            <goal>report</goal>
                        </goals>
                    </execution>
                </executions>
            </plugin>
        </plugins>
    </build>
</project>
'@ | Out-File -FilePath "pom.xml" -Encoding UTF8

# FILE 2: Main Application
Write-Host "Creating UserServiceApplication.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class UserServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(UserServiceApplication.class, args);
    }
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\UserServiceApplication.java" -Encoding UTF8

# FILE 3: User Entity
Write-Host "Creating User.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, unique = true)
    private String email;
    
    @Column(nullable = false)
    private String password;
    
    @Column(nullable = false)
    private String firstName;
    
    @Column(nullable = false)
    private String lastName;
    
    private String phoneNumber;
    private String address;
    
    @Column(nullable = false)
    private LocalDateTime createdAt;
    
    private LocalDateTime updatedAt;
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\model\User.java" -Encoding UTF8

# FILE 4: UserDTO
Write-Host "Creating UserDTO.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserDTO {
    private Long id;
    private String email;
    private String firstName;
    private String lastName;
    private String phoneNumber;
    private String address;
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\model\UserDTO.java" -Encoding UTF8

# FILE 5: Repository
Write-Host "Creating UserRepository.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.repository;

import com.everythingmart.user.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByEmail(String email);
    boolean existsByEmail(String email);
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\repository\UserRepository.java" -Encoding UTF8

# FILE 6: Service Interface
Write-Host "Creating UserService.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.service;

import com.everythingmart.user.model.UserDTO;
import java.util.List;

public interface UserService {
    List<UserDTO> getAllUsers();
    UserDTO getUserById(Long id);
    UserDTO createUser(UserDTO userDTO);
    UserDTO updateUser(Long id, UserDTO userDTO);
    void deleteUser(Long id);
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\service\UserService.java" -Encoding UTF8

# FILE 7: Service Implementation
Write-Host "Creating UserServiceImpl.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.service;

import com.everythingmart.user.exception.UserNotFoundException;
import com.everythingmart.user.model.User;
import com.everythingmart.user.model.UserDTO;
import com.everythingmart.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    @Override
    public List<UserDTO> getAllUsers() {
        return userRepository.findAll().stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public UserDTO getUserById(Long id) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new UserNotFoundException("User not found with id: " + id));
        return convertToDTO(user);
    }

    @Override
    @Transactional
    public UserDTO createUser(UserDTO userDTO) {
        User user = convertToEntity(userDTO);
        User savedUser = userRepository.save(user);
        return convertToDTO(savedUser);
    }

    @Override
    @Transactional
    public UserDTO updateUser(Long id, UserDTO userDTO) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new UserNotFoundException("User not found with id: " + id));
        
        user.setEmail(userDTO.getEmail());
        user.setFirstName(userDTO.getFirstName());
        user.setLastName(userDTO.getLastName());
        user.setPhoneNumber(userDTO.getPhoneNumber());
        user.setAddress(userDTO.getAddress());
        
        User updatedUser = userRepository.save(user);
        return convertToDTO(updatedUser);
    }

    @Override
    @Transactional
    public void deleteUser(Long id) {
        if (!userRepository.existsById(id)) {
            throw new UserNotFoundException("User not found with id: " + id);
        }
        userRepository.deleteById(id);
    }

    private UserDTO convertToDTO(User user) {
        return new UserDTO(
            user.getId(),
            user.getEmail(),
            user.getFirstName(),
            user.getLastName(),
            user.getPhoneNumber(),
            user.getAddress()
        );
    }

    private User convertToEntity(UserDTO dto) {
        User user = new User();
        user.setEmail(dto.getEmail());
        user.setFirstName(dto.getFirstName());
        user.setLastName(dto.getLastName());
        user.setPhoneNumber(dto.getPhoneNumber());
        user.setAddress(dto.getAddress());
        user.setPassword("default123");
        return user;
    }
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\service\UserServiceImpl.java" -Encoding UTF8

# FILE 8: Controller
Write-Host "Creating UserController.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.controller;

import com.everythingmart.user.model.UserDTO;
import com.everythingmart.user.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
@Tag(name = "User Management", description = "APIs for managing users")
public class UserController {

    private final UserService userService;

    @GetMapping
    @Operation(summary = "Get all users")
    public ResponseEntity<List<UserDTO>> getAllUsers() {
        return ResponseEntity.ok(userService.getAllUsers());
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get user by ID")
    public ResponseEntity<UserDTO> getUserById(@PathVariable Long id) {
        return ResponseEntity.ok(userService.getUserById(id));
    }

    @PostMapping
    @Operation(summary = "Create new user")
    public ResponseEntity<UserDTO> createUser(@RequestBody UserDTO userDTO) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(userService.createUser(userDTO));
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update user")
    public ResponseEntity<UserDTO> updateUser(@PathVariable Long id, @RequestBody UserDTO userDTO) {
        return ResponseEntity.ok(userService.updateUser(id, userDTO));
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "Delete user")
    public ResponseEntity<Void> deleteUser(@PathVariable Long id) {
        userService.deleteUser(id);
        return ResponseEntity.noContent().build();
    }
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\controller\UserController.java" -Encoding UTF8

# FILE 9: Exception
Write-Host "Creating UserNotFoundException.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.exception;

public class UserNotFoundException extends RuntimeException {
    public UserNotFoundException(String message) {
        super(message);
    }
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\exception\UserNotFoundException.java" -Encoding UTF8

# FILE 10: Global Exception Handler
Write-Host "Creating GlobalExceptionHandler.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user.exception;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(UserNotFoundException.class)
    public ResponseEntity<Map<String, Object>> handleUserNotFound(UserNotFoundException ex) {
        Map<String, Object> error = new HashMap<>();
        error.put("timestamp", LocalDateTime.now());
        error.put("message", ex.getMessage());
        error.put("status", HttpStatus.NOT_FOUND.value());
        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(error);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<Map<String, Object>> handleGenericException(Exception ex) {
        Map<String, Object> error = new HashMap<>();
        error.put("timestamp", LocalDateTime.now());
        error.put("message", "An error occurred: " + ex.getMessage());
        error.put("status", HttpStatus.INTERNAL_SERVER_ERROR.value());
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(error);
    }
}
'@ | Out-File -FilePath "src\main\java\com\everythingmart\user\exception\GlobalExceptionHandler.java" -Encoding UTF8

# FILE 11: application.yml
Write-Host "Creating application.yml..." -ForegroundColor Cyan
@'
spring:
  application:
    name: user-service
  
  datasource:
    url: jdbc:h2:mem:userdb
    driver-class-name: org.h2.Driver
    username: sa
    password: 
  
  h2:
    console:
      enabled: true
      path: /h2-console
  
  jpa:
    hibernate:
      ddl-auto: create-drop
    show-sql: true

server:
  port: 8081

management:
  endpoints:
    web:
      exposure:
        include: health,info,metrics

springdoc:
  api-docs:
    path: /api-docs
  swagger-ui:
    path: /swagger-ui.html
'@ | Out-File -FilePath "src\main\resources\application.yml" -Encoding UTF8

# FILE 12: Test
Write-Host "Creating UserServiceTest.java..." -ForegroundColor Cyan
@'
package com.everythingmart.user;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import static org.junit.jupiter.api.Assertions.assertTrue;

@SpringBootTest
class UserServiceApplicationTests {

    @Test
    void contextLoads() {
        assertTrue(true);
    }
}
'@ | Out-File -FilePath "src\test\java\com\everythingmart\user\UserServiceApplicationTests.java" -Encoding UTF8

# FILE 13: Dockerfile
Write-Host "Creating Dockerfile..." -ForegroundColor Cyan
@'
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]
'@ | Out-File -FilePath "Dockerfile" -Encoding UTF8

# FILE 14: README
Write-Host "Creating README.md..." -ForegroundColor Cyan
@'
# User Service

User management microservice for EverythingMart.

## Build and Run

```bash
mvn clean install
mvn spring-boot:run
```

## Test
```bash
mvn test
```

## Swagger UI
http://localhost:8081/swagger-ui.html

## H2 Console
http://localhost:8081/h2-console
'@ | Out-File -FilePath "README.md" -Encoding UTF8

Write-Host ""
Write-Host "=== User Service Created Successfully! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "1. Open VS Code in this folder: code ." -ForegroundColor White
Write-Host "2. Build the project: mvn clean install" -ForegroundColor White
Write-Host "3. Run the service: mvn spring-boot:run" -ForegroundColor White
Write-Host "4. Visit Swagger UI: http://localhost:8081/swagger-ui.html" -ForegroundColor White
Write-Host ""
Write-Host "Current Location: $(Get-Location)" -ForegroundColor Cyan
