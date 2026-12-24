module mid #(parameter P = 3) (input b, output [15:0] o);
  assign o = {2'b01 << P, 1'b1};
endmodule

module top(input b, output [15:0] o, o2);
  mid #(.P(8)) m(b, o);
  mid #(.P(1)) n(b, o2);
endmodule
