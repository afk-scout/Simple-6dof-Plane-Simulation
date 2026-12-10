
%% Aircraft Initialization

% Physical Properties
m = 500;                       % Mass (kg)
I = diag([1000, 2000, 2500]);    % Inertia tensor (kg*m^2)
g = 9.81;                       % Gravity (m/s^2)

S = 16;
b = 10;
CL0 = 0.2;
CLalpha = 5.0;
CD0 = 0.025;
K = 0.05;

CYbeta = -0.6;

Clbeta = -0.08;
Clp = -0.5;

Cnbeta = 0.12;
Cnr = -0.2;

Clda = 0.178;

cbar = 1.5;        % Mean aerodynamic chord (m)

Cm0 = 0;           % Zero-alpha pitching moment coefficient
Cmalpha = -2;    % Static stability derivative (1/rad)
Cmq = -25;         % Pitch damping derivative
Cmde = -0.5;       % Elevator effectiveness (1/rad)

de = 0;            % Initial elevator deflection (rad)

%test
%xe = [0; 0; 1000-10*t];

thrust = 500;

% Initial Position (NED)
X0 = [0; 0; -1000];              % Position (m)

% Initial Body Velocity
V0 = [100; 0; 0];                % [u, v, w] (m/s)

% Initial Euler Angles
Euler0 = deg2rad([0; 0; 0]);     % [roll, pitch, yaw] (rad)

% Initial Angular Rates
omega0 = [0; 0; 0];              % [p, q, r] (rad/s)

% Simulation Settings
t_end = 10;                     % Simulation duration (s)
