module sink (input [15:0] in, output [15:0] out);
  assign out = in;
endmodule

module mid #(parameter P = 3) (input b, output [15:0] port);
  sink u({4'b0001 << 2, 1'b1}, port);
endmodule

module top(input b, output [15:0] port);
  mid #(.P(8)) m(b, port);
endmodule
