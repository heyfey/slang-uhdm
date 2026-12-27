module leaf #(parameter K = 2, parameter M = {4{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule
module top(input [1:0] in, output out1, output out2);
  leaf #(.K(2), .M(4'b0110)) u1 (.in(in), .out(out1));
  leaf #(.K(2), .M(4'b0110)) u2 (.in(in), .out(out2));
endmodule
