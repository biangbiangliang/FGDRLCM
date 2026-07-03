function weight = four_eigen_target_weight(img)
    img = img / max(img(:));
    
    % ===== four directional gradient =====
    [G0, G45, G90, G135] = four_dir_gradient_raw(img);
    
    K = fspecial('gaussian',[3 3],1);
    
    % ===== Group 1 =====
    J11_1 = imfilter(G0.^2, K, 'symmetric');
    J22_1 = imfilter(G90.^2, K, 'symmetric');
    J12_1 = imfilter(G0.*G90, K, 'symmetric');
    
    tmp1 = sqrt((J11_1 - J22_1).^2 + 4*J12_1.^2);
    l11 = 0.5*(J11_1 + J22_1 + tmp1);
    l12 = 0.5*(J11_1 + J22_1 - tmp1);
    
    % ===== Group 2 =====
    J11_2 = imfilter(G45.^2, K, 'symmetric');
    J22_2 = imfilter(G135.^2, K, 'symmetric');
    J12_2 = imfilter(G45.*G135, K, 'symmetric');
    
    tmp2 = sqrt((J11_2 - J22_2).^2 + 4*J12_2.^2);
    l21 = 0.5*(J11_2 + J22_2 + tmp2);
    l22 = 0.5*(J11_2 + J22_2 - tmp2);
    
    % ===== combination and sort =====
    lambda_stack = cat(3, l11, l12, l21, l22);
    lambda_sorted = sort(lambda_stack,3);
    
    l1 = lambda_sorted(:,:,1);
    l2 = lambda_sorted(:,:,2);
    l3 = lambda_sorted(:,:,3);
    l4 = lambda_sorted(:,:,4);
    
    % ===== discriminatiaonal factor =====
    weight = (l1 .* l1 .* l1) ./ (l3 + l4 + 1e-6);
    weight = weight / (max(weight(:)) + 1e-6);

end