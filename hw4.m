I = imread("T:\Tanmay@IITK\Academics\EE604 - Image Processing\hw4.jpg");
if size(I, 3) == 3
    I = rgb2gray(I);
else
    I = im2gray(I);   % safer than rgb2gray for 2D images
end
I = imbinarize(I);
I = ~I;
function e = Erosion(I, im_size, se_size, origin)
    S = ones(se_size);
    e  = zeros(im_size);
    [ri,ci] = size(I);
    [rs,cs] = size(S);
    cent_S = [origin(1) origin(2)];
    S_sum = 0;
    for i = 1:rs
        for j = 1:cs
            if S(i,j) ~= 0
                S_sum = S_sum + 1;
            end
        end
    end
    for a = cent_S(1):ri - (rs - cent_S(1))
        for b = cent_S(2):ci - (cs - cent_S(2))
            sum = 0;
            for p = 1:rs
                for q = 1:cs
                    sum = sum + (S(p,q)== 1 && I(a-cent_S(1)+p, b-cent_S(2)+q)==1);
                end
            end
            if sum == S_sum
                e(a, b) = 1;
            end
        end
    end
end

function d = Dilation(I, im_size, se_size, origin)
    S = ones(se_size);
    d = zeros(im_size);    
    [ri,ci] = size(I);
    [rs,cs] = size(S);
    cent_S = [origin(1) origin(2)];
    for a = cent_S(1) : ri - (rs - cent_S(1))
        for b = cent_S(2) : ci - (cs - cent_S(2))
            hit = false;
            for p = 1:rs
                for q = 1:cs
                    if S(p,q) && I(a + (p-cent_S(1)), b + (q-cent_S(2)))
                        hit = true; break;
                    end
                end
                if hit
                    break; 
                end
            end
            if hit
                d(a,b) = 1; 
            end
        end
    end
end


figure;
n_values = 5:10:55;



for k = 1:num_plots
    n = n_values(k);
    im_size = size(I);
    se_size = [n n];
    origin  = [ceil(n/2), ceil(n/2)];   % center pixel

    subplot(2, num_plots, k);
    imshow(Erosion(I, im_size, se_size, origin));
    title(['Erosion n=' num2str(n)]);

    subplot(2, num_plots, k + num_plots);
    imshow(Dilation(I, im_size, se_size, origin));
    title(['Dilation n=' num2str(n)]);
end

