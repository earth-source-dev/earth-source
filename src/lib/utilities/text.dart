/// Map of all strings in the app corresponding to the languages they're 
/// translated into.

/* ================================ Home Page =============================== */

const Map<String, String> settings = {
  "English": "Settings", 
  "Espanol": "Ajustes", 
  "Deutsch": "Einstellungen", 
  "Italiano": "Impostazioni"
};

const Map<String, String> languages = {
  "English": "Languages", 
  "Espanol": "Idiomas", 
  "Deutsch": "Sprachen", 
  "Italiano": "Lingue"
};

const Map<String, String> home = {
  "English": "Home", 
  "Espanol": "Inicio", 
  "Deutsch": "Startseite", 
  "Italiano": "Iniziale"
};

const Map<String, String> help = {
  "English": "Help", 
  "Espanol": "Ayuda", 
  "Deutsch": "Helfen", 
  "Italiano": "Aiuto"
};

const Map<String, String> about = {
  "English": "About", 
  "Espanol": "Acerca de", 
  "Deutsch": "Um", 
  "Italiano": "Di"
};

/* ============================ Languages Page ============================== */
const Map<String, String> selectLanguage = {
  "English": "Select language:", 
  "Espanol": "Seleccionar idioma:", 
  "Deutsch": "Sprache auswahlen:", 
  "Italiano": "Seleziona lingua:"
};

const Map<String, String> setLanguage = {
  "English": "Set Language", 
  "Espanol": "Establecer Idioma", 
  "Deutsch": "Sprache Festlegen", 
  "Italiano": "Imposta Lingua"
};

/* ============================== Help Page ================================ */
const Map<String, String> howToUse = {
  "English": "How to Use ArchaeoSight 2.0", 
  "Espanol": "Cómo utilizar ArchaeoSight 2.0", 
  "Deutsch": "Verwendung von ArchaeoSight 2.0", 
  "Italiano": "Come utilizzare ArchaeoSight 2.0"
};

const Map<String, String> projectCreation = {
  "English": "Project Creation", 
  "Espanol": "Creación de proyectos", 
  "Deutsch": "Projekterstellung", 
  "Italiano": "Creazione del progetto"
};

const Map<String, String> pxrfDataUpload = {
  "English": "pXRF Data Upload", 
  "Espanol": "Carga de datos de pXRF", 
  "Deutsch": "pXRF-Daten-Upload", 
  "Italiano": "Caricamento dati pXRF"
};

const Map<String, String> runningPredictions = {
  "English": "Running Predictions", 
  "Espanol": "Predicciones de carrera", 
  "Deutsch": "Laufprognosen", 
  "Italiano": "Previsioni sulla corsa"
};

const Map<String, String> step = {
  "English": "Step", 
  "Espanol": "Grado", 
  "Deutsch": "Stufe", 
  "Italiano": "Parte"
};

