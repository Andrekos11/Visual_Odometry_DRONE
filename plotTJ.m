classdef plotTJ < handle
    % Classe per la gestione e l'aggiornamento del plot della telecamera e della traiettoria
    
    properties
        trajectory
    end

    methods
        % --- COSTRUTTORE: Inizializza la scena ---
        function obj = plotTJ()
            obj.trajectory = animatedline("Color", "r", ...
                                          "LineWidth", 2, ...
                                          "Marker", "o", ...
                                          "MarkerSize", 4, ...
                                          "MarkerFaceColor", "g", ...
                                          "MarkerEdgeColor", "g");
            dim = 10; % Dimensione dell'area di visualizzazione
            axis([-dim, dim, -dim, dim, -dim, dim]);
            addpoints(obj.trajectory, 0, 0, 0);
            view(3); grid on; hold on;
            xlabel('X (cm)'); ylabel('Y (cm)'); zlabel('Z (cm)');   
            drawnow;
        end

        % --- METODO DI AGGIORNAMENTO ---
        function plotT(obj, camPose)
            %adding dots to the trajectory

            addpoints(obj.trajectory, camPose.Translation(1), camPose.Translation(2), camPose.Translation(3));
            drawnow;
            
        end
    end
end