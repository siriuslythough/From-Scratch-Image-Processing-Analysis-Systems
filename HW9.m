% coins_hough.m
% Simple circular Hough transform (from scratch) for coin segmentation

clear; clc;

%% 1. Read and pre-process image
I = imread("C:\Users\krish\Downloads\coins.jpg");                 % <-- change filename if needed
if size(I,3) == 3
    I = rgb2gray(I);
end
I = im2double(I);

I_blur  = imgaussfilt(I, 1.0);          % denoise
E       = edge(I_blur, 'Canny');        % edge map (binary)

[H, W] = size(E);

%% 2. Hough space setup
r_min = 40;                              % adjust to your image
r_max = 120;
radii = r_min:r_max;
Nr     = numel(radii);

theta_step = 2;                          % degrees
theta_deg  = 0:theta_step:359;
theta      = deg2rad(theta_deg);
cos_t      = cos(theta);
sin_t      = sin(theta);
Nth        = numel(theta);

% 3D accumulator A(y, x, r_index)
A = zeros(H, W, Nr, 'uint16');

%% 3. Voting
for y = 1:H
    for x = 1:W
        if ~E(y,x)
            continue;
        end
        for ri = 1:Nr
            r = radii(ri);
            for k = 1:Nth
                a = round(x - r * cos_t(k));
                b = round(y - r * sin_t(k));
                if a >= 1 && a <= W && b >= 1 && b <= H
                    A(b, a, ri) = A(b, a, ri) + 1;
                end
            end
        end
    end
end

%% 4. Peak detection in accumulator
A_d     = double(A);
A_max   = max(A_d(:));
thresh  = 0.7 * A_max;                  % tuning parameter

[idx_y, idx_x, idx_r] = ind2sub(size(A_d), find(A_d >= thresh));
votes = A_d(A_d >= thresh);

% sort by vote (descending)
[~, order] = sort(votes, 'descend');
idx_x = idx_x(order);
idx_y = idx_y(order);
idx_r = idx_r(order);
votes = votes(order);

% Simple non-maximum suppression on centers
min_center_dist = 10;                   % tuning parameter (pixels)
circles = [];                           % each row: [a, b, r]

for i = 1:numel(idx_x)
    a = idx_x(i);
    b = idx_y(i);
    r = radii(idx_r(i));

    if isempty(circles)
        circles = [a, b, r];
    else
        d = hypot(circles(:,1) - a, circles(:,2) - b);
        if all(d > min_center_dist)
            circles = [circles; a, b, r];
        end
    end
end

%% 5. Build binary mask from detected circles
mask = false(H, W);
[X, Y] = meshgrid(1:W, 1:H);

for i = 1:size(circles,1)
    a = circles(i,1);
    b = circles(i,2);
    r = circles(i,3);
    mask = mask | ((X - a).^2 + (Y - b).^2 <= (r + 1)^2);
end

mask_uint8 = uint8(mask) * 255;

% quick visualization
figure;
subplot(1,3,1); imshow(I, []); title('Original');
subplot(1,3,2); imshow(E); title('Edges');
subplot(1,3,3); imshow(mask_uint8); title('Detected coins mask');
