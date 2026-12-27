`define PD parameter X = 1, parameter I = 3

module t #(`PD, parameter J = 2) (output [J-1:0] w);
  assign w = X + I;
endmodule
