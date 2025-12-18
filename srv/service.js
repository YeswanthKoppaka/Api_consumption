const cds = require('@sap/cds');
module.exports = cds.service.impl(async function() {
    const bp = await cds.connect.to('CUSTOMERRETURN');    
    this.on('READ', 'CustomerReturn', async req => {        
        return bp.run(req.query);       
    });
});