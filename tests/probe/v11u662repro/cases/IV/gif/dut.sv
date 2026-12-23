module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  if (1) begin : g
    m1 u[1:0] (a[1:0] & b[1:0], y[1:0]);
  end
endmodule
