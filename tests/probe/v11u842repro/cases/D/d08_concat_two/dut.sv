module leaf #(parameter K = 2, parameter M = {2'b00, 2'b00}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule
module top(input [1:0] in, output out);
  leaf #(.K(2), .M(4'b0110)) u (.in(in), .out(out));
endmodule
