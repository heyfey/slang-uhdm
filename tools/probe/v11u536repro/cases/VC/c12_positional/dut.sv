module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid #(parameter SZ = 32)(input logic [31:0] x);
  leaf #($clog2(SZ)) u(x[$clog2(SZ)-1:0]);
endmodule
module top; logic [31:0] x; mid m(x); endmodule
