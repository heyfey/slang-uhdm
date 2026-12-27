module leaf #(parameter K = 2, parameter M = {4{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule
module top(input [1:0] in, output out);
  leaf #(.K(2), .M(32'hFFFF_FFFF)) u (.in(in), .out(out));
endmodule
