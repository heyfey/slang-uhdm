module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [1:0] a, output logic [1:0] y);
  if (1) begin
    m1 u[1:0] (a[1:0], y[1:0]);
  end
endmodule
