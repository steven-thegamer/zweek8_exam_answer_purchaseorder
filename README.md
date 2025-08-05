# Read Me, Seriously!
## After downloading/cloning the project...
Perform the CLI below.
```
npm install
cds deploy
```
These are necessary to deploy the project properly!
## How to run the project?
If you want to run using the Springboot Dashboard, an extension from VS Code, go ahead and click run.
However, if you use the CLI below.
```
mvn spring-boot:run
```
You have to modify the application.yaml and change spring.datasource.url to ```jdbc:sqlite:db/db.sqlite```.
