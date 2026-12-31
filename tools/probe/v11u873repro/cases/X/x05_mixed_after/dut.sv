module m (input a, output .p(r[3:0]), b);
logic [7:0] r;
assign r = {8{a}};
endmodule
