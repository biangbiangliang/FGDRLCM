function result = FGDRLCM(img, img_temp)
    
    img = img / max(img(:));
    img_temp = img_temp / max(img_temp(:));
    
    [M, N] = size(img);
    
    %% =============================
    % ID-RLCM
    %% =============================
    win_size = 5;   
    Back_max = zeros(M, N, win_size);
    Back_mean = zeros(M, N, win_size);
    for j = 1:win_size
        mask = genCircle(j+1);  
        mask_num = sum(mask(:));
        Back_max(:,:,j) = ordfilt2(img, mask_num, mask, 'symmetric');
        Back_mean(:,:,j) = imfilter(img, mask/mask_num, "symmetric");
    end
    img_rep = repmat(img, [1,1,win_size]);
    img_rep_temp = repmat(img_temp, [1,1,win_size]);
    contrast = max(img_rep - Back_max, 0);
    edge_supp = Back_max - Back_mean + 0.01;
    temporal_contrast = max(img_rep_temp.^2 .* contrast.^2 ./ edge_supp, [], 3);
 
    %% =============================
    % MDG-STM
    %% =============================
    structure = four_eigen_target_weight(img);

    %% =============================
    % Guided filter
    %% =============================
    radius = 3;
    eps = 1e-3;
    
    fusion = imguidedfilter(temporal_contrast, structure, ...
                            'NeighborhoodSize', [radius radius], ...
                            'DegreeOfSmoothing', eps);
    
    result = (fusion - min(fusion(:))) / ...
             (max(fusion(:)) - min(fusion(:)) + 1e-6);

end