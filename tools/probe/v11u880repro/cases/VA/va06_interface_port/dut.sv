interface I (input wire [3:0] a [2]);
endinterface
module m (input [3:0] x [2], output [3:0] o);
  I u (.a(x));
  assign o = x[0];
endmodule
