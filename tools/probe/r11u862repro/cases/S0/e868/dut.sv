module a(i);
parameter P = 8;
input [P-1:0] i;
endmodule
module b(i);
input [65:0] i;
a #66 u(.i(i));
endmodule
