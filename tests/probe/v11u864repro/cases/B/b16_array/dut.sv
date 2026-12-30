module a (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module b (i, o);
input [7:0] i;
output [7:0] o;
a #4 u [1:0] (.i(i), .o(o));
endmodule
