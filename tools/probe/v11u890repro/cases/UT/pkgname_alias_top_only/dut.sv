package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
import p::w_t;
module top(input w_t a, output b);
  assign b = a[0];
endmodule
