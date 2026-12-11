module m1 #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module top #(parameter N = 2) (input logic [1:0] a, output logic [1:0] y);
  if (N > 1) begin : g
    m1 #(1) u[N-1:0] (~a[N-1:0], y[N-1:0]);
  end
endmodule
