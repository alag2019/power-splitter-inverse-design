function d = load_splitter_data(pol)
%LOAD_SPLITTER_DATA  FDTD results for a 1 x 2 silicon power splitter.
%   d.X  3 x n: half widths of the junction at its middle above and below the axis
%        (0.25-1 um) and junction length (1.6-3.6 um);  d.Y 2 x n: power in the
%        upper and lower output guides
%   d.use  logical: samples for fitting. Pairs (a,b) and (b,a) are mirror images, so
%        both are always put on the same side of the split.
s = load(fullfile(fileparts(mfilename('fullpath')),['splitter_' upper(pol) '.mat'])); d.X = s.x; d.Y = s.t;
[~,~,g] = unique(round([sort(d.X(1:2,:)); d.X(3,:)]'*1000),'rows'); r = RandStream('twister','Seed',4); k = rand(r,max(g),1); d.use = (k(g) < 0.8).';
end
