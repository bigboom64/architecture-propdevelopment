# Задача 4: Организация ролевого доступа к Kubernetes

## Описание

Настройка RBAC (Role-Based Access Control) для кластера Kubernetes с разграничением доступа для различных групп пользователей компании PropDevelopment.

## Файлы

1. **[roles.md](roles.md)** - таблица ролей с описанием прав и групп пользователей
2. **[create-users.sh](create-users.sh)** - скрипт для создания пользователей с сертификатами
3. **[create-roles.sh](create-roles.sh)** - скрипт для создания ролей RBAC
4. **[bind-users.sh](bind-users.sh)** - скрипт для связывания пользователей с ролями

## Роли

| Роль | Описание | Группы пользователей |
|------|----------|---------------------|
| **cluster-admin** | Полный доступ ко всем ресурсам кластера | DevOps-инженеры, Специалист ИБ |
| **developer** | Управление приложениями (deployments, services, pods, configmaps) | Разработчики, Инженеры по эксплуатации |
| **viewer** | Только просмотр ресурсов (без доступа к secrets) | Владельцы продуктов, Бизнес-аналитики, Менеджеры |

## Инструкция по применению

### Предварительные требования

- Установленный Minikube
- Установленный kubectl
- Установленный OpenSSL (для генерации сертификатов)

### Шаг 1: Запуск Minikube

```bash
minikube start --driver=docker
```

### Шаг 2: Создание пользователей

```bash
bash create-users.sh
```

Будут созданы 3 пользователя:
- `admin-user` (администратор)
- `dev-user` (разработчик)
- `view-user` (наблюдатель)

### Шаг 3: Создание ролей

```bash
bash create-roles.sh
```

Будут созданы ClusterRole:
- `cluster-admin` (встроенная роль Kubernetes)
- `developer` (кастомная роль)
- `viewer` (кастомная роль)

### Шаг 4: Связывание пользователей с ролями

```bash
bash bind-users.sh
```

Будут созданы ClusterRoleBinding:
- `admin-user-binding`: admin-user → cluster-admin
- `dev-user-binding`: dev-user → developer
- `view-user-binding`: view-user → viewer