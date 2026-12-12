ya cli

https://yandex.cloud/ru/docs/cli/quickstart#install

```
curl -sSL https://storage.yandexcloud.net/yandexcloud-yc/install.sh | bash
```

```
ssh 127.0.0.1 -L0.0.0.0:22222:127.0.0.1:40539
```

```
yc init --username=yndx.maaaah --no-browser
```

```
yc iam create-token --no-browser
```

```
export TF_VAR_yc_token=
export AWS_SECRET_ACCESS_KEY=
export AWS_ACCESS_KEY_ID=
export AWS_REGION="ru-central1"
```

```
terraform init
terraform workspace new dev
terraform plan
terraform apply
```

```
terraform init
terraform workspace select dev
terraform plan
terraform destroy
```





# Terraform-модуль виртуальной машины

Корневая конфигурация создаёт одну ВМ в Yandex Cloud через повторно используемый модуль `modules/vm`. Ресурсы и параметры окружения выбираются по имени текущего Terraform CLI workspace (`dev`, `stage` или `prod`). Общие файлы конфигурации не дублируются, отдельные `.tfvars` не нужны.

## Параметры модуля

| Переменная | Назначение |
| --- | --- |
| `name` | Имя ВМ; имя дополнительного диска формируется как `<name>-data` |
| `zone` | Зона размещения ВМ и диска данных |
| `platform_id` | Идентификатор платформы Yandex Compute |
| `cores`, `memory_gb` | Число ядер и объём RAM в ГБ |
| `image_id` | ID образа загрузочного диска |
| `boot_disk_size_gb`, `boot_disk_type` | Размер и тип загрузочного диска |
| `data_disk_size_gb`, `data_disk_type` | Размер и тип подключаемого диска |
| `subnet_id` | ID подсети сетевого интерфейса |
| `ssh_public_key` | SSH-ключ в формате metadata, например `ubuntu:ssh-ed25519 AAAA...` |
| `assign_public_ip` | Назначить публичный NAT IP |

Модуль возвращает ID и имя ВМ, приватный и публичный IP-адреса, а также ID и имя дополнительного диска. Корневая конфигурация выводит ID, имя, IP-адреса ВМ и ID диска.

## Однократная настройка

1. В `variables.tf` укажите `cloud_id`, `folder_id`, `image_id` и SSH-ключ. Для авторизации можно задать переменную окружения `YC_TOKEN` или передать токен через `TF_VAR_yc_token`.
2. В `main.tf` в блоках `locals.environments` замените три `REPLACE_WITH_*_SUBNET_ID` на реальные ID подсетей и при необходимости измените характеристики каждой ВМ.
3. Проверьте зоны, типы дисков и платформы в соответствии со своей инфраструктурой.

## Запуск

Инициализируйте Terraform один раз из корня проекта, создайте workspace для первого окружения, затем выполняйте обычные команды без `-var-file`:

```powershell
terraform init
terraform workspace new dev
terraform plan
terraform apply
```

Для переключения на существующее окружение выберите его workspace, после чего запустите `plan` или `apply`:

```powershell
terraform workspace select stage
terraform plan
terraform apply
```

Чтобы впервые создать `stage` или `prod`, используйте `terraform workspace new stage` или `terraform workspace new prod`. CLI workspaces разделяют Terraform state, но используют одну конфигурацию и один backend; для production, где нужны отдельные права доступа или учётные данные, настройте отдельное управление состоянием.

Поддерживаются только workspaces `dev`, `stage` и `prod`; конфигурация выдаст ошибку для `default` или другого имени.
