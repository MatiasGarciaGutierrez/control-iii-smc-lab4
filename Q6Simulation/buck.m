name = 'buck'; % Buck converter. State x = [inductor current (A); capacitor voltage (V)].
Vin = 24; L = 1e-3; C = 100e-6; R = 10;
Vref = 12; c = 1000;
Ts = 1e-6;
t = 0:Ts:8e-3;
x = zeros(2,numel(t));
x(:,1) = [0.6; 6];
u = zeros(1,numel(t)-1);

% Exact state update while the switch is held constant.
A = [0 -1/L; 1/C -1/(R*C)];
F = expm(A*Ts);
g = (eye(2)-F)*[Vin/R; Vin];
for n = 1:numel(u)
    i = x(1,n); v = x(2,n);
    sigma = c*(v-Vref) + (i-v/R)/C;
    u(n) = sigma < 0;
    x(:,n+1) = F*x(:,n) + g*u(n);
end
target = [Vref/R; Vref];
assert(all(x(1,:)>0 & x(2,:)>0 & x(2,:)<Vin))
run(fullfile(fileparts(mfilename('fullpath')),'..','matlab','plot_results.m'))
