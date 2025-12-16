
clear; clc; close all;

%% Parameters
imgH = 400;     % Image height
imgW = 400;     % Image width
diamondSize = 40; % Half-diagonal of diamond (control size)

% Positions (center of each diamond: [row, col])
positions = [round(imgH/4) round(imgW/4); 
             round(imgH/4) round(3*imgW/4); 
             round(3*imgH/4) round(imgW/4); 
             round(3*imgH/4) round(3*imgW/4)];

% Colors in RGB (Cyan, Magenta, Yellow, Black)
colors = [0 255 255;   % Cyan
          255 0 255;   % Magenta
          255 255 0;   % Yellow
          0 0 0];      % Black

%% Step 1: Create white background
img = uint8(255*ones(imgH,imgW,3));
for k = 1:4
    cx = positions(k,2);
    cy = positions(k,1);
    color = colors(k,:);
    for y = 1:imgH
        for x=1:imgW
            if abs(x-cx) + abs(y-cy) <= diamondSize
                img(y,x,1) = color(1);
                img(y,x,2) = color(2);
                img(y,x,3) = color(3);
            end
        end
    end
end

%% Step 3: Convert RGB -> CMYK (manual)
% Normalize to [0,1]
RGB = double(img)/255;
R = RGB(:,:,1); G = RGB(:,:,2); B = RGB(:,:,3);

% Black key channel
K = 1 - max(R, max(G, B));

% To avoid division by zero:
den = 1 - K;
den(den == 0) = 1;   % replace 0 denominators with 1

% Cyan, Magenta, Yellow
C = (1 - R - K) ./ den;
M = (1 - G - K) ./ den;
Y = (1 - B - K) ./ den;
% Avoid negatives
C = max(0,C); M = max(0,M); Y = max(0,Y); K = max(0,K);

%% Step 4: Visualize results 
figure;

subplot(5,1,1);
imshow(img);
title('Original RGB with Diamonds');

subplot(5,1,2);
imshow(C);
title('Cyan Channel');

subplot(5,1,3);
imshow(M);
title('Magenta Channel');

subplot(5,1,4);
imshow(Y);
title('Yellow Channel');

subplot(5,1,5);
imshow(K);
title('Black Channel');
