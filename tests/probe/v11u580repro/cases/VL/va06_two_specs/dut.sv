// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf #(parameter int W = 2)(input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module top(input logic [7:0] x, output logic [7:0] y, z);
  if (1) begin : g
    leaf #(.W(4)) u(.a(x[3:0]), .b(y[3:0]));
  end
  leaf #(.W(8)) u2(.a(x), .b(z));
endmodule
