classdef RealSenseLib < handle
    %REAL SENSE LIBRARY
    %   This class contains functions to interface with the RealSense camera.
    properties
        pipe
        profile
        intrinsics
        cfg
    end
    methods
        function obj = RealSenseLib(intrinsics)
            addpath('/home/andrea/librealsense/wrappers/matlab');
            savepath;
            % Create a pipeline
            clear obj.pipe;
            obj.pipe = realsense.pipeline();  

            %configuro la RealSense in HD a 6fps scala di grigi
            obj.cfg = realsense.config();
            obj.cfg.enable_stream(realsense.stream.color, 1280, 720, realsense.format.y8, 6);
            
            obj.profile = obj.pipe.start(obj.cfg);
            obj.intrinsics = intrinsics;
        end


        function img = GetImg(obj)
            fs = obj.pipe.wait_for_frames();
            color_frame = fs.get_color_frame();
            img = color_frame.get_data();
            width = color_frame.get_width();
            height = color_frame.get_height();
            img = reshape(img, [width, height]);
            %img = permute(img, [3, 2, 1]);
            img = img';
        end
    end
end