// § defPortLowConnRepNet580 — non-ANSI ports, leaf in a gen loop then direct
module leaf(a, b);
  input [3:0] a;
  output [3:0] b;
  assign b = a;
endmodule
module top(input logic [7:0] x, output logic [7:0] y, output logic [3:0] z);
  for (genvar h = 0; h < 2; h++) begin : gh
    leaf u(.a(x[h*4+:4]), .b(y[h*4+:4]));
  end
  leaf u2(.a(x[3:0]), .b(z));
endmodule
