v = VideoReader('par_strong_min1.avi');
%create start movie
cnt=1;
numFrames = v.Duration*v.FrameRate;
clear thisMov

roiFrame=rgb2gray(im2double(read(v,numFrames)));

imshow(roiFrame)
h = imrect;
position = wait(h);
close all

clear thisMov
numFrames = v.Duration*v.FrameRate;
cnt=1;
nBgFrames2Use = 60;
divFactor=round(numFrames/nBgFrames2Use);
for ii = 1:divFactor:numFrames
    thisMov(:,:,cnt)=imcrop(rgb2gray(im2double(read(v,ii))),position);
    cnt=cnt+1;
    cnt;
end

% clear pixDiffs
% for jj = 1:size(thisMov,3)-1
%     thisDiff = imabsdiff(thisMov(:,:,jj),thisMov(:,:,jj+1));
%     pixDiffs(jj,1)=sum(thisDiff(:));
% end
% pixDiffs(1)=0;
% [pks,locs]=findpeaks(pixDiffs);
% [~,pkind]=sort(pks,'descend');
% frames2use = pkind(1:round(numel(pks)/2));
% frames2use(frames2use==1)=[];
% for bgind = 1:numel(frames2use)
%     bgMov(:,:,bgind)=thisMov(:,:,frames2use(bgind));
% end

thisMov(:,:,1)=[];
bgFrame = max(thisMov,[],3);
cnt = 1;
parameciaSizeThresh = 10;
[optimizer,metric] = imregconfig('monomodal');
eyeLength = 30;
fPad = 15;
clear leftEyeAngle rightEyeAngle trackedFish
cnt = 1;
se = strel('disk',6);
se2 = strel('disk',20); % for eye roi

clear x2 y2
cnt = 1;
radValsLoop =  0:pi/8:pi;
for radVal = radValsLoop
    [xcoord,ycoord] = pol2cart(radVal,30);
    x2(cnt,1) = xcoord;
    y2(cnt,1) = ycoord;
    cnt = cnt + 1;
end

%% eye angles

clear x3 y3
cnt = 1;
radValsLoop1 =  0:pi/128:pi;
for radVal = radValsLoop1
    [xcoord,ycoord] = pol2cart(radVal,100);
    x3(cnt,1) = xcoord;
    y3(cnt,1) = ycoord;
    cnt = cnt + 1;
end

% eyeRadVals = [radValsLoop1 radValsLoop2];
eyeRadVals = [radValsLoop1];
gaussFiltMetric=2; % for filtering eyes
grayThresh = 0.15;
grayThresh2 = 0.1;
LB = 30;
UB = 120;

demoMovie = 1;
clear fishProps frameMovie
for ii = 1:numFrames
ii
%     try
    thisFrame = imcrop(rgb2gray(im2double(read(v,ii))),position);
    thisFrameDiff=(imabsdiff(bgFrame,thisFrame));
    bwFrame = im2bw(thisFrameDiff,grayThresh);
    bwFrame = xor(bwareaopen(bwFrame,LB),  bwareaopen(bwFrame,UB));
    bwFrameDilate = imdilate(bwFrame,se);

    theseRegs = regionprops(bwFrameDilate,'Area','Centroid','PixelIdxList','BoundingBox','Orientation');
    regAreas = [theseRegs(:).Area];
    [~,maxInd]=max(regAreas);
    theseRegs=theseRegs(maxInd);
    fishProps{ii,1} = theseRegs;
    
    
    frameMovie(:,:,ii) = thisFrame;
% imshow(bwFrameDilate);drawnow;refresh

end

frameAdv = 100;
radiusSearch = 30;
padamt=175;
xvals = 1:1000;
clear rotationAngles

