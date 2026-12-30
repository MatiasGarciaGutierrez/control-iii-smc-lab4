name = 'boost'; % Boost converter. State x = [inductor current (A); capacitor voltage (V)].
Vin = 12; L = 2e-3; C = 220e-6; R = 20;
Iref = 2.4;
Ts = 1e-6;
t = 0:Ts:18e-3;
x = zeros(2,numel(t));
x(:,1) = [1.2; 16];
u = zeros(1,numel(t)-1);

% Exact updates for the two switch positions.
Foff = expm([0 -1/L; 1/C -1/(R*C)]*Ts);
goff = (eye(2)-Foff)*[Vin/R; Vin];
Fon = diag([1 exp(-Ts/(R*C))]);
gon = [Vin*Ts/L; 0];
for n = 1:numel(u)
    u(n) = x(1,n) < Iref;
    if u(n)
        x(:,n+1) = Fon*x(:,n) + gon;
    else
        x(:,n+1) = Foff*x(:,n) + goff;
    end
end
target = [Iref; sqrt(R*Vin*Iref)];
assert(all(x(1,:)>0 & x(2,:)>Vin))
run(fullfile(fileparts(mfilename('fullpath')),'..','matlab','plot_results.m'))
