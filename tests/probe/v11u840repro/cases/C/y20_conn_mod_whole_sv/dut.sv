module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d + 8'(P);
endmodule
module top (input logic [3:0] a [3], input logic [7:0] b);
  logic [7:0] v;
  sub #(.P($bits(a))) u (.d($size(a)'(b)), .q(v));
endmodule