const Map<String, List<String>> helpText = {
  "English": [
    "From the projects page, click on the plus button to pull up a form where you'll fill out the required fields for a project.", 
    "Creating a project will take you to the project dashboard, which is where you can view and change project details and access the map, data, predictions, and settings associated with a project. To set layers and units for a project, navigate to the Site Map page.", 
    "Add layers to a project from the Site Map page. Each layer requires an associated image to be uploaded with it, and the corner points for a layer will correspond to the corners of the entire project site.", 
    "Additionally, add units for a site on the Site Map page. Units will require coordinates for each of their four corner points, as well as a sampling point interval which marks the distance between samples taken within that unit.", 
    "To view and add project data, navigate to the Sample Data page from the project dashboard. pXRF data can either be uploaded from a .csv file on your local device or from a pXRF device using AirDroid.", 
    "To upload data via AirDroid, click on the corresponding button, which will take you to the AirDroid Connections page. Click on the plus button in the lower right corner to add a connection, which will pull a form in which you'll enter the IP address and port number corresponding to the AirDroid app on your pXRF device.", 
    "Once you make a connection, you'll be able to view a list of your connections and an icon indicating the status of each (green means you're successfully connected and ready to upload data from your device). You can refresh a connection or click on a file icon to view the file system of your connected device, which will allow you to select the file you want to upload to the app.", 
    "Once you have at least one unit and one layer created for a project, you can assign your pXRF data files to locations within the project site. To do so, navigate back to the Sample Data page and click on the Assign Layers/Units button, which will allow you to select the unit and layer associated with that data file. Assigning data to a layer is necessary in order to run predictions on that layer.", 
    "To view and create predictions, navigate to the Predictions page from the project dashboard, which will display a list of predictions and their current status.", 
    "Click on the plus button to generate a new prediction. It will direct you to a form in which you'll input the name and description of the prediction, as well as the layer over which you want the prediction to run.", 
    "Once your prediction is complete, you can access its individual page, where you can view and edit its information and set the threshold for the lowest non-soil probability to display.", 
    "At the bottom of the predictions page, you can view a map displaying the output of the prediction job in the form of a heatmap projected over the image of the corresponding layer. The tabs will switch between the map view and a list of text-formatted prediction data."
  ],
  "Espanol": [
    "Desde la página de proyectos, haz clic en el botón de más para abrir un formulario en el que completarás los campos requeridos para un proyecto.", 
    "Al crear un proyecto, accederás al panel del proyecto, desde donde podrás consultar y modificar los detalles del mismo, así como acceder al mapa, los datos, las predicciones y la configuración asociados a dicho proyecto. Para establecer las capas y las unidades de un proyecto, dirígete a la página del mapa del sitio (Site Map).", 
    "Añade capas a un proyecto desde la página del mapa del sitio (Site Map). Para cada capa es necesario cargar una imagen asociada, y los puntos de las esquinas de la capa se corresponderán con las esquinas de todo el emplazamiento del proyecto.", 
    "Además, añada unidades para un sitio en la página del Mapa del Sitio. Las unidades requerirán las coordenadas de cada uno de sus cuatro puntos de esquina, así como un intervalo de puntos de muestreo, el cual indica la distancia entre las muestras tomadas dentro de dicha unidad.", 
    "Para ver y añadir datos del proyecto, dirígete a la página de datos de muestra (Sample Data) desde el panel del proyecto. Los datos de pXRF pueden cargarse desde un archivo .csv almacenado en tu dispositivo local o bien desde un equipo pXRF mediante AirDroid.", 
    "Para cargar datos a través de AirDroid, haga clic en el botón correspondiente; esto le llevará a la página de conexiones de AirDroid. Haga clic en el botón con el signo más (+) situado en la esquina inferior derecha para añadir una conexión; aparecerá un formulario en el que deberá introducir la dirección IP y el número de puerto correspondientes a la aplicación AirDroid en su dispositivo pXRF.", 
    "Una vez establecida una conexión, podrás ver una lista de tus conexiones, junto con un icono que indica el estado de cada una (el color verde significa que la conexión se ha realizado correctamente y que todo está listo para cargar datos desde tu dispositivo). Puedes actualizar una conexión o hacer clic en el icono de un archivo para acceder al sistema de archivos de tu dispositivo conectado; esto te permitirá seleccionar el archivo que deseas cargar en la aplicación.", 
    "Una vez que haya creado al menos una unidad y una capa para un proyecto, podrá asignar sus archivos de datos pXRF a ubicaciones dentro del sitio del proyecto. Para ello, regrese a la página de datos de muestras (Sample Data) y haga clic en el botón «Asignar capas/unidades» (Assign Layers/Units), lo que le permitirá seleccionar la unidad y la capa asociadas a dicho archivo de datos. Es necesario asignar los datos a una capa para poder realizar predicciones sobre ella.", 
    "Para ver y crear predicciones, accede a la página de Predicciones desde el panel del proyecto; allí verás una lista de predicciones y su estado actual.", 
    "Haz clic en el botón de más para generar una nueva predicción. Esto te llevará a un formulario en el que deberás introducir el nombre y la descripción de la predicción, así como la capa sobre la cual deseas ejecutarla.", 
    "Una vez completada tu predicción, puedes acceder a su página individual, donde podrás ver y editar su información, así como establecer el umbral para la probabilidad más baja —distinta de «suelo»— que se mostrará.", 
    "En la parte inferior de la página de predicciones, puedes ver un mapa que muestra el resultado del proceso de predicción en forma de mapa de calor, proyectado sobre la imagen de la capa correspondiente. Las pestañas permiten alternar entre la vista de mapa y una lista de datos de predicción en formato de texto."
  ],
  "Deutsch": [
    "Klicken Sie auf der Projektseite auf die Plus-Schaltfläche, um ein Formular aufzurufen, in dem Sie die für ein Projekt erforderlichen Felder ausfüllen können.", 
    "Nach dem Erstellen eines Projekts gelangen Sie zum Projekt-Dashboard. Dort können Sie Projektdetails einsehen und bearbeiten sowie auf die mit dem Projekt verknüpfte Karte, Daten, Vorhersagen und Einstellungen zugreifen. Um Ebenen und Einheiten für ein Projekt festzulegen, navigieren Sie zur Seite „Standortkarte“ (Site Map).", 
    "Fügen Sie auf der Seite „Lageplan“ (Site Map) Ebenen zu einem Projekt hinzu. Für jede Ebene muss ein zugehöriges Bild hochgeladen werden; die Eckpunkte der Ebene entsprechen dabei den Eckpunkten des gesamten Projektgeländes.", 
    "Fügen Sie zudem auf der Seite „Lageplan“ (Site Map) Einheiten für einen Standort hinzu. Für jede dieser Einheiten sind die Koordinaten ihrer vier Eckpunkte sowie ein Probenahmeintervall erforderlich; letzteres gibt den Abstand zwischen den innerhalb der Einheit entnommenen Proben an.", 
    "Um Projektdaten einzusehen oder hinzuzufügen, navigieren Sie vom Projekt-Dashboard aus zur Seite „Probedaten“ (Sample Data). pXRF-Daten können entweder über eine .csv-Datei von Ihrem lokalen Gerät oder mithilfe von AirDroid von einem pXRF-Gerät hochgeladen werden.", 
    "Um Daten über AirDroid hochzuladen, klicken Sie auf die entsprechende Schaltfläche; Sie gelangen dadurch zur AirDroid-Verbindungsseite. Klicken Sie unten rechts auf das Plus-Symbol, um eine Verbindung hinzuzufügen. Es öffnet sich daraufhin ein Formular, in das Sie die IP-Adresse und die Portnummer eingeben, die in der AirDroid-App auf Ihrem pXRF-Gerät angezeigt werden.", 
    "Sobald eine Verbindung hergestellt ist, können Sie eine Liste Ihrer Verbindungen einsehen. Ein Symbol zeigt dabei den jeweiligen Status an (Grün bedeutet, dass die Verbindung erfolgreich hergestellt wurde und Sie bereit sind, Daten von Ihrem Gerät hochzuladen). Sie können eine Verbindung aktualisieren oder auf ein Dateisymbol klicken, um das Dateisystem des verbundenen Geräts anzuzeigen; so können Sie die Datei auswählen, die Sie in die App hochladen möchten.", 
    "Sobald Sie für ein Projekt mindestens eine Einheit und eine Schicht erstellt haben, können Sie Ihre pXRF-Datendateien bestimmten Positionen innerhalb des Projektgeländes zuweisen. Navigieren Sie hierfür zurück zur Seite „Probendaten“ (Sample Data) und klicken Sie auf die Schaltfläche „Schichten/Einheiten zuweisen“ (Assign Layers/Units). Dort können Sie die Einheit und die Schicht auswählen, die der jeweiligen Datendatei zugeordnet werden sollen. Die Zuweisung von Daten zu einer Schicht ist erforderlich, um Vorhersagen für diese Schicht durchführen zu können.", 
    "Um Vorhersagen einzusehen und zu erstellen, navigieren Sie vom Projekt-Dashboard aus zur Seite „Vorhersagen“; dort wird eine Liste der Vorhersagen sowie deren aktueller Status angezeigt.", 
    "Klicken Sie auf die Plus-Schaltfläche, um eine neue Vorhersage zu erstellen. Sie gelangen daraufhin zu einem Formular, in dem Sie den Namen und die Beschreibung der Vorhersage sowie die Ebene, auf der die Vorhersage ausgeführt werden soll, eingeben können.", 
    "Sobald Ihre Vorhersage fertiggestellt ist, können Sie auf die zugehörige Seite zugreifen; dort lassen sich die Informationen einsehen und bearbeiten sowie der Schwellenwert für die niedrigste anzuzeigende Wahrscheinlichkeit (für „Nicht-Boden“) festlegen.", 
    "Am unteren Rand der Vorhersageseite können Sie eine Karte einsehen, die das Ergebnis des Vorhersagevorgangs in Form einer Heatmap darstellt, welche über das Bild der entsprechenden Ebene gelegt wird. Über die Registerkarten lässt sich zwischen der Kartenansicht und einer Liste der Vorhersagedaten im Textformat wechseln."],
  "Italiano": [
    "Dalla pagina dei progetti, fai clic sul pulsante più per visualizzare un modulo in cui inserire i campi richiesti per un progetto.", 
    "La creazione di un progetto ti porterà alla dashboard del progetto, da cui potrai visualizzare e modificare i dettagli del progetto e accedere alla mappa, ai dati, alle previsioni e alle impostazioni a esso associati. Per configurare i livelli e le unità di misura di un progetto, accedi alla pagina Mappa del sito (Site Map).", 
    "Aggiungi livelli a un progetto dalla pagina Mappa del sito (Site Map). Per ogni livello è necessario caricare un'immagine associata; i punti d'angolo del livello corrisponderanno agli angoli dell'intera area del progetto.", 
    "Inoltre, aggiungi delle unità per un sito nella pagina Mappa del sito (Site Map). Per ciascuna unità sarà necessario specificare le coordinate dei quattro punti d'angolo, nonché un intervallo di campionamento, che indica la distanza tra i campioni prelevati all'interno di tale unità.", 
    "Per visualizzare e aggiungere dati di progetto, accedi alla pagina \"Dati campione\" (Sample Data) dalla dashboard del progetto. I dati pXRF possono essere caricati da un file .csv presente sul tuo dispositivo locale oppure da un dispositivo pXRF tramite AirDroid.", 
    "Per caricare i dati tramite AirDroid, fai clic sul pulsante corrispondente; verrai reindirizzato alla pagina delle connessioni di AirDroid. Clicca sul pulsante con il simbolo \"+\" nell'angolo in basso a destra per aggiungere una connessione: si aprirà un modulo in cui dovrai inserire l'indirizzo IP e il numero di porta corrispondenti all'app AirDroid presente sul tuo dispositivo pXRF.", 
    "Una volta stabilita una connessione, potrai visualizzare l'elenco dei tuoi collegamenti, ciascuno accompagnato da un'icona che ne indica lo stato (il colore verde segnala che la connessione è attiva e che è possibile caricare dati dal proprio dispositivo). Puoi aggiornare una connessione oppure fare clic sull'icona di un file per accedere al file system del dispositivo collegato; in questo modo, potrai selezionare il file che desideri caricare nell'app.", 
    "Una volta creata almeno un'unità e un livello per un progetto, è possibile assegnare i file di dati pXRF a specifiche posizioni all'interno dell'area del progetto. Per farlo, torna alla pagina dei dati dei campioni (Sample Data) e clicca sul pulsante \"Assign Layers/Units\" (Assegna livelli/unità); questo ti consentirà di selezionare l'unità e il livello associati a quel file di dati. L'assegnazione dei dati a un livello è un'operazione necessaria per poter eseguire previsioni su tale livello.", 
    "Per visualizzare e creare previsioni, accedi alla pagina Previsioni dalla dashboard del progetto; qui troverai un elenco delle previsioni e il loro stato attuale.", 
    "Clicca sul pulsante più per generare una nuova previsione. Verrai reindirizzato a un modulo in cui potrai inserire il nome e la descrizione della previsione, nonché il livello su cui desideri che la previsione venga eseguita.", 
    "Una volta completata la previsione, potrai accedere alla sua pagina dedicata, dove sarà possibile visualizzare e modificare le relative informazioni, nonché impostare la soglia per la probabilità minima (relativa a elementi non costituiti da suolo) da visualizzare.", 
    "In fondo alla pagina delle previsioni è possibile visualizzare una mappa che mostra l'esito dell'operazione di previsione sotto forma di mappa di calore, sovrapposta all'immagine del relativo livello. Le schede consentono di passare dalla visualizzazione su mappa a un elenco di dati di previsione in formato testuale."
  ]
};

