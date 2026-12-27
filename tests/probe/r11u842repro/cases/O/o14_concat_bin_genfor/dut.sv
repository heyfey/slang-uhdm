module LUT #(parameter K = 2, parameter M = {2**K{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule

module top(input [1:0] in, output [2:0] out);
  for (genvar i = 0; i < 3; i++) begin : g
    LUT #(.K(2), .M(4'b0110)) u (.in(in), .out(out[i]));
  end
endmodule
