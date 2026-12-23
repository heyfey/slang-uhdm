module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  sub u(.d({2{c}}[5:2]), .q(o));
endmodule
module sub(input logic [3:0] d, output logic [3:0] q);
  assign q = d;
endmodule
