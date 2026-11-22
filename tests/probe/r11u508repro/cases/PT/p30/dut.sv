package p;
  localparam int a = 128;
  localparam int x = a - 1;
  localparam int b = $clog2(x);
  typedef enum bit [b-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
