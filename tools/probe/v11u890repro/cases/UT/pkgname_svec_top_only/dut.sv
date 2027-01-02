package p;
typedef logic signed [3:0] w_t;
endpackage
import p::w_t;
module top(input w_t a, output b);
  assign b = a[0];
endmodule
