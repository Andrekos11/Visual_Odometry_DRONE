classdef VO_absolute < handle
    % Classe per elaborazione inliners e stima della posizione assoluta della telecamera
    
    properties
        intrinsics
        relativeOrientation
        relativeLocation
        absoluteLocation
        absoluteOrientaion
        flag
    end

    methods
        % --- COSTRUTTORE: ---
        function obj = VO_absolute(intrinsics)
            obj.intrinsics = intrinsics;
            obj.flag = 0;
        end

        % --- METODO PER STIMARE LA POSIZIONE RELATIVA ---
        function EstimateRelPos(obj, matchedPrevPoints, matchedCurrPoints, E)
            % Stima la posizione relativa della telecamera a partire dagli inliners e dalla matrice essenziale
            relativePose = estrelpose(E, obj.intrinsics, matchedPrevPoints, matchedCurrPoints);
            obj.relativeOrientation = relativePose.R;
            obj.relativeLocation = relativePose.Translation;

        end


        function  [Ipoints, features] = ExtractImg(obj, Img, MetricThreshold, NumPoints)
            % Estrae i punti di interesse e le caratteristiche da un'immagine
            I = undistortImage(im2gray(Img), obj.intrinsics); 
            Ipoints = detectSURFFeatures(I, MetricThreshold=MetricThreshold);
            Ipoints = selectUniform(Ipoints, NumPoints, size(I)); 
            features = extractFeatures(I, Ipoints, Upright=true);

        end


        function [E, inlierId1, inlierId2] = ReturnInliners(obj, I1points, I2points, features1, features2)
            % Trova i punti inliers tra due immagini e stima la matrice essenziale
            indexPairs = matchFeatures(features1, features2, Unique=true);
            matchedPrevPoints = I1points(indexPairs(:,1));
            matchedCurrPoints = I2points(indexPairs(:,2));

            [E, inlierIdx] = estimateEssentialMatrix(matchedPrevPoints, matchedCurrPoints, obj.intrinsics);
            inlierId1 = matchedPrevPoints(inlierIdx);
            inlierId2 = matchedCurrPoints(inlierIdx);

        end

        function [camPose] = EstimateCamPose(obj, E, inlierId1, inlierId2)
            % Stima la posizione assoluta della telecamera a partire dalla matrice essenziale e dagli inliners
            EstimateRelPos(obj, inlierId1, inlierId2, E);
            if obj.flag == 0
                obj.absoluteLocation = obj.relativeLocation * obj.relativeOrientation;
                obj.absoluteOrientaion = obj.relativeOrientation;
                obj.flag = 1;
            end
            obj.absoluteLocation = obj.absoluteLocation + obj.relativeLocation * obj.relativeOrientation;
            obj.absoluteOrientaion = obj.absoluteOrientaion * obj.relativeOrientation;
            camPose = rigidtform3d(obj.absoluteOrientaion, obj.absoluteLocation);

        end
    end
end