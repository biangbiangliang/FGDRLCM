function out = My_fun(img)
    
    img =double(img);
    img_temp = (4*ordfilt2(img, 9, ones(3,3),'symmetric') + ...
                        3*ordfilt2(img, 8, ones(3,3),'symmetric') + ...
                        2*ordfilt2(img, 7, ones(3,3),'symmetric'))/9;

    out = FGDRLCM(img, img_temp);
    out_max = max(out(:));
    out_mean = mean(out(:));
    th = 0.4*out_max + 0.6*out_mean;
    out(out<th) = 0;    
end