% Define a function that performs a uniform quanitzation on an image with
% an imput of the image and the rgb depth and an output of the quantized
% image
function output = uniformQuant(imageFile, rgbBitDepth)
    
    % Gets the file from the path and converts it to double to work on
    img = imread(imageFile);
    imgD = double(img);

    % Initialize the output with zeros
    [m, n, k] = size(img);
    outputImgD = zeros(m, n, k);

    % Loop through all pixels and channels to perform the uniform quantization           
    for i = 1:m
        for j = 1:n
            for l = 1:k
                bits = rgbBitDepth(l);
                L = 2^bits;
                step = 256 / L;

                q = floor(imgD(i, j, l) / step);
                q = min(max(q, 0), L-1);

                outputImgD(i, j, l) = (q + 0.5) * step;
            end
        end
    end

    % Perform quantization for each pixel and channel and set the output
    outputImgD = min(max(outputImgD, 0), 255);
    output = uint8(outputImgD);
    
end