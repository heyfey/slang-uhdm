package p;
  localparam int a = 128;
  localparam int b = a + 1;
  localparam int w = b + 0;
  typedef enum bit [w-1:0] { e0, e1 } e_t;
  typedef logic [b-1:0] v_t;
endpackage
module top; endmodule
