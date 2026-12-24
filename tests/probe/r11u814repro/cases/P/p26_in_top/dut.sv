module sink (input [15:0] in, output [15:0] out);
  assign out = in;
endmodule

module top #(parameter P = 8) (input b, output [15:0] port);
  sink u({1'b1 << P, 1'b0}, port);
endmodule