/* ============================== Projects Page ============================= */
const Map<String, String> southern = {
  "English": "Southern", 
  "Espanol": "Sureño", 
  "Deutsch": "Südlich", 
  "Italiano": "Meridionale"
};

const Map<String, List<String>> hemispheres = {
  "English": ["Southern", "Northern"], 
  "Espanol": ["Sureño", "Norteño"], 
  "Deutsch": ["Südlich", "Nördlich"], 
  "Italiano": ["Meridionale", "Settentrionale"]
};

const Map<String, String> projectName = {
  "English": "Enter project name:", 
  "Espanol": "Introduce el nombre del proyecto:", 
  "Deutsch": "Projektnamen eingeben:", 
  "Italiano": "Inserisci il nome del progetto:"
};

const Map<String, String> nameValidate = {
  "English": "Please enter a name for the project.", 
  "Espanol": "Por favor, introduce un nombre para el proyecto.", 
  "Deutsch": "Bitte geben Sie einen Namen für das Projekt ein.", 
  "Italiano": "Inserisci un nome per il progetto."
};

const Map<String, String> projectDescription = {
  "English": "Enter project description:", 
  "Espanol": "Introduce la descripción del proyecto:", 
  "Deutsch": "Projektbeschreibung eingeben:", 
  "Italiano": "Inserisci la descrizione del progetto:"
};

const Map<String, String> utmSelect = {
  "English": "Select UTM Zone:", 
  "Espanol": "Seleccionar zona UTM:", 
  "Deutsch": "UTM-Zone auswählen:", 
  "Italiano": "Seleziona zona UTM:"
};

const Map<String, String> hemisphereSelect = {
  "English": "Select hemisphere:", 
  "Espanol": "Selecciona el hemisferio:", 
  "Deutsch": "Halbkugel auswählen:", 
  "Italiano": "Seleziona l'emisfero:"
};

const Map<String, String> coords = {
  "English": "Enter coordinates for each corner of the project site.", 
  "Espanol": "Introduce las coordenadas de cada esquina del emplazamiento del "
  "proyecto.", 
  "Deutsch": "Geben Sie die Koordinaten für jede Ecke des Projektgeländes ein.", 
  "Italiano": "Inserisci le coordinate per ciascun angolo dell'area di "
  "progetto."
};

const Map<String, String> topLeftEast = {
  "English": "Top-left easting:", 
  "Espanol": "Coordenada este superior izquierda:", 
  "Deutsch": "Rechtswert oben links:", 
  "Italiano": "Coordinata est in alto a sinistra:"
};

const Map<String, String> tLEValid = {
  "English": "Please enter the top-left easting.", 
  "Espanol": "Por favor, introduzca la dirección este superior izquierda.", 
  "Deutsch": "Bitte geben Sie den Ostwert oben links ein.", 
  "Italiano": "Si prega di inserire l'angolo in alto a sinistra."
};

const Map<String, String> topLeftNorth = {
  "English": "Top-left northing:", 
  "Espanol": "Coordenada norte superior izquierda:", 
  "Deutsch": "Nordwert oben links:", 
  "Italiano": "Coordinata nord in alto a sinistra:"
};

const Map<String, String> tLNValid = {
  "English": "Please enter the top-left northing.", 
  "Espanol": "Por favor, introduzca la dirección norte superior izquierda.", 
  "Deutsch": "Bitte geben Sie den Nordwert für die Position oben links ein.", 
  "Italiano": "Si prega di inserire la coordinata nord in alto a sinistra."
};

const Map<String, String> topRightEast = {
  "English": "Top-right easting:", 
  "Espanol": "Coordenada este superior derecha:", 
  "Deutsch": "Rechtswert oben rechts:", 
  "Italiano": "Coordinata est in alto a destra:"
};

const Map<String, String> tREValid = {
  "English": "Please enter the top-right easting.", 
  "Espanol": "Por favor, introduzca la dirección este en la esquina superior derecha.", 
  "Deutsch": "Bitte geben Sie den Ostwert oben rechts ein.", 
  "Italiano": "Si prega di entrare dall'angolo in alto a destra."
};

const Map<String, String> topRightNorth = {
  "English": "Top-right northing:", 
  "Espanol": "Coordenada norte superior derecha:", 
  "Deutsch": "Nordwert oben rechts:", 
  "Italiano": "Coordinata nord in alto a destra:"
};

const Map<String, String> tRNValid = {
  "English": "Please enter the top-right northing.", 
  "Espanol": "Por favor, introduzca la coordenada norte del extremo superior derecho.", 
  "Deutsch": "Bitte geben Sie den Nordwert für die rechte obere Ecke ein.", 
  "Italiano": "Si prega di inserire la coordinata nord in alto a destra."
};

const Map<String, String> bottomLeftEast = {
  "English": "Bottom-left easting:", 
  "Espanol": "Coordenada este inferior izquierda:", 
  "Deutsch": "Rechtswert unten links:", 
  "Italiano": "Coordinata est in basso a sinistra:"
};

const Map<String, String> bLEValid = {
  "English": "Please enter the bottom-left easting.", 
  "Espanol": "Por favor, introduzca la dirección este en la esquina inferior izquierda.", 
  "Deutsch": "Bitte geben Sie den Ostwert unten links ein.", 
  "Italiano": "Si prega di entrare dall'ingresso in basso a sinistra."
};

const Map<String, String> bottomLeftNorth = {
  "English": "Bottom-left northing:", 
  "Espanol": "Coordenada norte inferior izquierda:", 
  "Deutsch": "Nordwert unten links:", 
  "Italiano": "Coordinata nord in basso a sinistra:"
};

const Map<String, String> bLNValid = {
  "English": "Please enter the bottom-left northing.", 
  "Espanol": "Por favor, introduzca la coordenada norte de la esquina inferior izquierda.", 
  "Deutsch": "Bitte geben Sie den Nordwert für den Bereich unten links ein.", 
  "Italiano": "Si prega di inserire la coordinata nord in basso a sinistra."
};

