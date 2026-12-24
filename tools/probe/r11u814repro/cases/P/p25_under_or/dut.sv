module sink (input [15:0] in, output [15:0] out);
  assign out = in;
endmodule

module mid #(parameter P = 3) (input b, output [15:0] port);
  sink u({1'b1 << P, 1'b0} | 2'b01, port);
endmodule

module top(input b, output [15:0] port);
  mid #(.P(8)) m(b, port);
endmodule
