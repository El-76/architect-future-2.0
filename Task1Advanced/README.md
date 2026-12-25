## Модульная инфраструктура для нескольких сред

Параметры каждого окружения находятся в `envs/<env>/`:

- `backend.tfvars` задаёт S3 bucket, ключ и регион для state.
- `terraform.tfvars` задаёт характеристики VM и дисков.

Поддерживаются `dev`, `stage` и `prod`. Для каждой команды указывайте файл окружения явно.

### Подготовка

Установите [Yandex Cloud CLI](https://yandex.cloud/ru/docs/cli/quickstart#install), выполните `yc init`, затем получите IAM-токен:

```
yc iam create-token --no-browser
```

Создайте S3-хранилище и настройте учётные данные. Экспортируйте переменные:

```
export TF_VAR_yc_token=<IAM-токен>
export AWS_SECRET_ACCESS_KEY=<секретный ключ S3>
export AWS_ACCESS_KEY_ID=<ключ S3>
export AWS_REGION="ru-central1"
```

### Запуск окружения

Например, для `dev`:

```
terraform init -reconfigure -backend-config=envs/dev/backend.tfvars
terraform plan -var-file=envs/dev/terraform.tfvars
terraform apply -var-file=envs/dev/terraform.tfvars
```

Для `stage` или `prod` замените `dev` в обоих путях на нужное окружение. `init` настраивает backend и state location; `-var-file` выбирает VM характеристики.

### Удаление окружения

Укажите те же файлы, что использовались при создании:

```
terraform init -reconfigure -backend-config=envs/dev/backend.tfvars
terraform plan -destroy -var-file=envs/dev/terraform.tfvars
terraform destroy -var-file=envs/dev/terraform.tfvars
```

### VM-модуль

#### Входы

"Прибитые гвоздями":

- `image_id` — ID образа загрузочного диска.
- `boot_disk_type` — тип загрузочного диска.
- `data_disk_type` — тип дополнительного диска.
- `ssh_public_key` — SSH-ключ для доступа к VM.

Конфигурируемые в файлах окружений:

- `name` — имя виртуальной машины.
- `zone` — зона доступности Yandex Cloud.
- `subnet_id` — ID подсети для сетевого интерфейса.
- `platform_id` — платформа вычислительного узла.
- `cores` — количество CPU-ядер.
- `memory_gb` — объём оперативной памяти в ГБ.
- `boot_disk_size_gb` — размер загрузочного диска в ГБ.
- `data_disk_size_gb` — размер дополнительного диска в ГБ.
- `assign_public_ip` — назначить ли публичный NAT IP.

#### Выходы

- `instance_id` — ID виртуальной машины.
- `instance_name` — имя виртуальной машины.
- `instance_private_ip` — внутренний IP-адрес VM.
- `instance_public_ip` — публичный NAT IP или `null`, если он не назначен.
- `data_disk_id` — ID дополнительного диска.
- `data_disk_name` — имя дополнительного диска.

### Результаты plan для разных окружений

#### dev

```
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.vm.yandex_compute_disk.data will be created
  + resource "yandex_compute_disk" "data" {
      + block_size  = 4096
      + created_at  = (known after apply)
      + folder_id   = (known after apply)
      + id          = (known after apply)
      + name        = "dev-vm-data"
      + product_ids = (known after apply)
      + size        = 10
      + status      = (known after apply)
      + type        = "network-hdd"
      + zone        = "ru-central1-d"

      + disk_placement_policy (known after apply)

      + hardware_generation (known after apply)
    }

  # module.vm.yandex_compute_instance.this will be created
  + resource "yandex_compute_instance" "this" {
      + created_at                = (known after apply)
      + folder_id                 = (known after apply)
      + fqdn                      = (known after apply)
      + gpu_cluster_id            = (known after apply)
      + hardware_generation       = (known after apply)
      + hostname                  = (known after apply)
      + id                        = (known after apply)
      + maintenance_grace_period  = (known after apply)
      + maintenance_policy        = (known after apply)
      + metadata                  = {
          + "ssh-keys" = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwVffm0SlQ4NRrXi2RsuuA2iLVvOkir8r3O9nB1ITuF yandex-cloud"
        }
      + name                      = "dev-vm"
      + network_acceleration_type = "standard"
      + platform_id               = "standard-v3"
      + reserved_instance_pool_id = (known after apply)
      + status                    = (known after apply)
      + zone                      = "ru-central1-d"

      + boot_disk {
          + auto_delete = true
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = (known after apply)

          + initialize_params {
              + block_size  = (known after apply)
              + description = (known after apply)
              + image_id    = "fd8agiq9aok066d238qs"
              + name        = (known after apply)
              + size        = 10
              + snapshot_id = (known after apply)
              + type        = "network-hdd"
            }
        }

      + metadata_options (known after apply)

      + network_interface {
          + index          = (known after apply)
          + ip_address     = (known after apply)
          + ipv4           = true
          + ipv6           = (known after apply)
          + ipv6_address   = (known after apply)
          + mac_address    = (known after apply)
          + nat            = false
          + nat_ip_address = (known after apply)
          + nat_ip_version = (known after apply)
          + subnet_id      = "fl8fi7cmghj9bhcg22uc"
        }

      + placement_policy (known after apply)

      + resources {
          + core_fraction = 100
          + cores         = 2
          + memory        = 2
        }

      + scheduling_policy (known after apply)

      + secondary_disk {
          + auto_delete = false
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = "READ_WRITE"
        }
    }

Plan: 2 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + data_disk_id        = (known after apply)
  + instance_id         = (known after apply)
  + instance_name       = "dev-vm"
  + instance_private_ip = (known after apply)
  + instance_public_ip  = (known after apply)
```

#### stage

```
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.vm.yandex_compute_disk.data will be created
  + resource "yandex_compute_disk" "data" {
      + block_size  = 4096
      + created_at  = (known after apply)
      + folder_id   = (known after apply)
      + id          = (known after apply)
      + name        = "stage-vm-data"
      + product_ids = (known after apply)
      + size        = 20
      + status      = (known after apply)
      + type        = "network-hdd"
      + zone        = "ru-central1-d"

      + disk_placement_policy (known after apply)

      + hardware_generation (known after apply)
    }

  # module.vm.yandex_compute_instance.this will be created
  + resource "yandex_compute_instance" "this" {
      + created_at                = (known after apply)
      + folder_id                 = (known after apply)
      + fqdn                      = (known after apply)
      + gpu_cluster_id            = (known after apply)
      + hardware_generation       = (known after apply)
      + hostname                  = (known after apply)
      + id                        = (known after apply)
      + maintenance_grace_period  = (known after apply)
      + maintenance_policy        = (known after apply)
      + metadata                  = {
          + "ssh-keys" = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwVffm0SlQ4NRrXi2RsuuA2iLVvOkir8r3O9nB1ITuF yandex-cloud"
        }
      + name                      = "stage-vm"
      + network_acceleration_type = "standard"
      + platform_id               = "standard-v3"
      + reserved_instance_pool_id = (known after apply)
      + status                    = (known after apply)
      + zone                      = "ru-central1-d"

      + boot_disk {
          + auto_delete = true
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = (known after apply)

          + initialize_params {
              + block_size  = (known after apply)
              + description = (known after apply)
              + image_id    = "fd8agiq9aok066d238qs"
              + name        = (known after apply)
              + size        = 10
              + snapshot_id = (known after apply)
              + type        = "network-hdd"
            }
        }

      + metadata_options (known after apply)

      + network_interface {
          + index          = (known after apply)
          + ip_address     = (known after apply)
          + ipv4           = true
          + ipv6           = (known after apply)
          + ipv6_address   = (known after apply)
          + mac_address    = (known after apply)
          + nat            = false
          + nat_ip_address = (known after apply)
          + nat_ip_version = (known after apply)
          + subnet_id      = "fl8fi7cmghj9bhcg22uc"
        }

      + placement_policy (known after apply)

      + resources {
          + core_fraction = 100
          + cores         = 4
          + memory        = 4
        }

      + scheduling_policy (known after apply)

      + secondary_disk {
          + auto_delete = false
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = "READ_WRITE"
        }
    }

Plan: 2 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + data_disk_id        = (known after apply)
  + instance_id         = (known after apply)
  + instance_name       = "stage-vm"
  + instance_private_ip = (known after apply)
  + instance_public_ip  = (known after apply)
```

#### prod

```
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # module.vm.yandex_compute_disk.data will be created
  + resource "yandex_compute_disk" "data" {
      + block_size  = 4096
      + created_at  = (known after apply)
      + folder_id   = (known after apply)
      + id          = (known after apply)
      + name        = "prod-vm-data"
      + product_ids = (known after apply)
      + size        = 100
      + status      = (known after apply)
      + type        = "network-hdd"
      + zone        = "ru-central1-e"

      + disk_placement_policy (known after apply)

      + hardware_generation (known after apply)
    }

  # module.vm.yandex_compute_instance.this will be created
  + resource "yandex_compute_instance" "this" {
      + created_at                = (known after apply)
      + folder_id                 = (known after apply)
      + fqdn                      = (known after apply)
      + gpu_cluster_id            = (known after apply)
      + hardware_generation       = (known after apply)
      + hostname                  = (known after apply)
      + id                        = (known after apply)
      + maintenance_grace_period  = (known after apply)
      + maintenance_policy        = (known after apply)
      + metadata                  = {
          + "ssh-keys" = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwVffm0SlQ4NRrXi2RsuuA2iLVvOkir8r3O9nB1ITuF yandex-cloud"
        }
      + name                      = "prod-vm"
      + network_acceleration_type = "standard"
      + platform_id               = "standard-v3"
      + reserved_instance_pool_id = (known after apply)
      + status                    = (known after apply)
      + zone                      = "ru-central1-e"

      + boot_disk {
          + auto_delete = true
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = (known after apply)

          + initialize_params {
              + block_size  = (known after apply)
              + description = (known after apply)
              + image_id    = "fd8agiq9aok066d238qs"
              + name        = (known after apply)
              + size        = 10
              + snapshot_id = (known after apply)
              + type        = "network-hdd"
            }
        }

      + metadata_options (known after apply)

      + network_interface {
          + index          = (known after apply)
          + ip_address     = (known after apply)
          + ipv4           = true
          + ipv6           = (known after apply)
          + ipv6_address   = (known after apply)
          + mac_address    = (known after apply)
          + nat            = true
          + nat_ip_address = (known after apply)
          + nat_ip_version = (known after apply)
          + subnet_id      = "ajcem8ig6p37ude1qr56"
        }

      + placement_policy (known after apply)

      + resources {
          + core_fraction = 100
          + cores         = 8
          + memory        = 16
        }

      + scheduling_policy (known after apply)

      + secondary_disk {
          + auto_delete = false
          + device_name = (known after apply)
          + disk_id     = (known after apply)
          + mode        = "READ_WRITE"
        }
    }

Plan: 2 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + data_disk_id        = (known after apply)
  + instance_id         = (known after apply)
  + instance_name       = "prod-vm"
  + instance_private_ip = (known after apply)
  + instance_public_ip  = (known after apply)
```
