// § defPortLowConnRepNet580 — mid instantiates leaf in a generate then directly; top instantiates mid twice
module leaf(input logic a, output logic b);
  assign b = ~a;
endmodule
module mid(input logic [1:0] x, output logic [1:0] y, output logic z);
  for (genvar h = 0; h < 2; h++) begin : gh
    leaf u(.a(x[h]), .b(y[h]));
  end
  leaf u2(.a(x[0]), .b(z));
endmodule
module top(input logic [1:0] x, output logic [3:0] y, output logic [1:0] z);
  mid m0(.x(x), .y(y[1:0]), .z(z[0]));
  mid m1(.x(x), .y(y[3:2]), .z(z[1]));
endmodule
