module LUT #(parameter K = 2, parameter M = {1'b0, 1'b0, 1'b0, 1'b0}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule

module top(input [1:0] in, output out);
  LUT #(.K(2), .M(4'b0110)) u (.in(in), .out(out));
endmodule
