`define PD parameter X = 1, parameter I = 3

module t #(parameter J = 2, `PD) (output [J-1:0] w);
  assign w = X + I;
endmodule
