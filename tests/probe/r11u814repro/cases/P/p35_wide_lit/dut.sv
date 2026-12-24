module sink (input [79:0] in, output [15:0] out);
  assign out = in[15:0];
endmodule

module mid #(parameter P = 3) (input b, output [15:0] port);
  sink u({72'h1, 1'b1 << P, 7'd3}, port);
endmodule

module top(input b, output [15:0] port);
  mid #(.P(8)) m(b, port);
endmodule
