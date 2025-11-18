%function that normalizes the maximum value of each channel to 1.
function im=norm_chn1(im0)
for n=1:size(im0,3)
    tmp=im0(:,:,n);
    tmp=tmp/max(tmp(:));
    im(:,:,n)=tmp;
end
end