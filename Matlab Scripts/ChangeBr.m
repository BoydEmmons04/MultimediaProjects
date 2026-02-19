function output = ChangeBr(imageFile, bVal)

    img = imread(imageFile);
    imgD = double(img)
    [m, n, k] = size(img)
    outputImgD = zeros(m, n, 3)

    for i = 1:m
        for j = 1:n
            for l = 1:k
                outputImgD(i, j, l) = imgD(i, j, l) + bVal; % Adjust brightness
            end
        end
    end
    output = uint8(outputImgD); % Convert back to uint8


    