module c(input logic [1:0] a, output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    byte m [4];
    assign y[i] = ^m[a];
  end
endmodule
module top(input logic [1:0] a, output logic [5:0] y);
  c u0(.a(a), .y(y[2:0]));
  c u1(.a(a), .y(y[5:3]));
endmodule
