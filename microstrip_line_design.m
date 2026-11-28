
clear; clc;

% --- Datos del problema ---
er = 4.4;              % Permitividad relativa del sustrato (FR4)
h = 1.6e-3;            % Grosor del sustrato [m]
Z0_des = 50;           % Impedancia característica deseada [ohm]
f0 = 2.4e9;            % Frecuencia de operación [Hz]
c = 3e8;               % Velocidad de la luz [m/s]

% --- Función anónima para calcular Z0 según W/h ---
Z0_fun = @(wh) ...
    (120*pi) ./ ( sqrt( (er+1)/2 + (er-1)/2 * (1 + 12./wh).^(-0.5) ) ...
    .* ( wh + 1.393 + 0.667*log(wh + 1.444) ) );

% --- Resolver W/h tal que Z0 = 50 ohm ---
fun = @(wh) Z0_fun(wh) - Z0_des;
wh_sol = fzero(fun, 2);   % Valor inicial cercano a 2

% --- Cálculo de parámetros ---
W = wh_sol * h;                                % Ancho físico [m]
he = h / W;                                   % Solo para comprobación
eeff = (er+1)/2 + (er-1)/2*(1 + 12*h/W)^(-0.5); % Permitividad efectiva
vp = c / sqrt(eeff);                          % Velocidad de fase [m/s]
beta = 2*pi*f0 / vp;                          % Constante de fase [rad/m]
lambda_g = 2*pi / beta;                       % Longitud de onda guiada [m]
L_90 = (pi/2) / beta;                         % Longitud física para βL = 90º [m]

% --- Mostrar resultados ---
fprintf('=== Resultados del diseño de microstrip ===\n');
fprintf('εr               = %.4f\n', er);
fprintf('h                = %.4f mm\n', h*1e3);
fprintf('Z0 (deseada)     = %.2f Ω\n', Z0_des);
fprintf('Frecuencia f0    = %.2f GHz\n', f0/1e9);
fprintf('-------------------------------------------\n');
fprintf('W/h              = %.4f\n', wh_sol);
fprintf('W                = %.4f mm\n', W*1e3);
fprintf('εeff             = %.4f\n', eeff);
fprintf('Velocidad fase   = %.3e m/s\n', vp);
fprintf('Constante beta   = %.3f rad/m\n', beta);
fprintf('λg               = %.3f mm\n', lambda_g*1e3);
fprintf('L (90°)          = %.3f mm\n', L_90*1e3);
fprintf('-------------------------------------------\n');
