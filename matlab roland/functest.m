% Basic script to test currently written functions
clear all;
clc;

MAX_DEG = 22.5;
MAX_NOISE = 0.25;

DATA_LEN = 1000;
TRAIN_LEN = 10;

% generate sent data
data = random_data(DATA_LEN);
syms = qpsk(data);

% add shift and noise
phi = degtorad(MAX_DEG);
syms_shift = syms * exp(j * phi);

noise_r = MAX_NOISE * rand(1, DATA_LEN/2);
noise_i = (MAX_NOISE * rand(1, DATA_LEN/2)) * j;
noise = noise_r + noise_i;

% received symbols
recv = syms_shift + noise;
% phase estimate
phihat = phase_estimation(recv, data(1:TRAIN_LEN));

% unshift phase then detect
unshift = recv * exp(j * phihat);
detected = detect(unshift);

BITERROR = DATA_LEN - sum(detected == data);
display(BITERROR);

hold on;
plot(real(syms), imag(syms), "*");
plot(real(recv), imag(recv), "^");
plot(real(unshift), imag(unshift), "+");

legend("sent", "recv", "corrected");
xlim([-1.5, 1.5]);
ylim([-1.5, 1.5]);
