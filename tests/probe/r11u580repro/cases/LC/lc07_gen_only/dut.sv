// § defPortLowConnRepNet580 control — gen instances only
module leaf #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] b);
  for (genvar i = 0; i < W; i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module top(input logic [7:0] x, output logic [7:0] y);
  for (genvar h = 0; h < 2; h++) begin : gh
    leaf #(.W(4)) u(.a(x[h*4+:4]), .b(y[h*4+:4]));
  end
endmodule
