module sub #(parameter int N = 2) (input logic [N-1:0] a, output logic y);
  assign y = ^a;
endmodule
module mid #(parameter int K = 3) (input logic [7:0] a, output logic [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.N(K - i)) u (.a(a[i +: (K - i)]), .y(y[i]));
  end
endmodule
module top (input logic [7:0] a, output logic [3:0] y);
  mid #(.K(3)) m0 (.a(a), .y(y[1:0]));
  mid #(.K(4)) m1 (.a(a), .y(y[3:2]));
endmodule
