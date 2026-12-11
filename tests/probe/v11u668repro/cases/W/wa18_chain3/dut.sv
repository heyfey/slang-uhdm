module sub #(parameter int N = 2) (input logic [N-1:0] a, output logic y);
  assign y = ^a;
endmodule
module m2 #(parameter int K = 3) (input logic [7:0] a, output logic [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.N(K - i)) u (.a(a[i +: (K - i)]), .y(y[i]));
  end
endmodule
module m1 #(parameter int K = 3) (input logic [7:0] a, output logic [1:0] y);
  m2 #(.K(K)) u (.a(a), .y(y));
endmodule
module top (input logic [7:0] a, output logic [1:0] y);
  m1 #(.K(4)) u (.a(a), .y(y));
endmodule
