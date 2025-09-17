% Part 2
% 2-1
x = [-2,-1,1,2];
nx = -1:2;

% 2-2
h = [-1,-1,2,1];
nh = 0:3;

% 2-3
y = conv(x,h);

%2-4,5,6
ny_start = nx(1) + nh(1);
ny_end   = nx(end) + nh(end);
ny = ny_start:ny_end;
stem(ny, y, 'filled')
xlabel('n');
ylabel('y[n]');
title('Convolution Result y[n] = x[n] * h[n]');
grid on;

% 2-7
[y,ny] = my_discr_conv(x, nx, h, nh);

% Part 4
% 4-1

t = -2:0.1:8;

x_t = my_unit_step(t,1) - my_unit_step(t,4);
x_t = x_t(:)';

plot(t,x_t)
xlabel('t')
ylabel('x(t)')
title('Function x(t)')
grid on

% 4-2
h_t = my_unit_step(t,1) - my_unit_step(t,5);
h_t = h_t(:)';

plot(t,h_t)
xlabel('t')
ylabel('h(t)')
title('Function h(t)')
grid on

% 4-4,5
ty = (t(1) + t(1)):0.1:(t(end) + t(end));
dt = 0.1;

y_t = conv(x_t,h_t) * dt;

plot(ty,y_t, 'LineWidth',2)
xlabel('t')
ylabel('y(t)')
title('Convolution Function y(t) = x(t)*h(t)')
grid on

%%
% 4-6
[y_t1, ty1] = my_cont_conv(x_t, t, h_t, t);

plot(ty1, y_t1, 'LineWidth', 2)
xlabel('t')
ylabel('y(t)')
title('Continuous-Time Convolution Approximation')
grid on