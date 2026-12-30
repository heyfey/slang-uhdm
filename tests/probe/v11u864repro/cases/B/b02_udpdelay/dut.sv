primitive u1 (o, i);
output o;
input i;
table
0 : 1;
1 : 0;
endtable
endprimitive
module top(input x, output z);
u1 #3 g(z, x);
endmodule
