img = imread("T:\Tanmay@IITK\Academics\EE604 - Image Processing\HW6img.png");
if ndims(img)==3, img = rgb2gray(img); end
filt1 = [-1 -1 1 1;
         -1 -1 1 1;
         1 1 -1 -1;
         1 1 -1 -1];
filt2 = [-1 -1 -1 -1;
         -1 -1 -1 -1;
         1 1 1 1;
         1 1 1 1];
filt3 = [-1 -1 1 1;
         -1 -1 1 1;
         -1 -1 1 1;
         -1 -1 1 1];
filt4 = [1 1 -1 -1;
         1 1 -1 -1;
         -1 -1 1 1;
         -1 -1 1 1];
filt5 = [-1 -1 -1 -1;
         -1 -1 -1 -1;
         -1 -1 1 1;
         -1 -1 1 1];
filt6 = [1 1 1 1;
         1 -1 -1 -1;
         1 -1 -1 -1;
         1 -1 -1 -1];
function s = response(img, filt)
    img = double(img);
    [r,c] = size(img);
    f = size(filt,1);
    pad = f-1;
    img = padarray(img, [pad pad], 0, 'pre');
    s = zeros(r,c);
    filt = double(filt);
    for i = 1+pad : r+pad
        for j = 1+pad : c+pad
            acc = 0;
            for a = 1:f
                for b = 1:f
                    if filt(f-a+1, f-b+1) == 1
                        acc = acc + img(i-a+1, j-b+1);
                    else
                        acc = acc - img(i-a+1, j-b+1);
                    end
                end
            end
            s(i-pad, j-pad) = acc;           % map back to original coords
        end
    end
end
figure;
subplot(2,3,1); imshow(response(img, filt1), []); title('filt1');
subplot(2,3,2); imshow(response(img, filt2), []); title('filt2');
subplot(2,3,3); imshow(response(img, filt3), []); title('filt3');
subplot(2,3,4); imshow(response(img, filt4), []); title('filt4');
subplot(2,3,5); imshow(response(img, filt5), []); title('filt5');
subplot(2,3,6); imshow(response(img, filt6), []); title('filt6');