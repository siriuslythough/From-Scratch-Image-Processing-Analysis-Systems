img = imread("C:\Users\krish\Downloads\ip1.jpg"); %read and load the image from local location into a variable in the script
[rows, cols, channels] = size(img);

function display(img) %display the image once to see how the sample image given looks like
    figure;
    imshow(img);
    title("The image as it is given");
end

function transpose_img(img, rows, cols) 
    new = zeros(cols, rows, 3, 'uint8'); %requires creating a blank image because the size is changing
    for i = 1:rows
        for j = 1:cols
                new(j,i,:) = img(i,j,:); 
        end
    end
    figure;
    imshow(new);
    title("transposed image");
end 

function rotate(img, rows, cols) 
    new  = zeros(cols, rows,3, 'uint8'); %requires creating a blank image because the size is changing
    for i = 1:rows
        for j = 1:cols
            new(j,rows-i+1,:) = img(i,j,:);
        end
    end
    figure;
    imshow(new);
    title("rotated clockwise by 90 degrees image");
end

function avg_grayscale(img, rows, cols)
    new  = zeros(rows, cols, 'uint8');
    new(:,:) = uint8(double(img(:,:,1))+double(img(:,:,2))+double(img(:,:,3))/3);
    figure;
    imshow(new);
    title("average grayscaled image");
end

function horizontal_flip(img, cols) 
    if cols%2 == 0  
        for i = 1:(cols/2)
            temp = img(:,i,:);
            img(:,i,:) = img(:,cols-i+1,:);
            img(:,cols-i+1,:) = temp;
        end
    else
        for i = 1:((cols-1)/2)
            temp = img(:,i,:);
            img(:,i,:) = img(:,cols-i+1,:);
            img(:,cols-i+1,:) = temp;
        end
    end
    figure;
    imshow(img);
    title("horizontally flipped image");
end

function green(img, rows, cols, green_filter_threshold_fractional) %this user defined floating threshold between 0 and 1 dictates the intensity under which other colors are muted
    img(:,:,2)=255;
    for i = 1:rows
        for j = 1:cols
            if img(i, j, 1) < green_filter_threshold_fractional*255
                img(i, j, 1) = 0;
            end
            if img(i, j, 3) < green_filter_threshold_fractional*255
                img(i, j, 3) = 0;
            end
        end
    end          
    figure;
    imshow(img);
    title(sprintf("Green thresolding fraction = %0.2d", green_filter_threshold_fractional));
end

function largegrid(img, rows, cols, largegrid_scale_rows, largegrid_scale_cols)
    new = zeros(largegrid_scale_rows*rows, largegrid_scale_cols*cols, 3, 'uint8'); %creates a blank image large enough to store the multiple images
    for a = 0:largegrid_scale_rows-1
        for b = 0:largegrid_scale_cols-1       
            for i = 1:rows
                for j = 1:cols
                    new(i + a*rows, j + b*cols, :) = img(i, j, :);
                end
            end
        end
    end
    figure;
    imshow(new);
    title(sprintf("Large grid of the scale %d by %d", largegrid_scale_rows, largegrid_scale_cols))
end

function binary(img, rows, cols, binary_filter_threshold_fractional) %this user defined floating threshold between 0 and 1 dictates the intensity under which other all colors are muted 
    for i = 1:rows
        for j = 1:cols
            if img(i, j, :) < binary_filter_threshold_fractional*255
                img(i, j, :) = 255; %this basically inverts the image produced by the thresholding in the green problem
            else
                img(i, j, :) = 0;
            end
        end
    end          
    figure;
    imshow(img);
    title(sprintf("Binary thresolding fraction = %0.2d", binary_filter_threshold_fractional));
end

center = [110 115];
radius = 45; 

function trishul(img, rows, cols, center, radius)
    for i = 1:rows
        for j = 1:cols
            if ((i-center(1))*(i-center(1)) + (j-center(2))*(j-center(2))<radius*radius) %check distance from center, because trishul fits inside a circle about the centre
                img(i,j,:) = 255;
            end
        end
    end
    figure;
    imshow(img);
    title("Trishul not visible");
end

display(img)
transpose_img(img, rows, cols)
rotate(img, rows, cols)
avg_grayscale(img, rows, cols)
horizontal_flip(img, cols)
green(img, rows, cols, 0.8)
largegrid(img, rows, cols, 2, 2)
binary(img, rows, cols, 0.9)
trishul(img, rows, cols, center, radius);
