%CODICE DI PROVA PER TESTARE LA CLASSE VO_absolute E LA CLASSE plotTJ (funziona) con immagini estratte da video

load cameraParams.mat;
intrinsics = cameraParams.Intrinsics;
tr = plotTJ();

VO = VO_absolute(intrinsics);
img = imread("Imgs/frames/ezgif-frame-001.png");
[I1points, features1] = VO.ExtractImg(img, 500, 200);
img = imread("Imgs/frames/ezgif-frame-005.png");
[I2points, features2] = VO.ExtractImg(img, 500, 200);
[E, inlierId1, inlierId2] = VO.ReturnInliners(I1points, I2points, features1, features2);
camPose = VO.EstimateCamPose(E, inlierId1, inlierId2);
tr.plotT(camPose);

I1points = I2points;
features1 = features2;
skip = 5;
imgnum = skip;

while imgnum < 72-skip+1
    imgnum = imgnum + skip;
    if imgnum < 10 
        img_name = "Imgs/frames/ezgif-frame-00" + string(imgnum) + ".png";
    else
        img_name = "Imgs/frames/ezgif-frame-0" + string(imgnum) + ".png";
    end

    disp("Image Number: " + string(imgnum));

    [I2points, features2] = VO.ExtractImg(imread(img_name), 500, 200);
    [E, inlierId1, inlierId2] = VO.ReturnInliners(I1points, I2points, features1, features2);
    camPose = VO.EstimateCamPose(E, inlierId1, inlierId2);
    tr.plotT(camPose);

    I1points = I2points;
    features1 = features2;
    imgprec = img_name;
end
