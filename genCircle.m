function mask = genCircle(r)

    % generate ring mask
    d = 2*r + 1;
    [X, Y] = meshgrid(1:d, 1:d);
    cx = r + 1;
    cy = r + 1;
    dist = sqrt((X - cx).^2 + (Y - cy).^2);
    outer = dist <= r;
    inner = dist <= (r-1);
    mask = outer - inner;
    mask(mask < 0) = 0;

end