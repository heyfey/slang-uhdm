// § defPortLowConnRepNet580 — explicit port expressions (.a(x)), leaf in a gen loop then direct (fires on the explicit-port arm)
module leaf(.a(x), .b(y));
  input [3:0] x;
  output [3:0] y;
  assign y = x;
endmodule
module top(input logic [7:0] i, output logic [7:0] o, output logic [3:0] z);
  for (genvar h = 0; h < 2; h++) begin : gh
    leaf u(.a(i[h*4+:4]), .b(o[h*4+:4]));
  end
  leaf u2(.a(i[3:0]), .b(z));
endmodule
