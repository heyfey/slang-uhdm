package p;
typedef int w_t;
endpackage
module top(input p::w_t a, output b);
  assign b = a[0];
endmodule
