%apply dither to each of 50 images
for i = 1:50
    fileName = sprintf('homework1_animation_frames/frame_%d_delay-0.1s.png', i);
    
    % Call the ordered dither function
    ditheredImg = orderedDither(fileName);
    
    % Convert the ditheredImg to index
    [indexedImg, colorMap] = gray2ind(ditheredImg,256);
    
    % Generate the frame and save the file
    writeName = sprintf("homework1_dithered_frames/frame_%d_delay-0.1s.gif", i);
    imwrite(indexedImg, colorMap, writeName, 'gif');
    
    %write image to gif
    if i == 1
        imwrite(indexedImg, colorMap, 'homework1_dithered_frames/dithered_animation.gif', 'gif', 'DelayTime',0.1, 'Loopcount', inf);
    else
        imwrite(indexedImg, colorMap, 'homework1_dithered_frames/dithered_animation.gif', 'gif', 'DelayTime',0.1, 'WriteMode', 'append');
    end
end
disp("Ordered Dither Completed");
