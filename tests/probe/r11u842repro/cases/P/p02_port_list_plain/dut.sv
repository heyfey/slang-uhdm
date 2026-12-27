`define PD parameter X = 1, parameter I = 3

module t #(parameter X = 1, parameter I = 3, parameter J = 2) (output [J-1:0] w);
  assign w = X + I;
endmodule
