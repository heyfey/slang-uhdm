module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    m1 u[1:0] (a[1:0], y[1:0]);
  end
endmodule
