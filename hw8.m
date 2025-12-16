img = imread("T:\Tanmay@IITK\Academics\EE604 - Image Processing\hw8.jpg");

function [clustered, encodedmatrix, comp_ratio] = KmeansCluster(img, k)
    X = double(reshape(img, [], 3));
    [m,n,~] = size(img);
    [idx, C] = kmeans(X, k);  % built-in kmeans
    clustered = reshape(C(idx, :), size(img));
    encodedmatrix = reshape(idx, [m,n]);
    original_bits = m * n * 3 * 8;
    encoded_bits  = m * n * log2(k) + k * 3 * 8;  % include color map
    comp_ratio = original_bits / encoded_bits;
end

k_values = [256, 64, 8, 2];
comp_ratios = zeros(size(k_values));

figure;
subplot_rows = numel(k_values) + 1;  % +1 for the original image

subplot(subplot_rows, 2, 1);
imshow(img);
title('Original Image');

subplot(subplot_rows, 2, 2);
axis off;

for i = 1:numel(k_values)
    k = k_values(i);
    fprintf('\nRunning KmeansCluster with k = %d...\n', k);

    [clustered, encoded, ratio] = KmeansCluster(img, k);
    comp_ratios(i) = ratio;

    % Display clustered (k-color) image
    subplot(subplot_rows, 2, 2*i + 1);
    imshow(uint8(clustered));
    title(sprintf('Clustered Image (%d colors)', k));

    % Display encoded matrix (grayscale)
    subplot(subplot_rows, 2, 2*i + 2);
    imshow(encoded, []);   % <-- auto contrast scaling
    title(sprintf('Encoded Matrix (%d colors)', k));
end

fprintf('\n=== Compression Ratios ===\n');
for i = 1:numel(k_values)
    fprintf('k = %3d  ->  Compression ratio = %.2f:1\n', k_values(i), comp_ratios(i));
end