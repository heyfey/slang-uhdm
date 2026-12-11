module m1 #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module top (input logic [5:0] a, output logic [5:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    m1 #(1) u[1:0] (a[2*i+1:2*i], y[2*i+1:2*i]);
  end
endmodule