const Map<String, String> bottomRightEast = {
  "English": "Bottom-right easting:", 
  "Espanol": "Coordenada este inferior derecha:", 
  "Deutsch": "Rechtswert unten rechts:", 
  "Italiano": "Coordinata est in basso a destra:"
};

const Map<String, String> bREValid = {
  "English": "Please enter the bottom-right easting.", 
  "Espanol": "Por favor, introduzca la dirección este en la esquina inferior derecha.", 
  "Deutsch": "Bitte geben Sie den Ostwert unten rechts ein.", 
  "Italiano": "Si prega di entrare nell'angolo in basso a destra."
};

const Map<String, String> bottomRightNorth = {
  "English": "Bottom-right northing:", 
  "Espanol": "Coordenada norte inferior derecha:", 
  "Deutsch": "Nordwert unten rechts:", 
  "Italiano": "Coordinata nord in basso a destra:"
};

const Map<String, String> bRNValid = {
  "English": "Please enter the bottom-right northing.", 
  "Espanol": "Por favor, introduzca la coordenada norte de la esquina inferior derecha.", 
  "Deutsch": "Bitte geben Sie den Nordwert für den Bereich unten rechts ein.", 
  "Italiano": "Si prega di inserire la coordinata nord in basso a destra."
};

const Map<String, String> createProject = {
  "English": "Create Project", 
  "Espanol": "Crear proyecto", 
  "Deutsch": "Projekt erstellen", 
  "Italiano": "Crea Progetto"
};

const Map<String, String> cancel = {
  "English": "Cancel", 
  "Espanol": "Cancelar", 
  "Deutsch": "Stornieren", 
  "Italiano": "Cancellare"
};

const Map<String, String> projects = {
  "English": "Projects", 
  "Espanol": "Proyectos", 
  "Deutsch": "Projekte", 
  "Italiano": "Progetti"
};

const Map<String, String> loadingData = {
  "English": "Loading data . . .", 
  "Espanol": "Cargando datos . . .", 
  "Deutsch": "Daten werden geladen . . .", 
  "Italiano": "Caricamento dati . . ."};

const Map<String, String> noProjects = {
  "English": "No projects to show. Create one with the button above!", 
  "Espanol": "No hay proyectos que mostrar. ¡Crea uno con el botón de arriba!", 
  "Deutsch": "Es sind keine Projekte vorhanden. Erstelle eines über die "
  "Schaltfläche oben!", 
  "Italiano": "Nessun progetto da mostrare. Creane uno usando il pulsante qui "
  "sopra!"
};

const Map<String, String> noImage = {
  "English": "No image added to this project yet!", 
  "Espanol": "¡Aún no se ha añadido ninguna imagen a este proyecto!", 
  "Deutsch": "Diesem Projekt wurde noch kein Bild hinzugefügt!", 
  "Italiano": "Ancora nessuna immagine aggiunta a questo progetto!"
};

const Map<String, String> createdAt = {
  "English": "Created At", 
  "Espanol": "Creado El", 
  "Deutsch": "Erstellt Am", 
  "Italiano": "Creato Il"
};

const Map<String, String> lastModified = {
  "English": "Last Modified", 
  "Espanol": "Última Modificación", 
  "Deutsch": "Zuletzt Geändert", 
  "Italiano": "Ultima Modifica"
};

const Map<String, String> numLayers = {
  "English": "Number of Layers", 
  "Espanol": "Número de Capas", 
  "Deutsch": "Anzahl der Schichten", 
  "Italiano": "Numero di Strati"
};

const Map<String, String> numUnits = {
  "English": "Number of Units", 
  "Espanol": "Número de Unidades", 
  "Deutsch": "Anzahl der Einheiten", 
  "Italiano": "Numero di Unità"
};

const Map<String, String> numPredictions = {
  "English": "Number of Predictions", 
  "Espanol": "Número de Predicciones", 
  "Deutsch": "Anzahl der Vorhersagen", 
  "Italiano": "Numero di Previsioni"
};

/* ============================== Project Dashboard ========================= */

const Map<String, String> newName = {
  "English": "Enter new project name:", 
  "Espanol": "Introduce el nombre del nuevo proyecto:", 
  "Deutsch": "Neuen Projektnamen eingeben:", 
  "Italiano": "Inserisci il nome del nuovo progetto:"
};

const Map<String, String> newNameValid = {
  "English": "Please enter a value for the new name.", 
  "Espanol": "Por favor, introduce un valor para el nuevo nombre.", 
  "Deutsch": "Bitte geben Sie einen Wert für den neuen Namen ein.", 
  "Italiano": "Inserisci un valore per il nuovo nome."
};

const Map<String, String> submit = {
  "English": "Submit", 
  "Espanol": "Entregar", 
  "Deutsch": "Einreichen", 
  "Italiano": "Invia"
};

const Map<String, String> siteMap = {
  "English": "Site Map", 
  "Espanol": "Mapa del Sitio", 
  "Deutsch": "Seitenübersicht", 
  "Italiano": "Mappa del Sito"
};

const Map<String, String> dataSpecs = {
  "English": "Data Specs", 
  "Espanol": "Especificaciones de Datos", 
  "Deutsch": "Datenspezifikationen", 
  "Italiano": "Specifiche dei Dati"
};

const Map<String, String> predictions = {
  "English": "Predictions", 
  "Espanol": "Predicciones", 
  "Deutsch": "Vorhersagen", 
  "Italiano": "Previsioni"
};

const Map<String, String> projectSettings = {
  "English": "Project Settings", 
  "Deutsch": "Projekteinstellungen", 
  "Espanol": "Configuración del Proyecto", 
  "Italiano": "Impostazioni del Progetto"
};

/* ============================== Project Settings ========================== */

const Map<String, String> deleteConfirm = {
  "English": "Are you sure you want to delete this project? All associated project data (e.g. layers, units, pXRF sample data, and predictions) will also be deleted from the app.", 
  "Espanol": "¿Estás seguro de que quieres eliminar este proyecto? Todos los datos asociados al proyecto (por ejemplo, capas, unidades, datos de muestras de pXRF y predicciones) también se eliminarán de la aplicación.", 
  "Deutsch": "Sind Sie sicher, dass Sie dieses Projekt löschen möchten? Alle zugehörigen Projektdaten (z. B. Schichten, Einheiten, pXRF-Proben-Daten sowie Vorhersagen) werden ebenfalls aus der App gelöscht.", 
  "Italiano": "Sei sicuro di voler eliminare questo progetto? Tutti i dati associati al progetto (ad esempio layer, unità, dati dei campioni pXRF e previsioni) verranno anch'essi eliminati dall'app."
};

const Map<String, String> confirm = {
  "English": "Confirm Deletion", 
  "Espanol": "Confirmar Eliminación", 
  "Deutsch": "Löschung Bestätigen", 
  "Italiano": "Conferma Eliminazione"
};

const Map<String, String> newDescription = {
  "English": "Enter new description:", 
  "Espanol": "Introduce una nueva descripción:", 
  "Deutsch": "Neue Beschreibung eingeben:", 
  "Italiano": "Inserisci una nuova descrizione:"
};

const Map<String, String> newDescriptionValid = {
  "English": "Please enter a value for the new description.", 
  "Espanol": "Por favor, introduce un valor para la nueva descripción.", 
  "Deutsch": "Bitte geben Sie einen Wert für die neue Beschreibung ein.", 
  "Italiano": "Inserisci un valore per la nuova descrizione."
};

