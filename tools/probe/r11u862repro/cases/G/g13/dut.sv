module sub(input a, output b);
wire a;
reg b;
always @(a) b = a;
endmodule
module top(input i, output o);
sub u(.a(i), .b(o));
endmodule
