module leaf #(parameter K = 2, parameter M = {4{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule
module mid #(parameter N = {4{1'b0}}) (input [1:0] in, output out);
  leaf #(.K(2), .M(4'b0110)) u (.in(in), .out(out));
endmodule
module top(input [1:0] in, output out);
  mid #(.N(4'b1001)) m (.in(in), .out(out));
endmodule
