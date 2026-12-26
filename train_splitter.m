function [net,err] = train_splitter(d,hidden,epochs)
%TRAIN_SPLITTER  Network [upper width, lower width, length] -> [upper, lower] power.
if nargin < 2, hidden = [16 12]; end
if nargin < 3, epochs = 60; end
i = find(d.use); X = d.X(:,i); Y = d.Y(:,i);                  % the data already hold both mirror images
rng(1); net = fitnet(hidden,'trainlm'); net.divideFcn = 'dividetrain'; net.trainParam.epochs = epochs; net.trainParam.showWindow = false; net = train(net,X,Y);
e = abs(splitter_model(net,d.X(:,~d.use))-d.Y(:,~d.use)); err = struct('mean',mean(e(:)),'p95',prctile(e(:),95),'max',max(e(:)),'nfit',numel(i),'nheldout',nnz(~d.use));
end
