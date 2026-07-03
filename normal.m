function img = normal(image)
maxvalue = double(max(max(image)));
minvalue = double(min(min(image)));
img = uint8(255*(double(image)-minvalue)./(maxvalue - minvalue));