const Map<String, String> changeDescription = {
  "English": "Change Project Description", 
  "Espanol": "Descripción del Proyecto de Cambio", 
  "Deutsch": "Projektbeschreibung ändern", 
  "Italiano": "Modifica la Descrizione del Progetto"
};

const Map<String, String> deleteProject = {
  "English": "Delete Project", 
  "Espanol": "Eliminar Proyecto", 
  "Deutsch": "Projekt löschen", 
  "Italiano": "Elimina Progetto"
};

/* ============================== Site Map Page ============================= */

const Map<String, String> units = {
  "English": "Units", 
  "Espanol": "Unidades", 
  "Deutsch": "Einheiten", 
  "Italiano": "Unità"
};

const Map<String, String> layers = {
  "English": "Layers", 
  "Espanol": "Capas", 
  "Deutsch": "Ebenen", 
  "Italiano": "Livelli"
};

const Map<String, String> unitName = {
  "English": "Enter unit name:", 
  "Espanol": "Introduce el nombre de la unidad:", 
  "Deutsch": "Einheitsnamen eingeben:", 
  "Italiano": "Inserisci il nome dell'unità:"
};
const Map<String, String> unitNameValid = {
  "English": "Please enter a name for the unit.", 
  "Espanol": "Por favor, introduce un nombre para la unidad.", 
  "Deutsch": "Bitte geben Sie einen Namen für die Einheit ein.", 
  "Italiano": "Inserisci un nome per l'unità."
};

const Map<String, String> unitDescription = {
  "English": "Enter unit description:", 
  "Espanol": "Introduce la descripción de la unidad:", 
  "Deutsch": "Einheitsbeschreibung eingeben:", 
  "Italiano": "Inserisci la descrizione dell'unità:"
};

const Map<String, String> pointInterval = {
  "English": "Enter unit point interval in cm:", 
  "Espanol": "Ingrese el intervalo de puntos de la unidad en cm:", 
  "Deutsch": "Einheiten-Punktabstand in cm eingeben:", 
  "Italiano": "Inserire l'intervallo tra i punti dell'unità in cm:"
};

const Map<String, String> intervalValid = {
  "English": "Please enter a point interval for the unit.", 
  "Espanol": "Por favor, introduzca un intervalo de puntos para la unidad.", 
  "Deutsch": "Bitte geben Sie ein Punkteintervall für die Einheit ein.", 
  "Italiano": "Inserisci un intervallo di punti per l'unità."
};

const Map<String, String> createUnit = {
  "English": "Create Unit", 
  "Espanol": "Crear Unidad", 
  "Deutsch": "Einheit Erstellen", 
  "Italiano": "Crea Unità"
};

const Map<String, String> pointIntervalCm = {
  "English": "Unit Point Interval (cm):", 
  "Espanol": "Intervalo entre Puntos (cm):", 
  "Deutsch": "Einheiten-Intervall (cm):", 
  "Italiano": "Intervallo tra i Punti (cm):"
};

const Map<String, String> submitEdits = {
  "English": "Submit Edits", 
  "Espanol": "Enviar Modificaciones", 
  "Deutsch": "Änderungen Einreichen", 
  "Italiano": "Invia Modifiche"
};

const Map<String, String> deleteUnitConfirm = {
  "English": "Are you sure you want to delete this unit?", 
  "Espanol": "¿Estás seguro de que quieres eliminar esta unidad?", 
  "Deutsch": "Sind Sie sicher, dass Sie diese Einheit löschen möchten?", 
  "Italiano": "Sei sicuro di voler eliminare questa unità?"
};

const Map<String, String> name = {
  "English": "Name", 
  "Espanol": "Nombre", 
  "Deutsch": "Name", 
  "Italiano": "Nome"
};

const Map<String, String> description = {
  "English": "Description", 
  "Espanol": "Descripción", 
  "Deutsch": "Beschreibung", 
  "Italiano": "Descrizione"
};

const Map<String, String> area = {
  "English": "Area (cm²)", 
  "Espanol": "Área (cm²)", 
  "Deutsch": "Fläche (cm²)", 
  "Italiano": "Area (cm²):"
};

const Map<String, String> layerName = {
  "English": "Enter layer name:", 
  "Espanol": "Introduce el nombre de la capa:", 
  "Deutsch": "Ebenennamen eingeben:", 
  "Italiano": "Inserisci il nome del livello:"
};

const Map<String, String> layerNameValid = {
  "English": "Please enter a name for the layer.", 
  "Espanol": "Por favor, introduce un nombre para la capa.", 
  "Deutsch": "Bitte geben Sie einen Namen für die Ebene ein.", 
  "Italiano": "Inserisci un nome per il livello."
};

const Map<String, String> layerDescription = {
  "English": "Enter layer description:", 
  "Espanol": "Introduce la descripción de la capa:", 
  "Deutsch": "Ebenenbeschreibung eingeben:", 
  "Italiano": "Inserisci la descrizione del livello:"
};

const Map<String, String> layerImage = {
  "English": "Enter layer image name:", 
  "Espanol": "Introduce el nombre de la imagen de la capa:", 
  "Deutsch": "Ebenenbildnamen eingeben:", 
  "Italiano": "Inserisci il nome dell'immagine del livello:"
};

const Map<String, String> uploadImage = {
  "English": "Upload layer image:", 
  "Espanol": "Subir imagen de capa:", 
  "Deutsch": "Ebenenbild hochladen:", 
  "Italiano": "Carica immagine del livello:"
};

const Map<String, String> createLayer = {
  "English": "Create Layer", 
  "Espanol": "Crear Capa", 
  "Deutsch": "Ebene Erstellen", 
  "Italiano": "Crea Livello"
};

const Map<String, String> deleteLayer = {
  "English": "Are you sure you want to delete this layer? (Warning: The attached image will also be deleted from this app.)", 
  "Espanol": "¿Seguro que quieres eliminar esta capa? (Advertencia: la imagen adjunta también se eliminará de esta aplicación).", 
  "Deutsch": "Sind Sie sicher, dass Sie diese Ebene löschen möchten? (Warnung: Das zugehörige Bild wird ebenfalls aus dieser App gelöscht.)", 
  "Italiano": "Sei sicuro di voler eliminare questo livello? (Attenzione: anche l'immagine allegata verrà eliminata da questa app.)"
};

const Map<String, String> noLayers = {
  "English": "No layers created yet!", 
  "Espanol": "¡Aún no se han creado capas!", 
  "Deutsch": "Noch keine Ebenen erstellt!", 
  "Italiano": "Ancora nessun livello creato!"
};

const Map<String, String> error = {
  "English": "Error fetching layer image.", 
  "Espanol": "Error al obtener la imagen de la capa.", 
  "Deutsch": "Fehler beim Abrufen des Layer-Bildes.", 
  "Italiano": "Errore durante il recupero dell'immagine del livello."
};

const Map<String, String> loading = {
  "English": "Loading image . . .", 
  "Espanol": "Cargando imagen . . .", 
  "Deutsch": "Bild wird geladen . . .", 
  "Italiano": "Caricamento immagine . . ."
};

/* ============================== Layers Page =============================== */

const Map<String, String> newLayerName = {
  "English": "Enter new name:", 
  "Espanol": "Introduce un nombre nuevo:", 
  "Deutsch": "Neuen Namen eingeben:", 
  "Italiano": "Inserisci il nuovo nome:"
};

