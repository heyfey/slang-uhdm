package pk;
localparam int P = 4;
endpackage
module a (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module b (i, o);
import pk::*;
input [3:0] i;
output [3:0] o;
a #P u (.i(i), .o(o));
endmodule
