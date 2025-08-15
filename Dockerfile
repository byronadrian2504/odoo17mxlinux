FROM odoo:17

# Instalar dependencias adicionales si necesitas
USER root
RUN apt-get update && apt-get install -y \
    nano \
    git \
    && rm -rf /var/lib/apt/lists/*

# Cambiar permisos para que Odoo pueda escribir en /mnt/extra-addons
RUN mkdir -p /mnt/extra-addons && chown -R odoo:odoo /mnt/extra-addons

USER odoo
