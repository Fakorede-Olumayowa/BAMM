% Antony Orth, RMIT University, 2018.
% Citation: 
% Antony Orth, Richik N. Ghosh, Emma R. Wilson, Timothy Doughney, Hannah Brown, Philipp Reineck, Jeremy G. Thompson, and Brant C. Gibson, "Super-multiplexed fluorescence microscopy via photostability contrast," Biomed. Opt. Express 9, 2943-2954 (2018)

% Example calls of the BAMM unmixing function
% [imdmm, H]=BAMM_blind(a2_L1,k,nrep,flg)

% This function will attempt to unmix a bleaching timelapse of a
% fluorescent sample into k components.  As written, this code assumes that
% the bleaching timelapse contains only a single spectral channel.

% k is the expected number of components to unmix.  Realistically, k = 2 or
% 3.  Larger k's are possible by combining spectra and bleaching
% information - look for forthcoming version.

% a2_L1 is 3-dimensional matrix of size N x M x T contianing the bleaching
% movie.  Should have less than 200 frames.

% nrep is the number of replicates of nnmf to run.  Typically between 1-25.

% flg is a flag.  flg=0 for regular nnmf (bleaching curve must be positive everywhere);
% flg=1 for non-decreasing nnmf (bleaching curve can never increase with time).

% For k=3, flg=1 is required for physically sensible results.

%----------------------------------------------------
% Open matlab.mat, which contains the matrix 'a'.   
% The matirix 'a' is a 40-frame bleaching timelapse movie and contains 3 fluorophores. 

% run unmixing function

clc;
clear all;
close all;
warning('off');
imgPath = '../Data/';

dir_src = dir(fullfile(imgPath,'*.tif'));
for i=1:length(dir_src)
    filename = dir_src(i).name;
    Info=imfinfo([imgPath filename]);
    Slice=size(Info,1);                                            %%获取图片z向帧数
    Width=Info.Width;
    Height=Info.Height;
    a=zeros(Height,Width,Slice);

for i=1:Slice
    a(:,:,i)=imread([imgPath filename],i);                                  %%一层一层的读入图像
end

saveUnmixPath = '../Results/';

% Assuming there are k=2 dyes in the sample (the correct number), with non-decreasing nnmf
[imdmm,H]=BAMM_blind(a,2,1,1);

save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_non-decreasing nnmf_no normalization.tif'];
imwrite(squeeze(1*imdmm(:,:,1)),[saveUnmixPath save_unmix_name])
for ci = 2
    imwrite(squeeze(1*imdmm(:,:,ci)),[saveUnmixPath save_unmix_name],'WriteMode','append')    
end

imdmm1=norm_chn1(imdmm);
save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_non-decreasing nnmf_normalized.tif'];
imwrite(imdmm1(:,:,1),[saveUnmixPath save_unmix_name])
for ci = 2
    imwrite(imdmm1(:,:,ci),[saveUnmixPath save_unmix_name],'WriteMode','append')    
end

gcf = figure('visible','off');
plot(H(1,:),'-r','LineWidth',2); %plot the estimated bleaching curves
hold on
plot(H(2,:),'-g','LineWidth',2);

% if size(H,1)==3
% hold on
% plot(H(3,:),'-b','LineWidth',2);
% end

xlabel('Frame #'); % Label the graph
ylabel('Intensity (A.U.)')
title('Bleaching components')
set(gcf,'paperpositionmode','auto');
save_unmix_name = [filename(1:end-4) '_BAMM_unmixed_k=2_non-decreasing nnmf_Bleaching components.tif']
print(gcf,[saveUnmixPath save_unmix_name],'-r300','-dtiffn');

% Assuming there are k=3 dyes in the sample, with non-decreasing nnmf,
% running 5 replicates.
[imdmm,H]=BAMM_blind(a,2,5,1);

save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_non-decreasing nnmf_5 replicates_no normalization.tif'];
imwrite(squeeze(1*imdmm(:,:,1)),[saveUnmixPath save_unmix_name])
for ci = 2
    imwrite(squeeze(1*imdmm(:,:,ci)),[saveUnmixPath save_unmix_name],'WriteMode','append')    
end

imdmm1=norm_chn1(imdmm);
save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_non-decreasing nnmf_5 replicates_normalized.tif'];
imwrite(imdmm1(:,:,1),[saveUnmixPath save_unmix_name])
for ci = 2
    imwrite(imdmm1(:,:,ci),[saveUnmixPath save_unmix_name],'WriteMode','append')    
end

gcf = figure('visible','off');
plot(H(1,:),'-r','LineWidth',2); %plot the estimated bleaching curves
hold on
plot(H(2,:),'-g','LineWidth',2);

% if size(H,1)==3
% hold on
% plot(H(3,:),'-b','LineWidth',2);
% end

xlabel('Frame #'); % Label the graph
ylabel('Intensity (A.U.)')
title('Bleaching components')
set(gcf,'paperpositionmode','auto');
save_unmix_name = [filename(1:end-4) '_BAMM_unmixed_k=2_non-decreasing nnmf_5 replicates_Bleaching components.tif']
print(gcf,[saveUnmixPath save_unmix_name],'-r300','-dtiffn');

% Assuming there are k=3 dyes in the sample, with regular nnmf.
[imdmm,H]=BAMM_blind(a,2,1,0);

save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_regular nnmf_no normalization.tif'];
imwrite(squeeze(1*imdmm(:,:,1)),[saveUnmixPath save_unmix_name])
for ci = 2
    imwrite(squeeze(1*imdmm(:,:,ci)),[saveUnmixPath save_unmix_name],'WriteMode','append')    
end

imdmm1=norm_chn1(imdmm);
save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_regular nnmf_normalized.tif'];
imwrite(imdmm1(:,:,1),[saveUnmixPath save_unmix_name])
for ci = 2
    imwrite(imdmm1(:,:,ci),[saveUnmixPath save_unmix_name],'WriteMode','append')    
end

gcf = figure('visible','off');
plot(H(1,:),'-r','LineWidth',2); %plot the estimated bleaching curves
hold on
plot(H(2,:),'-g','LineWidth',2);

% if size(H,1)==3
% hold on
% plot(H(3,:),'-b','LineWidth',2);
% end

xlabel('Frame #'); % Label the graph
ylabel('Intensity (A.U.)')
title('Bleaching components')
set(gcf,'paperpositionmode','auto');
save_unmix_name = [filename(1:end-3) '_BAMM_unmixed_k=2_regular nnmf_Bleaching components.tif']
print(gcf,[saveUnmixPath save_unmix_name],'-r300','-dtiffn');

end