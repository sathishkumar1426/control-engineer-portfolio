function [headingCmd, distance, mode] = waypoint_loiter_heading(x, y, wpX, wpY, centerX, centerY, radius, direction, captureRadius)
%WAYPOINT_LOITER_HEADING Generic waypoint-to-circular-loiter heading command.
% Coordinates: local North-East Cartesian frame, metres.
% Heading: radians clockwise from North, wrapped to [0, 2*pi).
% direction: +1 clockwise, -1 counter-clockwise.
% This is an educational guidance example, not operational flight software.

arguments
    x (1,1) double
    y (1,1) double
    wpX (1,1) double
    wpY (1,1) double
    centerX (1,1) double
    centerY (1,1) double
    radius (1,1) double {mustBePositive}
    direction (1,1) double {mustBeMember(direction,[-1,1])}
    captureRadius (1,1) double {mustBePositive}
end

% Distance to waypoint and simple capture-mode selection
dxWp = wpX - x;
dyWp = wpY - y;
distance = hypot(dxWp, dyWp);

if distance > captureRadius
    mode = "WAYPOINT";
    headingCmd = atan2(dyWp, dxWp);
else
    mode = "LOITER";
    dx = x - centerX;
    dy = y - centerY;
    radialDistance = hypot(dx, dy);
    if radialDistance < 1e-9
        % At the exact centre, choose a deterministic tangent direction.
        radialAngle = 0;
    else
        radialAngle = atan2(dy, dx);
    end
    % Tangent heading plus proportional radial correction.
    tangent = radialAngle + direction*pi/2;
    radialError = radialDistance - radius;
    correction = atan2(-radialError, max(radius,1));
    headingCmd = tangent + direction*correction;
end

headingCmd = mod(headingCmd, 2*pi);
end
