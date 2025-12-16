img = imread("C:\Users\krish\Downloads\hw3.jpg");
original_img = img;
[rows, cols] = size(img);
bits = zeros(rows, cols, 8, 'uint8');
img = double(img);

for i = 1:8
    bits(:,:,i)=uint8((2^(i-1))*mod(img,2));
    img = floor(img/2);
end

upto_plane_total = zeros(rows, cols, 8, 'uint8');
for i = 8:-1:1
    upto_plane = zeros(rows, cols, 'uint8');
    for j = 8:-1:i
        upto_plane = upto_plane + bits(:, :, j);
    end
    upto_plane_total(:, :, 8-i+1) = upto_plane;
end

figure;
subplot(3,3,1);
imshow(original_img);
title('Original Image');
for i = 1:8
    subplot(3,3,i+1);
    imshow(upto_plane_total(:,:,i));
    title(sprintf('Using bit planes %d to 8', 9-i));
end