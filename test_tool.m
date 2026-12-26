for p = {'TE','TM'}
    d = load_splitter_data(p{1}); assert(isequal(size(d.X),[3 2816]) && all(sum(d.Y) < 1.02),'data'); k = round(d.X*1000); [q,j] = ismember(k([2 1 3],:)',k','rows');
    assert(all(q) && max(max(abs(d.Y([2 1],j)-d.Y))) < 1e-3 && isequal(d.use(j),d.use),'mirror pairs stay together');
end
d = load_splitter_data('TE'); [net,e] = train_splitter(d,[10 10],40); assert(e.mean < 0.02,'held-out error %g',e.mean); s = design_splitter(net,0.7,2);
assert(abs(s.ratio-0.7) < 0.02 && s.loss_dB < 1 && s.L == 2,'design: ratio %g loss %g',s.ratio,s.loss_dB); m = design_splitter(net,0.3,2); assert(abs(m.up-s.down) < 0.03,'mirrored design');
i = find(abs(d.X(3,:)-2) < 1e-6); [~,n] = min(vecnorm(d.X(1:2,i)-[s.a;s.b])); y = d.Y(:,i(n)); assert(abs(y(1)/sum(y)-0.7) < 0.12,'nearest FDTD sample %g',y(1)/sum(y));
disp('PASS power-splitter-inverse-design');
