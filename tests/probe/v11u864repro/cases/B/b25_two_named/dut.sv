module a (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module c (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module b (i, o);
input [3:0] i;
output [3:0] o;
wire [3:0] t;
a #4 u (.i(i), .o(t));
c #4 v (.i(t), .o(o));
endmodule
