`define PD parameter X = 1, parameter I = 3
module top #(`PD, parameter J = 2) (output [X-1:0] z);
  assign z = '0;
endmodule
