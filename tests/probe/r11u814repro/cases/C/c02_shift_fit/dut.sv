module mid #(parameter P = 3) (input b, output [15:0] o);
  assign o = {4'b0001 << 2, 1'b1};
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
