// § defPortLowConnRepNet580 control — direct instances only
module leaf #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] b);
  for (genvar i = 0; i < W; i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module top(input logic [3:0] x, output logic [3:0] y, output logic [3:0] z);
  leaf #(.W(4)) u(.a(x), .b(y));
  leaf u2(.a(x[3:0]), .b(z));
endmodule
