module sub #(parameter int N = 2) (input logic [N-1:0] a, output logic y);
  assign y = ^a;
endmodule
module mid (input logic [7:0] a, output logic [2:0] y);
  for (genvar i = 1; i < 3; i++) begin : g
    sub #(.N(3 - i)) u (.a(a[i +: (3 - i)]), .y(y[i]));
  end
endmodule
module top (input logic [7:0] a, output logic [2:0] y);
  mid m (.a(a), .y(y));
endmodule
