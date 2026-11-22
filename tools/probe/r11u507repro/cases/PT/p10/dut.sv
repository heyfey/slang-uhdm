package p;
  localparam int a = 128;
  localparam int b = ((a == 1) || (a == 0)) ? 1 : $clog2(a);
  typedef logic [b-1:0] w_t;
endpackage
module top; endmodule
