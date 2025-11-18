% BAMM unmixing using non-negative matrix factorization
% Written by Antony Orth, RMIT University, August 8 2018.
% Citation: 
% Antony Orth, Richik N. Ghosh, Emma R. Wilson, Timothy Doughney, Hannah Brown, Philipp Reineck, Jeremy G. Thompson, and Brant C. Gibson, "Super-multiplexed fluorescence microscopy via photostability contrast," Biomed. Opt. Express 9, 2943-2954 (2018)

function [imdmm, H]=BAMM_blind(a2_L1,k,nrep,flg)

% k is the expected number of components to unmix.  k=2 or 3.

% a2_L1 is 3-dimensional matrix of size N x M x T contianing the bleaching
% movie.  Should have less than 200 frames.

% nrep is the number of replicates of nnmf to run.  Typically between 1-25.

% flg is a flag.  flg=0 for regular nnmf (bleaching curve must be positive everywhere);
% flg=1 for non-decreasing nnmf (bleaching curve can never increase with time).

% For k=3, flg=1 is usually required for physically sensible results.

im2=reshape(a2_L1,size(a2_L1,1)*size(a2_L1,2),size(a2_L1,3)); % reshaping movie data

opt = statset('Maxiter',100,'Display','final'); % settings for nnmf

%%%%Non-negative matrix factorization (nnmf),  requires Statistics and Machine
%%%%Learning toolbox

if flg==1
[pc1,H]=nnmf_decrease(im2,k,'algorithm','als','replicates',nrep,'options',opt);
elseif flg==0
 [pc1,H]=nnmf(im2,k,'algorithm','als','replicates',nrep,'options',opt);
end


imdmm=reshape(pc1,size(a2_L1,1),size(a2_L1,2),k); %reshaping output of nnmf into an image

imdmm(:,:,1)=imdmm(:,:,1)*H(1,1); %normalizing component 1
imdmm(:,:,2)=imdmm(:,:,2)*H(2,1); % normalizing component 2

if k<3 
     imdmm(:,:,3)=0; %setting the third component to 0 if there are only 2 components
elseif k==3
imdmm(:,:,3)=imdmm(:,:,3)*H(3,1); % normalizing component 3, if there is one
end

for nn=1:size(H,1)
    H(nn,:)=H(nn,:)/H(nn,1);
end

% figure;
% imshow(squeeze(1*imdmm(:,:,[1 2 3]))); %display unmixed image
% title('Unmixed image - no normalization')
% 
% figure;
% plot(H(1,:),'-r','LineWidth',2); %plot the estimated bleaching curves
% hold on
% plot(H(2,:),'-g','LineWidth',2);
% 
% if size(H,1)==3
% hold on
% plot(H(3,:),'-b','LineWidth',2);
% end
% 
% xlabel('Frame #'); % Label the graph
% ylabel('Intensity (A.U.)')
% title('Bleaching components')
% 
% imdmm1=norm_chn1(imdmm);
% 
% figure;
% imshow(imdmm1);
% title('Unmixed image - channels normalized')

end

% %function that normalizes the maximum value of each channel to 1.
% function im=norm_chn1(im0)
% for n=1:size(im0,3)
%     tmp=im0(:,:,n);
%     tmp=tmp/max(tmp(:));
%     im(:,:,n)=tmp;
% end
% end