const Map<String, String> newLayerNameValid = {
  "English": "Please enter a value for the new name.", 
  "Espanol": "Por favor, introduce un valor para el nuevo nombre.", 
  "Deutsch": "Bitte geben Sie einen Wert für den neuen Namen ein.", 
  "Italiano": "Inserisci un valore per il nuovo nome."
};

const Map<String, String> newLayerDescription = {
  "English": "Enter new description:", 
  "Espanol": "Introduce una nueva descripción:", 
  "Deutsch": "Neue Beschreibung eingeben:", 
  "Italiano": "Inserisci una nuova descrizione:"
};

const Map<String, String> newLayerDescriptionValid = {
  "English": "Please enter a value for the new description.", 
  "Espanol": "Por favor, introduce un valor para la nueva descripción.", 
  "Deutsch": "Bitte geben Sie einen Wert für die neue Beschreibung ein.", 
  "Italiano": "Inserisci un valore per la nuova descrizione."
};

const Map<String, String> imageWarning = {
  "English": "Warning: this will delete your previous image!", 
  "Espanol": "Advertencia: ¡esto eliminará tu imagen anterior!", 
  "Deutsch": "Warnung: Dies löscht dein vorheriges Bild!", 
  "Italiano": "Attenzione: questo eliminerà la tua immagine precedente!"
};

const Map<String, String> notAssigned = {
  "English": "No data assigned to this layer as of yet!", 
  "Espanol": "¡Aún no hay datos asignados a esta capa!", 
  "Deutsch": "Dieser Ebene sind bisher noch keine Daten zugewiesen!", 
  "Italiano": "A questo livello non sono ancora stati assegnati dati!"
};

const Map<String, String> changeLayerName = {
  "English": "Change Name", 
  "Espanol": "Cambiar Nombre", 
  "Deutsch": "Namen ändern", 
  "Italiano": "Cambia Nome"
};

const Map<String, String> changeLayerDescription = {
  "English": "Change Description", 
  "Espanol": "Descripción del Cambio", 
  "Deutsch": "Änderungsbeschreibung", 
  "Italiano": "Descrizione della Modifica"
};

const Map<String, String> changeImage = {
  "English": "Change Image", 
  "Espanol": "Cambiar Imagen", 
  "Deutsch": "Bild ändern", 
  "Italiano": "Cambia Immagine"
};

const Map<String, String> predictionJobs = {
  "English": "Prediction Jobs", 
  "Espanol": "Trabajos de Predicción", 
  "Deutsch": "Jobs im Bereich Vorhersagen", 
  "Italiano": "Lavori di Previsione"
};

const Map<String, String> noJobs = {
  "English": "No prediction jobs have been run on this layer yet!", 
  "Espanol": "¡Todavía no se han ejecutado tareas de predicción en esta capa!", 
  "Deutsch": "Auf dieser Ebene wurden bisher noch keine Vorhersage-Jobs ausgeführt!", 
  "Italiano": "Su questo livello non è ancora stato eseguito alcun job di previsione!"
};

const Map<String, String> status = {
  "English": "Status", 
  "Espanol": "Estado", 
  "Deutsch": "Status", 
  "Italiano": "Stato"
};

/* ============================== Data Specs Page =========================== */

const Map<String, String> fileName = {
  "English": "Enter file name:", 
  "Espanol": "Introduce el nombre del archivo:", 
  "Deutsch": "Dateinamen eingeben:", 
  "Italiano": "Inserisci il nome del file:"
};

const Map<String, String> fileDescription = {
  "English": "Enter file description:", 
  "Espanol": "Introduce la descripción del archivo:", 
  "Deutsch": "Dateibeschreibung eingeben:", 
  "Italiano": "Inserisci la descrizione del file:"
};

const Map<String, String> uploadFile = {
  "English": "Upload File", 
  "Espanol": "Subir Archivo", 
  "Deutsch": "Datei Hochladen", 
  "Italiano": "Carica File"
};

const Map<String, String> cantAssign = {
  "English": "Project must contain at least one layer and one unit before data can be assigned to a location.", 
  "Espanol": "El proyecto debe contener al menos una capa y una unidad antes de que se puedan asignar datos a una ubicación.", 
  "Deutsch": "Ein Projekt muss mindestens eine Ebene und eine Einheit enthalten, bevor Daten einem Standort zugewiesen werden können.", 
  "Italiano": "Il progetto deve contenere almeno un livello e un'unità prima che sia possibile assegnare dei dati a una posizione."
};

const Map<String, String> returnData = {
  "English": "Return to data specs page", 
  "Espanol": "Volver a la página de especificaciones de datos", 
  "Deutsch": "Zurück zur Seite mit den Datenspezifikationen", 
  "Italiano": "Torna alla pagina delle specifiche dei dati"
};

const Map<String, String> setLayer = {
  "English": "Set Layer:", 
  "Espanol": "Establecer Capa:", 
  "Deutsch": "Ebene Festlegen:", 
  "Italiano": "Imposta Livello:"
};

const Map<String, String> setUnit = {
  "English": "Set Unit:", 
  "Espanol": "Unidad Establecida:", 
  "Deutsch": "Einheit Festlegen:", 
  "Italiano": "Imposta Unità:"
};

const Map<String, String> submitAssign = {
  "English": "Submit Assignment", 
  "Espanol": "Enviar Tarea", 
  "Deutsch": "Aufgabe Einreichen", 
  "Italiano": "Invia Compito"
};

const Map<String, String> noAssignments = {
  "English": "This data spec is currently not assigned to any layers or units.", 
  "Espanol": "Esta especificación de datos no está asignada actualmente a ninguna capa ni unidad.", 
  "Deutsch": "Diese Datenspezifikation ist derzeit keinen Ebenen oder Einheiten zugewiesen.", 
  "Italiano": "Questa specifica dei dati non è attualmente assegnata ad alcun livello o unità."
};

const Map<String, String> confirmUnassign = {
  "English": "Are you sure you want to unassign this data spec? You will not be able to run predictions on this data until it is assigned to a layer and a unit.", 
  "Espanol": "¿Estás seguro de que deseas desasignar esta especificación de datos? No podrás realizar predicciones con estos datos hasta que se asignen a una capa y a una unidad.", 
  "Deutsch": "Sind Sie sicher, dass Sie diese Datenspezifikation aufheben möchten? Sie werden keine Vorhersagen für diese Daten ausführen können, solange sie nicht einer Ebene und einer Einheit zugewiesen sind.", 
  "Italiano": "Sei sicuro di voler rimuovere l'assegnazione di questa specifica dati? Non sarà possibile eseguire previsioni su questi dati finché non verranno assegnati a un livello e a un'unità."
};

const Map<String, String> confUnassignButton = {
  "English": "Confirm Unassignment", 
  "Espanol": "Confirmar desasignación", 
  "Deutsch": "Zuweisung aufheben bestätigen", 
  "Italiano": "Conferma revoca assegnazione"
};

const Map<String, String> dataName = {
  "English": "Data File Name:", 
  "Espanol": "Nombre del archivo de datos:", 
  "Deutsch": "Dateiname:", 
  "Italiano": "Nome del file dati:"
};

const Map<String, String> dataDescription = {
  "English": "Data File Description:", 
  "Espanol": "Descripción del archivo de datos:", 
  "Deutsch": "Beschreibung der Datendatei:", 
  "Italiano": "Descrizione del file dati:"
};

