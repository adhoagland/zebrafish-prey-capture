parentdir = cd;
dirs = regexp(genpath(parentdir),['[^;]*'],'match');

nWells = 9;
numSkip=40;
se = strel('disk',40);


for foldNum = 1:length(dirs)
thisDir = (dirs(foldNum));
cd(thisDir{1})

aviFiles = dir('Param*.avi');
    if ~isempty(aviFiles)
        clear binaryMasks
        
        thisVid = aviFiles(1).name;
        v = VideoReader(thisVid);
        numFrames = v.Duration*v.FrameRate;
        endFrame = imadjust(rgb2gray(read(v,numFrames)));

        clear position
        imshow(endFrame)
        disp(['Draw rectangle around all wells'])
        h = imrect;
        position = wait(h);
        close all        

        positionRound = round(position);

        dim1length = positionRound(3);
        wellDim = round(dim1length/3);

        firstDims = [positionRound(1):wellDim:positionRound(1)+positionRound(3)];
        if length(firstDims)==4
            firstDims(end)=[];
        end
        firstDims = [firstDims positionRound(1)+positionRound(3)];

        dim12ength = positionRound(4);
        wellDim = round(dim1length/3);

        secondDims = [positionRound(2):wellDim:positionRound(2)+positionRound(4)];
        if length(secondDims)==4
            secondDims(end)=[];
        end
        secondDims = [secondDims positionRound(2)+positionRound(4)];

        clear position

        position{1} = [firstDims(1) secondDims(1) firstDims(2)-firstDims(1) secondDims(2)-secondDims(1)];
        position{2} = [firstDims(2) secondDims(1) firstDims(3)-firstDims(2) secondDims(2)-secondDims(1)];
        position{3} = [firstDims(3) secondDims(1) firstDims(4)-firstDims(3) secondDims(2)-secondDims(1)];
        position{4} = [firstDims(1) secondDims(2) firstDims(2)-firstDims(1) secondDims(3)-secondDims(2)];
        position{5} = [firstDims(2) secondDims(2) firstDims(3)-firstDims(2) secondDims(3)-secondDims(2)];
        position{6} = [firstDims(3) secondDims(2) firstDims(4)-firstDims(3) secondDims(3)-secondDims(2)];
        position{7} = [firstDims(1) secondDims(3) firstDims(2)-firstDims(1) secondDims(4)-secondDims(3)];
        position{8} = [firstDims(2) secondDims(3) firstDims(3)-firstDims(2) secondDims(4)-secondDims(3)];
        position{9} = [firstDims(3) secondDims(3) firstDims(4)-firstDims(3) secondDims(4)-secondDims(3)];           

        binaryMasks = zeros(v.Height,v.Width,nWells);
        for wellnum = 1:nWells
            maskBlank = zeros(v.Height,v.Width);
            boundaries = round(position{wellnum});
            maskBlank(boundaries(2):boundaries(2)+boundaries(4),boundaries(1):boundaries(1)+boundaries(3))=1;
            binaryMasks(:,:,wellnum)=maskBlank;
        end
        save('wellMasks.mat','binaryMasks')
    end  
end

%% 

for movNum = 1:numel(aviFiles)
    
    
    for fNum = numSkip:numSkip:numFrames-numSkip
        
        clear advMov
        subFrameCnt = 1;
        for subFnum = fNum:fNum+numSkip-1
        advMov(:,:,subFrameCnt)=rgb2gray(im2double(read(v,subFnum)));
        subFrameCnt=subFrameCnt+1;
        end

        thisFilt = imgaussfilt3(advMov,0.99,'FilterDomain','spatial','FilterSize',33);
        
        bgFrame = mode(thisFilt,3);

%             bgInt = mean(mean(bgFrame(:)));

%             bgFrame = mode(thisFilt,3);

            clear thisFrameDiff advMov thisFrameDiffMedFilt maxVals minVals
            for bgNum = 1:size(thisFilt,3)
                bgNum

                thisDiff = imabsdiff(bgFrame,thisFilt(:,:,bgNum));

                bwFrame = im2bw(thisDiff,0.07);
%                 fishMask = bwareaopen(bwFrame,200);
%                 fishMask= imdilate(fishMask,se);
%                 thisDiff(fishMask)=0;
                minVals(bgNum)=min(thisDiff(:));
                maxVals(bgNum)=max(thisDiff(:));
                thisFrameDiff(:,:,bgNum)=thisDiff;

%                 thisFrameDiff(:,:,bgNum)=imabsdiff(bgFrame,thisFilt(:,:,bgNum));
            end
            
            minDiff = min(minVals);
            maxDiff = max(maxVals);

            clear thisFrameDiff2 minVals maxVals
            for bgNum = 1:size(thisFrameDiff,3)
                thisDiff = thisFrameDiff(:,:,bgNum);
                minVals(bgNum)=min(thisDiff(:));
                maxVals(bgNum)=max(thisDiff(:));
                thisFrameDiff2(:,:,bgNum)=(imadjust(thisDiff,[minDiff; maxDiff],[0; 1])); 
            end
            
            thisFrameDiff3 = imgaussfilt3(thisFrameDiff2,1,'FilterDomain','spatial');
    end
    
end
    
    
