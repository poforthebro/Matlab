
function theta = mkskatt(y, u)
%y = y(:);
%u = u(:); are they column vectors, both signals are fine, but we might
% need this if the signals if we store files in the row direction.
Y = y(2:end);
Phi = [-y(1:end-1), u(1:end-1)];
% look! this has a delay when we have our
% phi calculation -φ(t) = [−y(t − T) u(t − T)]Transpose
% from the PM, the time sample delay so we will start from 2 for
% y and we will have 1 for Phi, means our we don't have 100 predictions, we
% have 100-1 predictions 
% theta = Phi \ Y;
theta = inv(Phi'*Phi) * Phi' * Y;
% R^-1 * f = Theta
%sum of phi and yt = Rn
%sum of phi and phi transpose
%scaling factor cancels out, n-1* (1/n-1)
end