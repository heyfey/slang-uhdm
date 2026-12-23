module c(input logic [1:0] a, output logic y);
  if (1) begin : g
    shortint m [4];
    assign y = ^m[a];
  end
endmodule
module top(input logic [1:0] a, output logic [1:0] y);
  c u [1:0] (.a(a), .y(y));
endmodule
