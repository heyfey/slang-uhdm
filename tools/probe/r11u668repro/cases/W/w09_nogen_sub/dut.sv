module sub #(parameter int N = 2) (input logic [N-1:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter int M = 3) (input logic [7:0] a, output logic y);
  sub #(.N(M - 1)) u (.a(a[1 +: (M - 1)]), .y(y));
endmodule
