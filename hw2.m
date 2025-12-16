function img = createimg(r)
    img = zeros(4*r, 4*r);
    img = 255-img; %creates all white image
end
function edist = edist(i, j, iref, jref)
    edist = round(((i - iref).^2 + (j - jref).^2).^0.5); 
end
function mdist = mdist(i,j, iref, jref)
    mdist = abs(i-iref) + abs(j-jref);
end
function cbdist = cbdist(i,j,iref,jref)
    cbdist = max([abs(i-iref), abs(j-jref)]);
end
r = 71; %for size of the image (4r, 4r)
grey = 220;
img = createimg(r);
img_og = img;
figure;
imshow(uint8(img_og));%show the starting white image
for i=1:4*r
    for j=1:4*r
        %for semi-circular discs
        if i<r %for upper disk
            if((edist(i,j,r, 2*r)) == round(r))||(edist(i,j,r, 2*r)) == round(r/2)
                img(i,j) = 0;
            elseif ((edist(i,j,r, 2*r)) < round(r))&&((edist(i,j,r, 2*r)) > round(r/2))
                img(i,j) = grey;
            end
        end
        if i>3*r %for lower disk
            if((edist(i,j,3*r, 2*r)) == round(r)) || ((edist(i,j,3*r, 2*r)) == round(r/2))
                img(i,j) = 0;
            elseif ((edist(i,j,3*r, 2*r)) < round(r))&&((edist(i,j,3*r, 2*r)) > round(r/2))
                img(i,j) = grey;    
            end
        end
        %for triangles
        if j<r %left traingle
            if (mdist(i,j,2*r,r) == r)
                img(i,j) = 0;
            elseif mdist(i,j,2*r,r) < r
                img(i,j) = grey;
            end
        end
        if j>3*r %right triangle
            if (mdist(i,j,2*r,3*r) == r)
                img(i,j) = 0;
            elseif mdist(i,j,2*r,3*r) < r
                img(i,j) = grey;
            end
        end
        %for square disc
        if (cbdist(i,j,2*r, 2*r)>round(r/2))&&(cbdist(i,j,2*r, 2*r)<round(r))
            img(i,j) = grey;
        elseif (cbdist(i,j,2*r,2*r) == round(r/2)) || (cbdist(i,j,2*r,2*r) == round(r))
            img(i,j) = 0;
        end
    end
end
figure;
imshow(uint8(img))
