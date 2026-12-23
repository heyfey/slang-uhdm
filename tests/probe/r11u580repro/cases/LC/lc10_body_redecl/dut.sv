// § defPortLowConnRepNet580 — non-ANSI port re-declared in the body as a wire
module leaf(a, b);
  input a;
  output b;
  wire a;
  wire b;
  assign b = a;
endmodule
module top(input logic [1:0] x, output logic [1:0] y, output logic z);
  for (genvar h = 0; h < 2; h++) begin : gh
    leaf u(.a(x[h]), .b(y[h]));
  end
  leaf u2(.a(x[0]), .b(z));
endmodule
