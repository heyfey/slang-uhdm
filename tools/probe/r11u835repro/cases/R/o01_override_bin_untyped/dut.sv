module m #(parameter K = 2, parameter MASK = {2**K{1'b0}}) (input [K-1:0] in, output out);
  assign out = MASK[in];
endmodule
module top(input [1:0] in, output out);
  m #(.K(2), .MASK(4'b0110)) u(.in(in), .out(out));
endmodule
