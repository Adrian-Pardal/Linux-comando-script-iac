#!/bin/bash

echo "criando diretorios....."

mkdir /publico

mkdir /adm

mkdir /ven

mkdir /sec

echo "criando grupos....."

groupadd GRP_ADM

groupadd GRP_VEN

groupadd GRP_SEC

echo "criando usuarios e colocando nos seus repectivos grupos..."

useradd carlos -c "Carlos" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_ADM

useradd maria -c "Maria" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_ADM

useradd joao_ -c "João" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_ADM

echo "Criado usuarios do grupo GRP_ADM"

useradd debora -c "Debora" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_VEN

useradd sebastiana -c "Sebastiana" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_VEN

useradd roberto -c "Roberto" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_VEN

echo "Criado usuarios do grupo GRP_VEN"

useradd josefina  -c "Jose Fina" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_SEC

useradd amanda  -c "Amanda" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_SEC

useradd rogerio  -c "Rogerio" -m -s/bin/bash -p $(openssl passwd -6 senha123) -G GRP_SEC

echo "Criado usuarios do grupo GRP_SEC"

echo "Adicionando donos do diretorio e grupos pertecentes"

chown root:GRP_ADM /adm/

chown root:GRP_VEN /ven/

chown root:GRP_SEC /sec/

echo "Alterando as permissões do diretorio"

chmod 770 /adm/

chmod 770 /ven/

chmod 770 /sec/

chmod 777 /publico

echo "Script finalizado com sucesso"

