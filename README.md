# DevOps 

Este repositorio esta diseñado para ejecutarse localmente en Linux Mint y pensada para ser desplegada en AWS mediante Terraform, Ansible y un pipeline de CI/CD con Jenkins.

---

## 📁 Estructura del Proyecto

```text
project/
├── app/
│   ├── main.py
│   ├── requirements.txt
│   ├── __init__.py
│   └── tests/
│       ├── test_basic.py
│       └── __init__.py
│
├── ansible/
│   ├── playbook.yml
│   ├── inventory
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── Jenkinsfile
├── README.md
└── .gitignore
```

---

## 1. Aplicación (Flask)

### Ejecutar localmente

```bash
cd project/app
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python main.py
```

La API estará disponible en:

- http://localhost:5000  
- http://localhost:5000/health  

---

## 2. Pruebas Automatizadas (pytest)

Ejecutar los tests:

```bash
cd project/app
source venv/bin/activate
pytest -q
```

El test `tests/test_basic.py` verifica el endpoint `/health`.

---

## 3. Automatización con Ansible

### Inventario para ejecución local (Linux Mint)

Archivo `ansible/inventory`:

```ini
[web]
localhost ansible_connection=local

[web:vars]
ansible_python_interpreter=/usr/bin/python3
```

### Ejecutar el playbook

```bash
cd project/ansible
ansible-playbook -i inventory playbook.yml --ask-become-pass
```

El playbook realiza:

- Actualización de paquetes
- Instalación de Python y dependencias
- Creación del directorio de la aplicación en `/opt/devops_app`
- Creación de un entorno virtual
- Instalación de dependencias desde `requirements.txt`
- Creación y habilitación de un servicio systemd `devops_app`
- Inicio del servicio

Verificar el servicio:

```bash
systemctl status devops_app
```

---

## 4. Infraestructura como Código (Terraform)

La carpeta `terraform/` contiene la definición de infraestructura en AWS (por ejemplo, una instancia EC2 con su security group).

Comandos básicos:

```bash
cd project/terraform
terraform init
terraform validate
terraform plan -var="key_name=MI_LLAVE_AWS"
```

> Solo esta el diseño IaC y que `init`, `validate` y `plan` funcionen.

---

## 5. Pipeline CI/CD (Jenkinsfile)

El archivo `Jenkinsfile` define un pipeline declarativo con etapas como:

1. **Checkout** del código  
2. **Instalación y ejecución de tests** con `pytest`  
3. **Ejecución de Terraform** (`init`, `validate`, `plan`)  
4. **Despliegue con Ansible** (etapa opcional, pensada para AWS)


---

