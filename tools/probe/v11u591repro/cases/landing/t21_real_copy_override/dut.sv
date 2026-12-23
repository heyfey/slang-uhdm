module child #(parameter real P = 2.0) ();
real r;
assign r = P;
endmodule
module top;
child #(.P(6.0)) u();
endmodule
