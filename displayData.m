close all;

%% Plot 6DOF Flight Conditions

% Extract simulation data
t = out.Vout.Time;

V = out.Vout.Data;
alpha = out.alphaout.Data;
beta = out.betaout.Data;
Mach = out.machout.Data;
q = out.qout.Data;
h = out.hout.data;


% Create plots
figure

subplot(3,2,1)
plot(t,V)
xlabel('Time (s)')
ylabel('Airspeed (m/s)')
grid on

subplot(3,2,2)
plot(t,rad2deg(alpha))
xlabel('Time (s)')
ylabel('Angle of Attack (deg)')
grid on

subplot(3,2,3)
plot(t,rad2deg(beta))
xlabel('Time (s)')
ylabel('Sideslip (deg)')
grid on

subplot(3,2,4)
plot(t,Mach)
xlabel('Time (s)')
ylabel('Mach Number')
grid on

subplot(3,2,5)
plot(t,q)
xlabel('Time (s)')
ylabel('Dynamic Pressure (Pa)')
grid on

subplot(3,2,6)
plot(t,h)
xlabel('Time (s)')
ylabel('Altitude (m)')
grid on



sgtitle('6DOF Flight Conditions')

%% 3D Aircraft Trajectory

% Extract position data
pos = out.Position.Data;

% Extract NED coordinates
x = pos(:,1);       % North (m)
y = pos(:,2);       % East (m)
z = -pos(:,3);      % Altitude (m)

% Plot trajectory
figure
plot3(x,y,z,'b','LineWidth',1.5)

grid on
axis equal
view(3)

xlabel('North Position (m)')
ylabel('East Position (m)')
zlabel('Altitude (m)')
title('Aircraft 3D Flight Trajectory')
