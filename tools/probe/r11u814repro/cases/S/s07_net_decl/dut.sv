module mid #(parameter P = 3) (input b, output [15:0] o);
  wire [15:0] w = {1'b1 << P, 1'b0};
  assign o = w;
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
