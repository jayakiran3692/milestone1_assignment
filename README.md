# Getting Started

Welcome to your new project.

It contains these folders and files, following our recommended project layout:

File or Folder | Purpose
---------|----------
`app/` | content for UI frontends goes here
`db/` | your domain models and data go here
`srv/` | your service models and code go here
`package.json` | project metadata and configuration
`readme.md` | this getting started guide


## Next Steps

- Open a new terminal and run `cds watch`
- (in VS Code simply choose _**Terminal** > Run Task > cds watch_)
- Start adding content, for example, a [db/schema.cds](db/schema.cds).


## Learn More

Learn more at https://cap.cloud.sap/docs/get-started/.

### Steps for Odata
create project
open story board
add external , api_sales_Srv
select 2 fields
in .cds keep only few feilds
in package.json remove production line
npm i
run commands:
cf login
cf create-service destination lite ext
cf create-service-key ext ext-key
cds bind -2 ext:ext-key
cds w --profile hybrid

check data in local host
add http file
check get operation
add 'CREATE' operation in zapi_*_srv.js
srv.on('CREATE', 'A_SalesOrder', async req => {
        return abc.send({
          method: 'POST',
          path: 'A_SalesOrder',
          data: req.data,
          headers: {
             'X-Requested-With': 'XMLHttpRequest'
          }
        })
      })  (47 point)
 
check post operation in http file
remove production line in pkg.json