module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter int K = 5) (output logic y);
  sub u (.a(K[1:0]), .y(y));
endmodule
