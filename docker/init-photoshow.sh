#!/bin/bash

[ ! -e /var/log/nginx ] && mkdir -p /var/log/nginx
[ ! -e /var/log/supervisor ] && mkdir -p /var/log/supervisor

PHOTOSHOW_ROOT="/opt/PhotoShow"
for dir in Photos generated/Thumbs generated/Conf; do
    [ ! -e ${PHOTOSHOW_ROOT}"/"${dir} ] && mkdir -p ${PHOTOSHOW_ROOT}"/"${dir}
done

chgrp -R www-data ${PHOTOSHOW_ROOT}
chown -R o-r-w-x ${PHOTOSHOW_ROOT}

exec ${option} $@
