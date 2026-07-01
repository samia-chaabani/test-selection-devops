import odoo
odoo.tools.config['db_host'] = 'db'
odoo.tools.config['db_user'] = 'odoo'
odoo.tools.config['db_password'] = 'odoo123'
odoo.tools.config['db_name'] = 'odoo'
from odoo import api, SUPERUSER_ID
from odoo.modules.registry import Registry
reg = Registry('odoo')
with reg.cursor() as cr:
    env = api.Environment(cr, SUPERUSER_ID, {})
    env['res.users'].browse(2).write({'password': 'admin'})
    cr.commit()
print('Done!')