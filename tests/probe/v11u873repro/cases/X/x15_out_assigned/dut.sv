module m (input a, output .p(r[3:0]));
logic [7:0] r;
always_comb r = {8{a}};
endmodule
