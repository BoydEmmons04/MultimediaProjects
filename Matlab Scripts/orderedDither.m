% A function that takes in an image file and applies an ordered dither and
% returns
function output = orderedDither(imageFile)

    % Import the image from the given path and convert it to grayscale and
    % double for processing
    img = imread(imageFile);
    imgGray = rgb2gray(img);
    imgN = im2double(imgGray); 

    % Define the dither matrix M is the matrix and D is the dither matrix
    % with the coefficient
    M = [0 8 2 10;
        12 4 14 6;
        3 11 1 9;
        15 7 13 5];
    D = (M * 1/16);

    % Initialize the rows and columns and create a zero matrix for output
    [rows, cols] = size(imgN);
    output = zeros(rows, cols);

    % Loop through each pixel and apply the dither
    for x = 1:rows
        for y = 1:cols
            i = mod(x-1, 4) + 1;
            j = mod(y-1, 4) + 1;

            if imgN(x, y) > D(i, j)
                output(x, y) = 1;
            else
                output(x, y) = 0;
            end
        end
    end
end
