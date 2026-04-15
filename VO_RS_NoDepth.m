
%CODICE DI PROVA PER TESTARE LA CLASSE VO_absolute E LA CLASSE plotTJ (funziona) con immagini estratte da video

load RealSenseParams.mat;

intrinsics = RealSenseParams.Intrinsics;
tr = plotTJ();
RS = RealSenseLib(intrinsics);
VO = VO_absolute(intrinsics);

[I1points, features1] = VO.ExtractImg(RS.GetImg(), 500, 200);

[I2points, features2] = VO.ExtractImg(RS.GetImg(), 500, 200);
[E, inlierId1, inlierId2] = VO.ReturnInliners(I1points, I2points, features1, features2);
camPose = VO.EstimateCamPose(E, inlierId1, inlierId2);
tr.plotT(camPose);

I1points = I2points;
features1 = features2;
skip = 5;
imgnum = skip;
freq = 2;

try 
    while ishandle(tr)
        

        [I2points, features2] = VO.ExtractImg(RS.GetImg(), 500, 200);
        [E, inlierId1, inlierId2] = VO.ReturnInliners(I1points, I2points, features1, features2);
        camPose = VO.EstimateCamPose(E, inlierId1, inlierId2);
        tr.plotT(camPose);

        I1points = I2points;
        features1 = features2;
        imgprec = img_name;
    end
    RS.pipe.stop();
catch ME
    RS.pipe.stop();
    disp("Errore: " + ME.message);  
    rethrow(ME);
end