const Map<String, String> confirmDeleteData = {
  "English": "Are you sure you want to remove this data file?", 
  "Espanol": "¿Estás seguro de que quieres eliminar este archivo de datos?", 
  "Deutsch": "Sind Sie sicher, dass Sie diese Datendatei entfernen möchten?", 
  "Italiano": "Sei sicuro di voler rimuovere questo file di dati?"
};

const Map<String, String> loadingFile = {
  "English": "Loading file . . .", 
  "Espanol": "Cargando archivo . . .", 
  "Deutsch": "Datei wird geladen . . .", 
  "Italiano": "Caricamento file . . ."
};

const Map<String, String> fileLoadFailed = {
  "English": "File failed to upload!", 
  "Espanol": "¡No se pudo subir el archivo!", 
  "Deutsch": "Datei-Upload fehlgeschlagen!", 
  "Italiano": "Caricamento del file non riuscito!"
};

const Map<String, String> size = {
  "English": "Size (Bytes)", 
  "Espanol": "Tamaño (bytes)", 
  "Deutsch": "Größe (Bytes)", 
  "Italiano": "Dimensioni (byte)"
};

const Map<String, String> numPoints = {
  "English": "Number of Points", 
  "Espanol": "Número de puntos", 
  "Deutsch": "Anzahl der Punkte", 
  "Italiano": "Numero di punti"
};

const Map<String, String> assignedLayer = {
  "English": "Assigned Layer", 
  "Espanol": "Capa asignada", 
  "Deutsch": "Zugewiesene Ebene", 
  "Italiano": "Livello assegnato"
};

const Map<String, String> assignedUnit = {
  "English": "Assigned Unit", 
  "Espanol": "Unidad asignada", 
  "Deutsch": "Zugewiesene Einheit", 
  "Italiano": "Unità assegnata"
};

const Map<String, String> errorFetchingData = {
  "English": "Error fetching file contents.", 
  "Espanol": "Error al obtener el contenido del archivo.", 
  "Deutsch": "Fehler beim Abrufen des Dateiinhalts.", 
  "Italiano": "Errore durante il recupero del contenuto del file."
};

const Map<String, String> emptyFile = {
  "English": "File is empty.", 
  "Espanol": "El archivo está vacío.", 
  "Deutsch": "Datei ist leer.", 
  "Italiano": "Il file è vuoto."
};

/* ============================== Connections Page ========================== */

const Map<String, String> refreshConnections = {
  "English": "Refresh connections", 
  "Espanol": "Actualizar conexiones", 
  "Deutsch": "Verbindungen aktualisieren", 
  "Italiano": "Aggiorna le connessioni"
};

const Map<String, String> addConnection = {
  "English": "Add connection", 
  "Espanol": "Añadir conexión", 
  "Deutsch": "Verbindung hinzufügen", 
  "Italiano": "Aggiungi collegamento"
};

const Map<String, String> airdroidConnections = {
  "English": "AirDroid Connections", 
  "Espanol": "Conexiones de AirDroid", 
  "Deutsch": "AirDroid-Verbindungen", 
  "Italiano": "Connessioni AirDroid"
};

const Map<String, String> errorConnections = {
  "English": "Error occurred fetching your connections.", 
  "Espanol": "Se produjo un error al recuperar tus conexiones.", 
  "Deutsch": "Beim Abrufen Ihrer Verbindungen ist ein Fehler aufgetreten.", 
  "Italiano": "Si è verificato un errore durante il recupero dei tuoi collegamenti."
};

const Map<String, String> openFiles = {
  "English": "Open Filesystem", 
  "Espanol": "Sistema de archivos abierto", 
  "Deutsch": "Offenes Dateisystem", 
  "Italiano": "File system aperto"
};

const Map<String, String> retryConnection = {
  "English": "Retry Connection", 
  "Espanol": "Reintentar conexión", 
  "Deutsch": "Verbindung erneut versuchen", 
  "Italiano": "Riprova la connessione"
};

const Map<String, String> ipAddress = {
  "English": "IP address", 
  "Espanol": "Dirección IP", 
  "Deutsch": "IP-Adresse", 
  "Italiano": "Indirizzo IP"
};

const Map<String, String> ipValid = {
  "English": "Please enter the IP address", 
  "Espanol": "Por favor, introduzca la dirección IP", 
  "Deutsch": "Bitte geben Sie die IP-Adresse ein", 
  "Italiano": "Inserisci l'indirizzo IP"
};

const Map<String, String> portNumber = {
  "English": "Port number", 
  "Espanol": "Número de puerto", 
  "Deutsch": "Portnummer", 
  "Italiano": "Numero di porta"
};

const Map<String, String> portValid = {
  "English": "Please enter the port number", 
  "Espanol": "Por favor, introduce el número de puerto.", 
  "Deutsch": "Bitte geben Sie die Portnummer ein", 
  "Italiano": "Inserisci il numero della porta"
};

const Map<String, String> connecting = {
  "English": "Connecting... (Check your device)", 
  "Espanol": "Conectando... (Comprueba tu dispositivo)", 
  "Deutsch": "Verbinden... (Überprüfen Sie Ihr Gerät)", 
  "Italiano": "Connessione in corso... (Controlla il tuo dispositivo)"
};

const Map<String, String> connect = {
  "English": "Connect", 
  "Espanol": "Conectar", 
  "Deutsch": "Verbinden", 
  "Italiano": "Collegare"
};

const Map<String, String> fetching = {
  "English": "Fetching", 
  "Espanol": "Obteniendo", 
  "Deutsch": "Abrufen", 
  "Italiano": "Recupero"
};

const Map<String, String> failed = {
  "English": "Failed to fetch items.", 
  "Espanol": "No se pudieron recuperar los elementos.", 
  "Deutsch": "Elemente konnten nicht abgerufen werden.", 
  "Italiano": "Impossibile recuperare gli elementi."
};

const Map<String, String> gettingItems = {
  "English": "Getting items...", 
  "Espanol": "Obteniendo elementos . . .", 
  "Deutsch": "Elemente werden abgerufen . . .", 
  "Italiano": "Recupero elementi . . ."
};

/* ============================== Predictions Page ========================== */

const Map<String, String> layerPredictions = {
  "English": "Project must have at least one layer before predictions can be run!", 
  "Espanol": "¡El proyecto debe tener al menos una capa antes de poder realizar predicciones!", 
  "Deutsch": "Das Projekt muss mindestens eine Ebene enthalten, bevor Vorhersagen erstellt werden können!", 
  "Italiano": "Il progetto deve contenere almeno un livello prima di poter eseguire le previsioni!"
};

const Map<String, String> unitPredictions = {
  "English": "Project must have at least one unit before predictions can be run!", 
  "Espanol": "¡El proyecto debe contar con al menos una unidad antes de poder realizar predicciones!", 
  "Deutsch": "Das Projekt muss mindestens eine Einheit enthalten, bevor Vorhersagen erstellt werden können!", 
  "Italiano": "Il progetto deve contenere almeno un'unità prima di poter eseguire le previsioni!"
};

const Map<String, String> assignPredictions = {
  "English": "Project must have at least one data file assigned to a layer and a unit before predictions can be run!", 
  "Espanol": "¡El proyecto debe tener al menos un archivo de datos asignado a una capa y a una unidad antes de poder realizar predicciones!", 
  "Deutsch": "Dem Projekt muss mindestens eine Datendatei zugewiesen sein, die einer Ebene und einer Einheit zugeordnet ist, bevor Vorhersagen erstellt werden können!", 
  "Italiano": "Il progetto deve avere almeno un file di dati assegnato a un livello e a un'unità prima che sia possibile eseguire le previsioni!"
};

