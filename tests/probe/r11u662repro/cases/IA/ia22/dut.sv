module m1 #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module top (input logic [1:0] a, output logic [1:0] y);
  if (1) begin : g
    m1 #(.W(1)) u[1:0] (~a[1:0], y[1:0]);
  end
endmodule
