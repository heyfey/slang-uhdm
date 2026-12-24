interface sink_if (input [15:0] in);
  logic [15:0] v;
  assign v = in;
endinterface

module mid #(parameter P = 3) (input b, output [15:0] port);
  sink_if u({1'b1 << P, 1'b0});
  assign port = u.v;
endmodule

module top(input b, output [15:0] port);
  mid #(.P(8)) m(b, port);
endmodule
