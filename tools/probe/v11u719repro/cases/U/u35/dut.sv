typedef union { int i; bit [31:0] b; } uu_t;
nettype uu_t n1_t;
nettype n1_t n2_t;
module child (inout n2_t p);
endmodule
module top;
  n2_t a;
  child c (.p(a));
endmodule