const Map<String, String> predictionsReturn = {
  "English": "Return to predictions page", 
  "Espanol": "Volver a la página de predicciones", 
  "Deutsch": "Zurück zur Vorhersageseite", 
  "Italiano": "Torna alla pagina delle previsioni"
};

const Map<String, String> predictionName = {
  "English": "Prediction Name", 
  "Espanol": "Nombre de la predicción", 
  "Deutsch": "Name der Vorhersage", 
  "Italiano": "Nome della previsione"
};

const Map<String, String> predictionNameValid = {
  "English": "Please enter the prediction name.", 
  "Espanol": "Por favor, introduce el nombre de la predicción.", 
  "Deutsch": "Bitte geben Sie den Namen der Vorhersage ein.", 
  "Italiano": "Inserisci il nome della previsione."
};

const Map<String, String> predictionDescription = {
  "English": "Prediction Description", 
  "Espanol": "Descripción de la predicción", 
  "Deutsch": "Beschreibung der Vorhersage", 
  "Italiano": "Descrizione della previsione"
};

const Map<String, String> selectLayer = {
  "English": "Select Layer:", 
  "Espanol": "Seleccionar capa:", 
  "Deutsch": "Ebene auswählen:", 
  "Italiano": "Seleziona livello:"
};

const Map<String, String> runJob = {
  "English": "Run Prediction Job", 
  "Espanol": "Ejecutar tarea de predicción", 
  "Deutsch": "Vorhersage-Job ausführen", 
  "Italiano": "Esegui job di previsione"
};

const Map<String, String> confirmDeletePrediction = {
  "English": "Are you sure you want to delete this prediction?", 
  "Espanol": "¿Estás segura de que quieres eliminar esta predicción?", 
  "Deutsch": "Bist du sicher, dass du diese Vorhersage löschen möchtest?", 
  "Italiano": "Sei sicuro di voler eliminare questa previsione?"
};

const Map<String, String> runningJob = {
  "English": "Running prediction job", 
  "Espanol": "Ejecutando tarea de predicción", 
  "Deutsch": "Vorhersage-Job wird ausgeführt", 
  "Italiano": "Esecuzione del job di previsione"
};

const Map<String, String> appearBelow = {
  "English": "prediction will appear below when ready!", 
  "Espanol": "la predicción aparecerá a continuación cuando esté lista.", 
  "Deutsch": "das Ergebnis wird hier angezeigt, sobald es bereit ist!", 
  "Italiano": "il risultato apparirà qui sotto non appena sarà pronto!"
};

const Map<String, String> noPredictions = {
  "English": "No predictions running yet!", 
  "Espanol": "¡Aún no hay predicciones en marcha!", 
  "Deutsch": "Es laufen noch keine Vorhersagen!", 
  "Italiano": "Ancora nessuna previsione in esecuzione!"
};

const Map<String, String> predictionLayer = {
  "English": "Layer:", 
  "Espanol": "Capa:", 
  "Deutsch": "Schicht:", 
  "Italiano": "Strato:"
};

/* ============================== Prediction View Page ====================== */

const Map<String, String> probabilityThreshold = {
  "English": "Probability threshold:", 
  "Espanol": "Umbral de probabilidad:", 
  "Deutsch": "Wahrscheinlichkeitsschwellenwert:", 
  "Italiano": "Soglia di probabilità:"
};

const Map<String, String> thresholdValid = {
  "English": "Please enter a number for the threshold value.", 
  "Espanol": "Por favor, introduzca un número para el valor umbral.", 
  "Deutsch": "Bitte geben Sie einen Zahlenwert für den Schwellenwert ein.", 
  "Italiano": "Inserisci un numero per il valore di soglia."
};

const Map<String, String> thresholdRange = {
  "English": "Please enter a value between 0 and 1.", 
  "Espanol": "Introduzca un valor entre 0 y 1.", 
  "Deutsch": "Bitte geben Sie einen Wert zwischen 0 und 1 ein.", 
  "Italiano": "Inserisci un valore compreso tra 0 e 1."
};

const Map<String, String> setThreshold = {
  "English": "Set Threshold", 
  "Espanol": "Establecer umbral", 
  "Deutsch": "Schwellenwert festlegen", 
  "Italiano": "Imposta soglia"
};

const Map<String, String> threshold = {
  "English": "Threshold:", 
  "Espanol": "Límite:", 
  "Deutsch": "Schwelle:", 
  "Italiano": "Soglia:"
};

const Map<String, String> heatmapRange = {
  "English": "Heatmap Color Ranges:", 
  "Espanol": "Rangos de color del mapa de calor:", 
  "Deutsch": "Farbbereiche der Heatmap:", 
  "Italiano": "Intervalli di colore della mappa termica:"
};

const Map<String, String> to = {
  "English": "to", 
  "Espanol": "a", 
  "Deutsch": "zu", 
  "Italiano": "a"
};

const Map<String, String> mapView = {
  "English": "Map View", 
  "Espanol": "Vista de mapa", 
  "Deutsch": "Kartenansicht", 
  "Italiano": "Visualizzazione mappa"
};


const Map<String, String> textView = {
  "English": "Text View", 
  "Espanol": "Vista de texto", 
  "Deutsch": "Textansicht", 
  "Italiano": "Visualizzazione testo"
};

const Map<String, String> errorPredictions = {
  "English": "Error: prediction data failed to load.", 
  "Espanol": "Error: no se pudieron cargar los datos de predicción.", 
  "Deutsch": "Fehler: Vorhersagedaten konnten nicht geladen werden.", 
  "Italiano": "Errore: caricamento dei dati di previsione non riuscito."
};

/* ============================== Visualizer ====================== */

const Map<String, String> xCoord = {
  "English": "X Coordinate:", 
  "Espanol": "Coordenada X:", 
  "Deutsch": "X-Koordinate:", 
  "Italiano": "Coordinata X:"
};

const Map<String, String> yCoord = {
  "English": "Y Coordinate:", 
  "Espanol": "Coordenada Y:", 
  "Deutsch": "Y-Koordinate:", 
  "Italiano": "Coordinata Y:"
};

const Map<String, String> nonSoilProb = {
  "English": "Non-Soil Probability:", 
  "Espanol": "Probabilidad de no ser suelo:", 
  "Deutsch": "Wahrscheinlichkeit für Nicht-Boden:", 
  "Italiano": "Probabilità di assenza di suolo:"
};

/* ============================== Job Class ====================== */

const Map<String, List<String>> statusList = {
  "English": ["Starting", "Running", "Complete", "Failed"], 
  "Espanol": ["Comienzo", "Corriente", "Completa", "Fallida"], 
  "Deutsch": ["Starten", "Läuft", "Vollständig", "Fehlgeschlagen"], 
  "Italiano": ["Di partenza", "Corrente", "Completo", "Fallito"]
};

/* ============================== Project Class ====================== */

const Map<String, String> exception = {
  "English": "Prediction timed out - please wait a few moments and then click the refresh button to update the page!", 
  "Espanol": "La predicción ha caducado; por favor, espera unos instantes y haz clic en el botón de actualizar para recargar la página.", 
  "Deutsch": "Die Zeit für die Vorhersage ist abgelaufen - bitte warten Sie einen Moment und klicken Sie dann auf die Schaltfläche „Aktualisieren“, um die Seite zu aktualisieren!", 
  "Italiano": "Tempo scaduto per la previsione: attendi qualche istante, quindi clicca sul pulsante di aggiornamento per ricaricare la pagina!"
};