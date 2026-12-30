% Summarize the last millisecond and show the final switching cycles.
last = t >= t(end)-1e-3;
avg = mean(x(:,last),2);
disp('Rows: current (A), voltage (V). Columns: target, mean, min, max')
disp([target avg min(x(:,last),[],2) max(x(:,last),[],2)])
fprintf('Duty ratio %.5f, minimum current %.4f A, minimum voltage %.4f V\n', ...
    mean(u(last(1:end-1))),min(x(1,:)),min(x(2,:)))
assert(all(abs(avg-target) < 0.005*target))

fig = figure('Position',[100 100 900 440],'Color','w');
tiledlayout(2,2,'TileSpacing','compact','Padding','compact')
labels = {'i_L (A)','v_C (V)'};
for j = 1:2
    nexttile
    plot(t*1e3,x(j,:),'LineWidth',1.3)
    yline(target(j),'--','Color',[0.8 0.25 0])
    xlim([0 t(end)*1e3])
    ylim([0.95*min(x(j,:)) 1.04*target(j)])
    ylabel(labels{j})
    xlabel('Time (ms)')
    grid on
end
idx = numel(t)-20:numel(t);
us = (t(idx)-t(idx(1)))*1e6;
nexttile
plot(us,x(1,idx),'.-','LineWidth',1.2,'MarkerSize',12)
yline(target(1),'--','Color',[0.8 0.25 0])
ylabel(labels{1})
xlabel('Time from window start (\mus)')
grid on
nexttile
stairs(us,u([idx(1:end-1) end]),'LineWidth',1.3)
ylim([-0.15 1.15])
yticks([0 1])
ylabel('Switch u')
xlabel('Time from window start (\mus)')
grid on
set(findall(fig,'Type','axes'),'FontSize',13)
exportgraphics(fig,fullfile('..','report','images',[name '.png']),'Resolution',220)
