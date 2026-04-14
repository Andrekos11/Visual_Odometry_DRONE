# Visual_Odometry_DRONE
==========================

Questo progetto implementa un sistema di **Odometria Visuale (VO)** monoculare in MATLAB per stimare la traiettoria di un drone a partire da una sequenza di immagini. Il sistema utilizza l'algoritmo SURF per l'estrazione delle feature e la matrice essenziale per la stima della posa.

🚀 Come si usa
--------------

Per eseguire una demo rapida della stima della traiettoria, segui questi passaggi:

1.  **Carica i parametri della camera:** Assicurati che il file cameraParams.mat sia presente nella cartella principale (necessario per la calibrazione e la rimozione della distorsione).
    
2.  **Esegui lo script principale:** Avvia il file VO\_statica.m.
    
    *   Lo script caricherà le immagini dalla cartella Imgs/frames/.
        
    *   Verrà aperta una finestra grafica che mostra la traiettoria 3D stimata in tempo reale.
        

📂 Struttura del Codice
-----------------------

Il progetto è organizzato in classi modulari:

*   **VO\_absolute.m**: La classe core che gestisce l'elaborazione delle immagini.
    
    *   ExtractImg: Rimuove la distorsione, converte in scala di grigi ed estrae i punti SURF.
        
    *   ReturnInliners: Esegue il matching delle caratteristiche e stima la matrice essenziale.
        
    *   EstimateCamPose: Calcola la posizione e l'orientamento assoluto della telecamera accumulando le pose relative.
        
*   **plotTJ.m**: Classe helper per la visualizzazione grafica. Crea un plot 3D animato della traiettoria (X, Y, Z) espressa in centimetri.
    
*   **VO\_statica.m**: Script di esempio che implementa il loop di lettura delle immagini, chiama i metodi di stima e aggiorna il plot.
    

🛠 Requisiti
------------

*   MATLAB
    
*   Computer Vision Toolbox
