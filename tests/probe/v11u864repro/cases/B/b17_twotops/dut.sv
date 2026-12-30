module a (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module b (i, o);
input [3:0] i;
output [3:0] o;
a #4 u (.i(i), .o(o));
endmodule
module d (i, o);
input [3:0] i;
output [3:0] o;
a #4 u (.i(i), .o(o));
endmodule
