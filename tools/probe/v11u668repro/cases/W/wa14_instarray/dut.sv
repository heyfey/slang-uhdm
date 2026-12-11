module sub #(parameter int N = 2) (input logic [N-1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (input logic [7:0] a, output logic [5:0] y);
  for (genvar i = 1; i < 3; i++) begin : g
    sub #(.N(3 - i)) u [1:0] (.a(a[i +: (3 - i)]), .y(y[2*i+1:2*i]));
  end
endmodule
