module leaf #(parameter K = 2, parameter logic [3:0] M = {4{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule
module top(input [1:0] in, output out);
  leaf #(.K(2), .M(4'b0110)) u (.in(in), .out(out));
endmodule
