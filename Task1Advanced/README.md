## Модульная инфраструктура для нескольких сред

### Описание

В задании есть отклонение от постановки задачи: вместо того, чтобы работать с разными окружениями посредством `apply -var-file=...` используются отдельные workpace - таким образом решается проблема смешивания state.

State хранится в S3 тк это понадобится во втором задании.

### Подготовка

#### Ставим ya cli

Используем [инструкции](https://yandex.cloud/ru/docs/cli/quickstart#install):

```
curl -sSL https://storage.yandexcloud.net/yandexcloud-yc/install.sh | bash
```

```
yc init --username=<username> --no-browser
```

```
yc iam create-token --no-browser
```

\- токен записываем.

#### Настраиваем облако

Создаём S3-хранилище и подсеть.

### Запуск

Устанавливаем переменные:

```
export TF_VAR_yc_token=<токен>
export AWS_SECRET_ACCESS_KEY=<берём из облака>
export AWS_ACCESS_KEY_ID=<берём из облака>
export AWS_REGION="ru-central1"
```

Создаём dev-окружение:

```
terraform init
terraform workspace new dev
terraform plan
terraform apply
```

Удаляем dev-окружение (этот пункт также полезен для отладки следующего задания):

```
terraform init
terraform workspace select dev
terraform plan
terraform destroy
```

