package p;
  parameter real R = 4.0;
endpackage
module top;
real r;
assign r = p::R;
endmodule
