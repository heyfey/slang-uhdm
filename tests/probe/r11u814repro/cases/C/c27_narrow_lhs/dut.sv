module mid #(parameter P = 3) (input b, output [0:0] o);
  assign o = {2'b01 << P, 1'b1};
endmodule

module top(input b, output [0:0] o);
  mid #(.P(1)) m(b, o);
endmodule