clear croppedOrientedMovieFiltAdj
for kk = 1:size(fishProps,1)
    kk
    thisFrame = frameMovie(:,:,kk);
    thisFrameDiff=(imabsdiff(bg`Frame,thisFrame));
    thisFrameDiffAdj=imadjust(imabsdiff(bgFrame,thisFrame));

    frameAdj1 = imgaussfilt(thisFrameDiffAdj,4);

    theseRegs = fishProps{kk,1};
    bwFrame = zeros(size(thisFrame));
    bwFrame2 = zeros(size(thisFrame));

    eyeCent=theseRegs(1).Centroid;
    roundedEyeCent = round(eyeCent);
    eyesOrientation = theseRegs(1).Orientation;

    bwFrame(theseRegs(1).PixelIdxList)=1;
        
    bwFrame2(roundedEyeCent(2),roundedEyeCent(1))=1;
    bwFrame2 = imdilate(bwFrame2,se);
%     imshow(thisFrame);hold on
    cnt = 1; 
    clear pixProf pixProfLeng
    for rUnit = 1:size(x3,1)
        try
        xval = x3(rUnit,:)+roundedEyeCent(1);
        yval = y3(rUnit,:)+roundedEyeCent(2);
        subs = sub2ind(size(bwFrame),yval,xval);
        
%         for qq = 1:length(xval)
%         pixProfile(qq,1)=frameAdj1(yval(qq),xval(qq));
%         end
        
            if sum(bwFrame(subs))>0
                continue
    %         plot(thisFrame(subs))
            else
%             pixProf(cnt,:)=frameAdj1(subs);
                        pixProf(cnt,:)=frameAdj1(subs);

%             [pixMaxVal,pixMaxInd]=max(frameAdj1(subs));
%             pixProfMax(cnt,1)=pixMaxVal;
%             pixProfMax(cnt,2)=pixMaxInd;
    %         pixProfLeng(cnt,1)=length(thisFrame(subs));
            cnt = cnt+1;
%             hold on
%         plot(xunit(rUnit,:)+roundedEyeCent(1),yunit(rUnit,:)+roundedEyeCent(2));drawnow;refresh
            end
       
        catch
        end
    end

    [maxVal,~] = max(pixProf,[],1);
    [~,maxInd] = max(maxVal);
    
    fishBox(1) = roundedEyeCent(1)-padamt;
    fishBox(2) = roundedEyeCent(2)-padamt;
    fishBox(3) = 2*padamt;
    fishBox(4) = 2*padamt;

%     bwFrame(theseRegs(eyeInd).PixelIdxList)=1;

fishOrientationAngle(kk,1) = rad2deg(th(maxInd));

% subplot(1,2,1)
% imshow(thisFrame)
% subplot(1,2,2)
% %     plot(xunit(:,maxInd), yunit(:,maxInd))
%         plot(pixProf');drawnow;refresh
 
% xlim([-100 100])
% ylim([-100 100])
% drawnow;refresh

    thisFrameCrop = (imcrop(thisFrame,fishBox));
    thisFrameCropRot = imrotate(thisFrameCrop,fishOrientationAngle(kk,1)+180);
        
    bwFrame2Crop = imcrop(bwFrame2,fishBox);
    bwFrame2CropRot = imrotate(bwFrame2Crop,fishOrientationAngle(kk,1)+180);
    
    newCent = regionprops(bwFrame2CropRot,'Centroid');
    
    newCent = newCent.Centroid;
    
    fishBox2(1) = round(newCent(1)-round(padamt/8));
    fishBox2(2) = round(newCent(2)-round(padamt/8));
    fishBox2(3) = 2*round(padamt/8);
    fishBox2(4) = 2*round(padamt/8);
    
    thisFrameCrop2 = imcrop(thisFrameCropRot,fishBox2);

    croppedOrientedMovieFiltAdj(:,:,kk)=thisFrameCrop2;
    
    imshow(thisFrameCrop2);drawnow;refresh
%     ind2sub(find(bwFrame2CropRot>0),size(bwFrame2CropRot))
    
%     imshow(thisFrameCropRot);drawnow;refresh

%     cropRotMov(:,:,kk) = thisFrameCropRot;
end

clear eyeCentMov midPoints
for rr = 1:size(croppedOrientedMovieFiltAdj,3)
    thisFrame = croppedOrientedMovieFiltAdj(:,:,rr);
    thisFrame = imresize(imresize(thisFrame,2,'box'),2,'box');
%     imshow(thisFrame)
    thisFrame = imadjust(imgaussfilt(thisFrame,8));
%     imshow(thisFrame)
%     thisFrame = imgaussfilt(thisFrame,2);
   
    
%         frameAdjBW = imresize(imresize(thisFrame,2,'box'),2,'box');

    thisFrame2 = ~imbinarize(thisFrame,.3);
%     imshow(thisFrame2);drawnow;refresh
% end

%     topHalf = ~thisFrame2(1:round(size(thisFrame2,1)/2),:);
    eyeProps = regionprops(thisFrame2,'Centroid','Area','Orientation');
    
    for eyeNum = 1:2
        eyeOrientation(rr,eyeNum)=eyeProps(eyeNum).Orientation;
        
    end
    
%     midPoints(rr,:) = ([topProps(1).Centroid]+[topProps(2).Centroid])./2;

rr
    
end
close all
smoothAmt = 1;
hold on
plot([smooth(eyeOrientation(:,1),smoothAmt) smooth(eyeOrientation(:,2),smoothAmt)])
plot(abs(eyeOrientation(:,1)-eyeOrientation(:,2)))
