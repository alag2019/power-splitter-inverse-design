function s = design_splitter(net,ratio,L)
%DESIGN_SPLITTER  Junction shape for a wanted upper/(upper+lower) power ratio.
%   L junction length, or [] to optimise it as well. Minimises
%   (ratio error)^2*20 + (1 - total power)^2 from many starting points.
%   s: a, b half widths (um), L, up, down predicted powers, ratio, loss_dB
f = @(q) cost(splitter_model(net,q),ratio); [A,B] = ndgrid(linspace(0.25,1,31)); Ls = L; if isempty(L), Ls = linspace(1.6,3.6,11); end
G = [repmat([A(:) B(:)],numel(Ls),1) kron(Ls(:),ones(numel(A),1))].'; [~,o] = mink(f(G),3); lo = [0.25;0.25;1.6]; hi = [1;1;3.6]; best = inf;
free = 1:2+isempty(L); u = @(z,q0) put(q0,free,min(max(z,lo(free)),hi(free)));
for i = o, q0 = G(:,i); [z,c] = fminsearch(@(z) f(u(z(:),q0))+10*sum(max(0,[z(:)-hi(free); lo(free)-z(:)])),q0(free),optimset('Display','off','TolX',1e-4,'TolFun',1e-8)); if c < best, best = c; q = u(z(:),q0); end, end
y = splitter_model(net,q); s = struct('a',q(1),'b',q(2),'L',q(3),'up',y(1),'down',y(2),'ratio',y(1)/sum(y),'loss_dB',-10*log10(sum(y)));
end
function c = cost(y,r), t = sum(y); c = 20*(y(1,:)./t-r).^2+(1-t).^2; end
function q = put(q,i,v), q(i) = v; end
