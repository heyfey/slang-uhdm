module sink (input [15:0] in, output [15:0] out);
  assign out = in;
endmodule

module mid #(parameter P = 3) (input b, output [15:0] port);
  localparam [1:0] Q = 2'd1;
  sink u({Q << P, 1'b0}, port);
endmodule

module top(input b, output [15:0] port);
  mid #(.P(8)) m(b, port);
endmodule
