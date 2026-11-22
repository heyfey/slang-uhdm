package p;
  localparam int a = 128;
  localparam int b = -a;
  typedef enum bit [-b:0] { e0, e1 } e_t;
endpackage
module top; endmodule
