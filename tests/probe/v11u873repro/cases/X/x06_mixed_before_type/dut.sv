module m (input logic [1:0] a, output .p(r[3:0]), output logic c);
logic [7:0] r;
assign c = a[0];
endmodule
