module LUT #(parameter K = 2, parameter M = {2**K{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule

module top(input [1:0] in, output out);
  localparam P = 4'b0110;
  LUT #(.K(2), .M(P)) u (.in(in), .out(out));
endmodule
