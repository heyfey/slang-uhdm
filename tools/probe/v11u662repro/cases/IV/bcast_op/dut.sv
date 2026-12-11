module mw (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (input logic [3:0] a, output logic [1:0] y);
  mw u[1:0] (~a[1:0], y);
endmodule
