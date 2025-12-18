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


## Sequence Of Steps for Consuming Destination:
step-1: create a cap project.

step-2: upload edmx file downloaded from business accelerator hub (CustomerReturn(A2X)) API.

step-3: run the following command (cds import <edmxfilename> --as cds). this creates a extrnal folder in srv  with .edmx and .cds files;

step-4: expose any entity from the api via service.cds file and write a logic in service.js file to read the data;

step-5: in package.json file, in cds requires add destination and path.

step-6: cds add mta,xsuaa, destination,connectivity.

step-7: bind the destination.

step-8: add app router and deploy.

step-9: after deployment you will find 2 applications in dev space API_Consumption-srv i.e backend and API_Consumption when accessed asks for credentials and gives data bcz of approuter.
