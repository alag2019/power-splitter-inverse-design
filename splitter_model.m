function Y = splitter_model(net,X)
%SPLITTER_MODEL  Network prediction made exactly mirror symmetric.
a = net(X); b = net(X([2 1 3],:)); Y = 0.5*(a+b([2 1],:));
end
