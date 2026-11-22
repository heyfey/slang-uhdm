package p;
  localparam int a = 5;
  localparam int b = a + 1;
  typedef enum logic [b-1:0] { e0, e1 } e_t;
  typedef enum logic [b-1:0] { f0, f1 } f_t;
  typedef enum logic [b:0] { g0, g1 } g_t;
endpackage
module top; import p::*; e_t x; f_t y; g_t z; endmodule
