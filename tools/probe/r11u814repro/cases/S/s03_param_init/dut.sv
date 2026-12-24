module mid #(parameter P = 3, parameter [15:0] L = {1'b1 << P, 1'b0}) (input b, output [15:0] o);
  assign o = L;
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
