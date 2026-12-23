// § defPortLowConnRepNet580 — leaf in an if-generate, then a direct instance (fires)
module leaf #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] b);
  assign b = a;
endmodule
module top(input logic [7:0] x, output logic [7:0] y, output logic [3:0] z);
  if (1) begin : gi
    leaf #(.W(4)) u(.a(x[3:0]), .b(y[3:0]));
  end
  leaf u2(.a(x[3:0]), .b(z));
endmodule
