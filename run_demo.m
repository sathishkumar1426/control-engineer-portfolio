%% Demonstrate waypoint / loiter heading command
clear; clc; close all;
wp = [1200, 800]; center = [1000, 800]; radius = 150;
positions = [0 0; 500 300; 1000 650; 1050 800; 1000 950; 850 800];
for k = 1:size(positions,1)
    [psi, d, mode] = waypoint_loiter_heading(positions(k,1), positions(k,2), ...
        wp(1), wp(2), center(1), center(2), radius, +1, 100);
    fprintf('Point %d: mode=%s, distance-to-WP=%.1f m, heading-command=%.1f deg\n', ...
        k, mode, d, rad2deg(psi));
end

th = linspace(0,2*pi,300);
figure('Name','Waypoint and loiter geometry'); hold on; axis equal; grid on;
plot(center(1)+radius*cos(th), center(2)+radius*sin(th), '--', 'LineWidth',1.5);
plot(wp(1),wp(2),'kp','MarkerFaceColor','y','MarkerSize',12);
plot(positions(:,1),positions(:,2),'o-','LineWidth',1.2);
plot(center(1),center(2),'kx');
xlabel('North x (m)'); ylabel('East y (m)');
legend('Loiter circle','Waypoint','Sample positions','Loiter centre','Location','best');
title('Illustrative waypoint / loiter geometry');
