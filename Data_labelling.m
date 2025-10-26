%% Pre-saving


% Segmentation

[m1, n1] = size(data2);
[m2, n2] = size(data3);



if m1 > m2
    data4 = data2(12:m2+11,:);
end

% A plot will open showing the motion data. 
% Count how many clear peaks (motions) you see and enter that number in the command prompt.
% Then, click on the start and end points of each motion segment (blue sections) directly on the plot to mark the timestamps.

plot(data3(:,3),'LineWidth',4);
hold on
plot(data4(:,3),'LineWidth',1, 'Color', '#D3d3d3');
num_peaks = input("Enter the number of peaks from the plot \n ");

[x,y] = ginput(num_peaks*2)

for i = 1:size(x)
  x(i) = round(x(i))
end

%%Creating YTrain
for i = 1:length(x)
    xline(x(i));
end


XTrain(1,:) = data3(1:x(end),2)
XTrain(2,:) = data3(1:x(end),3)
XTrain(3,:) = data3(1:x(end),4)

XTrain(4,:) = data4(1:x(end),2)
XTrain(5,:) = data4(1:x(end),3)
XTrain(6,:) = data4(1:x(end),4)


YTrain = [""];


green = 1;
red = x(1);

for i = 1:size(x)

    if mod(i,2) == 0  %even
         red = x(i)
        YTrain(1,green:red) = "Forehand";
        green = x(i)+1
       


    else %odd
      red = x(i)
      YTrain(1,green:red) = "Idle";  
      green = x(i)+1
        


        end
     end


save("package1.mat", 'XTrain', 'YTrain')