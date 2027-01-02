package p;
typedef logic [1:0][3:0] w_t;
endpackage
module top(input p::w_t a, output b);
  assign b = a[0];
endmodule
