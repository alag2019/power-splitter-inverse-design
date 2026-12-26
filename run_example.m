% Train on the stored FDTD data, then design splitters for given ratios.
clear; close all; d = load_splitter_data('TE'); [net,err] = train_splitter(d); save('network_TE.mat','net','err');
fprintf('held-out shapes: mean error %.4f, 95th percentile %.4f, max %.3f (%d fitted, %d held out)\n',err.mean,err.p95,err.max,err.nfit,err.nheldout); r = 0.5:0.1:0.9; S = [];
for i = 1:numel(r), s = design_splitter(net,r(i),[]); S = [S s]; fprintf('ratio %.1f: a = %.3f, b = %.3f, L = %.2f um -> %.3f : %.3f, predicted loss %.2f dB\n',r(i),s.a,s.b,s.L,s.up,s.down,s.loss_dB); end %#ok<AGROW>
figure('Color','w','Position',[100 100 900 350]); y = splitter_model(net,d.X(:,~d.use)); t = d.Y(:,~d.use); subplot(1,2,1); plot(t(:),y(:),'.',[0 1],[0 1],'k'); axis square; grid on; xlabel('FDTD power'); ylabel('network power'); title('held-out shapes');
subplot(1,2,2); hold on; c = lines(5); for i = [1 3 5], x = linspace(0,S(i).L,100); a = spline([0 S(i).L/2 S(i).L],[0.25 S(i).a 0.6],x); b = spline([0 S(i).L/2 S(i).L],[0.25 S(i).b 0.6],x); h(i) = plot(x,a,'Color',c(i,:),'LineWidth',1.5); plot(x,-b,'Color',c(i,:),'LineWidth',1.5); end %#ok<SAGROW>
axis equal; box on; legend(h([1 3 5]),compose('ratio %.1f',r([1 3 5])')); xlabel('x (\mum)'); ylabel('y (\mum)'); title('junction outlines'); saveas(gcf,'example.png');
