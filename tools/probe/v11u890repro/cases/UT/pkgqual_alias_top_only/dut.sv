package p;
typedef logic [3:0] base_t;
typedef base_t w_t;
endpackage
module top(input p::w_t a, output b);
  assign b = a[0];
endmodule
